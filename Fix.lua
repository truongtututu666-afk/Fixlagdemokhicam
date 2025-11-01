-- LAG REDUCER MENU ULTRA
-- By Khỉ Cam
-- Tối ưu cho từng dòng máy

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Xóa GUI cũ
if PlayerGui:FindFirstChild("LagReducerGUI") then
    PlayerGui:FindFirstChild("LagReducerGUI"):Destroy()
end

-- Database thiết bị
local DeviceDatabase = {
    ["Android"] = {
        {Name = "OPPO F11 Pro", RAM = 6, CPU = "Mid", Settings = {FPS = 30, Graphics = "Low", Effects = false}},
        {Name = "OPPO A5s", RAM = 3, CPU = "Low", Settings = {FPS = 25, Graphics = "VeryLow", Effects = false}},
        {Name = "OPPO Reno 5", RAM = 8, CPU = "High", Settings = {FPS = 45, Graphics = "Medium", Effects = true}},
        {Name = "Samsung Galaxy A51", RAM = 6, CPU = "Mid", Settings = {FPS = 30, Graphics = "Low", Effects = false}},
        {Name = "Samsung Galaxy S21", RAM = 8, CPU = "High", Settings = {FPS = 60, Graphics = "Medium", Effects = true}},
        {Name = "Xiaomi Redmi Note 9", RAM = 4, CPU = "Mid", Settings = {FPS = 30, Graphics = "Low", Effects = false}},
        {Name = "Xiaomi Poco X3", RAM = 6, CPU = "Mid", Settings = {FPS = 40, Graphics = "Medium", Effects = true}},
        {Name = "Vivo Y20", RAM = 4, CPU = "Low", Settings = {FPS = 25, Graphics = "VeryLow", Effects = false}},
        {Name = "Realme 7 Pro", RAM = 8, CPU = "High", Settings = {FPS = 45, Graphics = "Medium", Effects = true}},
        {Name = "Huawei Y9a", RAM = 6, CPU = "Mid", Settings = {FPS = 35, Graphics = "Low", Effects = false}},
    },
    ["iPhone"] = {
        {Name = "iPhone 7", RAM = 2, CPU = "Mid", Settings = {FPS = 30, Graphics = "Low", Effects = false}},
        {Name = "iPhone 8", RAM = 2, CPU = "Mid", Settings = {FPS = 35, Graphics = "Low", Effects = true}},
        {Name = "iPhone X", RAM = 3, CPU = "High", Settings = {FPS = 45, Graphics = "Medium", Effects = true}},
        {Name = "iPhone 11", RAM = 4, CPU = "High", Settings = {FPS = 50, Graphics = "Medium", Effects = true}},
        {Name = "iPhone 12", RAM = 4, CPU = "High", Settings = {FPS = 60, Graphics = "High", Effects = true}},
        {Name = "iPhone 13", RAM = 6, CPU = "High", Settings = {FPS = 60, Graphics = "High", Effects = true}},
        {Name = "iPhone 14", RAM = 6, CPU = "High", Settings = {FPS = 60, Graphics = "High", Effects = true}},
        {Name = "iPhone SE 2020", RAM = 3, CPU = "Mid", Settings = {FPS = 40, Graphics = "Medium", Effects = true}},
    }
}

-- Biến
local CurrentOS = nil
local CurrentDevice = nil
local OptimizationApplied = false

-- Tạo GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LagReducerGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 550)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 28, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

-- Gradient Border
local BorderFrame = Instance.new("Frame")
BorderFrame.Name = "Border"
BorderFrame.Size = UDim2.new(1, 4, 1, 4)
BorderFrame.Position = UDim2.new(0, -2, 0, -2)
BorderFrame.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
BorderFrame.BorderSizePixel = 0
BorderFrame.ZIndex = 0
BorderFrame.Parent = MainFrame

local BorderCorner = Instance.new("UICorner")
BorderCorner.CornerRadius = UDim.new(0, 20)
BorderCorner.Parent = BorderFrame

local BorderGradient = Instance.new("UIGradient")
BorderGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 100, 200)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 200, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 255, 150))
}
BorderGradient.Rotation = 0
BorderGradient.Parent = BorderFrame

-- Header
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 20)
HeaderCorner.Parent = Header

local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 50, 65)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 35, 45))
}
HeaderGradient.Rotation = 90
HeaderGradient.Parent = Header

-- Title
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "📱 LAG REDUCER PRO"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextStrokeTransparency = 0.8
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(1, -70, 0, 15)
Subtitle.Position = UDim2.new(0, 15, 0, 35)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "by khỉ cam"
Subtitle.TextColor3 = Color3.fromRGB(150, 150, 170)
Subtitle.TextSize = 12
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- Close Button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 45, 0, 45)
CloseButton.Position = UDim2.new(1, -52, 0, 7.5)
CloseButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 22
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 12)
CloseCorner.Parent = CloseButton

-- Content Frame
local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -30, 1, -90)
ContentFrame.Position = UDim2.new(0, 15, 0, 75)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- OS Selection Frame
local OSFrame = Instance.new("Frame")
OSFrame.Name = "OSFrame"
OSFrame.Size = UDim2.new(1, 0, 0, 200)
OSFrame.BackgroundTransparency = 1
OSFrame.Visible = true
OSFrame.Parent = ContentFrame

local OSTitle = Instance.new("TextLabel")
OSTitle.Size = UDim2.new(1, 0, 0, 30)
OSTitle.BackgroundTransparency = 1
OSTitle.Text = "📲 Chọn Hệ Điều Hành"
OSTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
OSTitle.TextSize = 20
OSTitle.Font = Enum.Font.GothamBold
OSTitle.Parent = OSFrame

-- Android Button
local AndroidButton = Instance.new("TextButton")
AndroidButton.Name = "Android"
AndroidButton.Size = UDim2.new(1, 0, 0, 70)
AndroidButton.Position = UDim2.new(0, 0, 0, 50)
AndroidButton.BackgroundColor3 = Color3.fromRGB(60, 200, 120)
AndroidButton.Text = ""
AndroidButton.BorderSizePixel = 0
AndroidButton.Parent = OSFrame

local AndroidCorner = Instance.new("UICorner")
AndroidCorner.CornerRadius = UDim.new(0, 15)
AndroidCorner.Parent = AndroidButton

local AndroidGradient = Instance.new("UIGradient")
AndroidGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 200, 120)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 150, 90))
}
AndroidGradient.Rotation = 90
AndroidGradient.Parent = AndroidButton

local AndroidIcon = Instance.new("TextLabel")
AndroidIcon.Size = UDim2.new(0, 50, 1, 0)
AndroidIcon.BackgroundTransparency = 1
AndroidIcon.Text = "🤖"
AndroidIcon.TextSize = 35
AndroidIcon.Parent = AndroidButton

local AndroidText = Instance.new("TextLabel")
AndroidText.Size = UDim2.new(1, -60, 1, 0)
AndroidText.Position = UDim2.new(0, 60, 0, 0)
AndroidText.BackgroundTransparency = 1
AndroidText.Text = "Android\nSamsung, OPPO, Xiaomi, Vivo..."
AndroidText.TextColor3 = Color3.fromRGB(255, 255, 255)
AndroidText.TextSize = 18
AndroidText.Font = Enum.Font.GothamBold
AndroidText.TextXAlignment = Enum.TextXAlignment.Left
AndroidText.Parent = AndroidButton

-- iPhone Button
local iPhoneButton = Instance.new("TextButton")
iPhoneButton.Name = "iPhone"
iPhoneButton.Size = UDim2.new(1, 0, 0, 70)
iPhoneButton.Position = UDim2.new(0, 0, 0, 130)
iPhoneButton.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
iPhoneButton.Text = ""
iPhoneButton.BorderSizePixel = 0
iPhoneButton.Parent = OSFrame

local iPhoneCorner = Instance.new("UICorner")
iPhoneCorner.CornerRadius = UDim.new(0, 15)
iPhoneCorner.Parent = iPhoneButton

local iPhoneGradient = Instance.new("UIGradient")
iPhoneGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 100, 200))
}
iPhoneGradient.Rotation = 90
iPhoneGradient.Parent = iPhoneButton

local iPhoneIcon = Instance.new("TextLabel")
iPhoneIcon.Size = UDim2.new(0, 50, 1, 0)
iPhoneIcon.BackgroundTransparency = 1
iPhoneIcon.Text = "📱"
iPhoneIcon.TextSize = 35
iPhoneIcon.Parent = iPhoneButton

local iPhoneText = Instance.new("TextLabel")
iPhoneText.Size = UDim2.new(1, -60, 1, 0)
iPhoneText.Position = UDim2.new(0, 60, 0, 0)
iPhoneText.BackgroundTransparency = 1
iPhoneText.Text = "iPhone / iPad\niPhone 7, 8, X, 11, 12, 13, 14..."
iPhoneText.TextColor3 = Color3.fromRGB(255, 255, 255)
iPhoneText.TextSize = 18
iPhoneText.Font = Enum.Font.GothamBold
iPhoneText.TextXAlignment = Enum.TextXAlignment.Left
iPhoneText.Parent = iPhoneButton

-- Device Selection Frame
local DeviceFrame = Instance.new("ScrollingFrame")
DeviceFrame.Name = "DeviceFrame"
DeviceFrame.Size = UDim2.new(1, 0, 1, -50)
DeviceFrame.Position = UDim2.new(0, 0, 0, 50)
DeviceFrame.BackgroundColor3 = Color3.fromRGB(30, 35, 45)
DeviceFrame.BorderSizePixel = 0
DeviceFrame.ScrollBarThickness = 8
DeviceFrame.Visible = false
DeviceFrame.Parent = ContentFrame

local DeviceCorner = Instance.new("UICorner")
DeviceCorner.CornerRadius = UDim.new(0, 15)
DeviceCorner.Parent = DeviceFrame

local DeviceTitle = Instance.new("TextLabel")
DeviceTitle.Size = UDim2.new(1, 0, 0, 40)
DeviceTitle.BackgroundTransparency = 1
DeviceTitle.Text = "📱 Chọn Dòng Máy"
DeviceTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
DeviceTitle.TextSize = 18
DeviceTitle.Font = Enum.Font.GothamBold
DeviceTitle.Visible = false
DeviceTitle.Parent = ContentFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = DeviceFrame

-- Back Button
local BackButton = Instance.new("TextButton")
BackButton.Name = "BackButton"
BackButton.Size = UDim2.new(0, 100, 0, 35)
BackButton.Position = UDim2.new(0, 0, 0, 0)
BackButton.BackgroundColor3 = Color3.fromRGB(70, 75, 90)
BackButton.Text = "← Quay Lại"
BackButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BackButton.TextSize = 14
BackButton.Font = Enum.Font.GothamBold
BackButton.BorderSizePixel = 0
BackButton.Visible = false
BackButton.Parent = ContentFrame

local BackCorner = Instance.new("UICorner")
BackCorner.CornerRadius = UDim.new(0, 10)
BackCorner.Parent = BackButton

-- Info Panel
local InfoPanel = Instance.new("Frame")
InfoPanel.Name = "InfoPanel"
InfoPanel.Size = UDim2.new(1, -30, 0, 80)
InfoPanel.Position = UDim2.new(0, 15, 1, -90)
InfoPanel.BackgroundColor3 = Color3.fromRGB(40, 45, 55)
InfoPanel.BorderSizePixel = 0
InfoPanel.Parent = MainFrame

local InfoCorner = Instance.new("UICorner")
InfoCorner.CornerRadius = UDim.new(0, 15)
InfoCorner.Parent = InfoPanel

local InfoText = Instance.new("TextLabel")
InfoText.Size = UDim2.new(1, -20, 1, -20)
InfoText.Position = UDim2.new(0, 10, 0, 10)
InfoText.BackgroundTransparency = 1
InfoText.Text = "💡 Chọn hệ điều hành của bạn để bắt đầu"
InfoText.TextColor3 = Color3.fromRGB(200, 200, 220)
InfoText.TextSize = 14
InfoText.Font = Enum.Font.Gotham
InfoText.TextWrapped = true
InfoText.TextYAlignment = Enum.TextYAlignment.Top
InfoText.Parent = InfoPanel

-- Animation gradient xoay
spawn(function()
    while ScreenGui.Parent do
        for i = 0, 360, 1 do
            BorderGradient.Rotation = i
            wait(0.03)
        end
    end
end)

-- Particle effects
local function CreateParticle()
    local colors = {
        Color3.fromRGB(255, 100, 200),
        Color3.fromRGB(100, 200, 255),
        Color3.fromRGB(150, 255, 150)
    }
    
    local Particle = Instance.new("Frame")
    Particle.Size = UDim2.new(0, 6, 0, 6)
    Particle.Position = UDim2.new(math.random(), 0, math.random(), 0)
    Particle.BackgroundColor3 = colors[math.random(1, #colors)]
    Particle.BorderSizePixel = 0
    Particle.ZIndex = 10
    Particle.Parent = MainFrame
    
    local ParticleCorner = Instance.new("UICorner")
    ParticleCorner.CornerRadius = UDim.new(1, 0)
    ParticleCorner.Parent = Particle
    
    local tween = TweenService:Create(Particle, TweenInfo.new(1.5), {
        Position = UDim2.new(math.random(), 0, math.random(), 0),
        BackgroundTransparency = 1
    })
    tween:Play()
    
    tween.Completed:Connect(function()
        Particle:Destroy()
    end)
end

spawn(function()
    while ScreenGui.Parent do
        CreateParticle()
        wait(0.3)
    end
end)

-- OPTIMIZATION FUNCTIONS
local function ApplyOptimization(settings)
    -- Tắt hiệu ứng
    if not settings.Effects then
        for _, effect in pairs(Lighting:GetChildren()) do
            if effect:IsA("PostEffect") then
                effect.Enabled = false
            end
        end
        
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") then
                v.Enabled = false
            end
        end
    end
    
    -- Giảm chất lượng đồ họa
    local renderSettings = settings.Graphics
    if renderSettings == "VeryLow" then
        settings.QualityLevel = Enum.QualityLevel.Level01
    elseif renderSettings == "Low" then
        settings.QualityLevel = Enum.QualityLevel.Level03
    elseif renderSettings == "Medium" then
        settings.QualityLevel = Enum.QualityLevel.Level05
    else
        settings.QualityLevel = Enum.QualityLevel.Level08
    end
    
    -- Set render settings
    local renderSettingsService = game:GetService("UserSettings"):GetService("UserGameSettings")
    pcall(function()
        renderSettingsService.SavedQualityLevel = settings.QualityLevel
    end)
    
    -- Giảm shadow
    Lighting.GlobalShadows = settings.Effects
    
    -- Tối ưu terrain
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        terrain.Decoration = false
    end
    
    -- FPS Cap
    setfpscap(settings.FPS)
    
    OptimizationApplied = true
end

-- Tạo device buttons
local function CreateDeviceButtons(osType)
    -- Clear old buttons
    for _, child in pairs(DeviceFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local devices = DeviceDatabase[osType]
    local yPos = 10
    
    for index, device in ipairs(devices) do
        local DeviceButton = Instance.new("TextButton")
        DeviceButton.Name = device.Name
        DeviceButton.Size = UDim2.new(1, -10, 0, 80)
        DeviceButton.Position = UDim2.new(0, 5, 0, yPos)
        DeviceButton.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
        DeviceButton.Text = ""
        DeviceButton.BorderSizePixel = 0
        DeviceButton.LayoutOrder = index
        DeviceButton.Parent = DeviceFrame
        
        local DeviceButtonCorner = Instance.new("UICorner")
        DeviceButtonCorner.CornerRadius = UDim.new(0, 12)
        DeviceButtonCorner.Parent = DeviceButton
        
        -- Gradient based on performance
        local gradientColor
        if device.CPU == "High" then
            gradientColor = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 200, 120)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 150, 90))
            }
        elseif device.CPU == "Mid" then
            gradientColor = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 200, 100)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 150, 70))
            }
        else
            gradientColor = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 120)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 80, 80))
            }
        end
        
        local DeviceGradient = Instance.new("UIGradient")
        DeviceGradient.Color = gradientColor
        DeviceGradient.Rotation = 90
        DeviceGradient.Parent = DeviceButton
        
        -- Device name
        local DeviceName = Instance.new("TextLabel")
        DeviceName.Size = UDim2.new(1, -15, 0, 25)
        DeviceName.Position = UDim2.new(0, 10, 0, 5)
        DeviceName.BackgroundTransparency = 1
        DeviceName.Text = device.Name
        DeviceName.TextColor3 = Color3.fromRGB(255, 255, 255)
        DeviceName.TextSize = 16
        DeviceName.Font = Enum.Font.GothamBold
        DeviceName.TextXAlignment = Enum.TextXAlignment.Left
        DeviceName.Parent = DeviceButton
        
        -- Device specs
        local DeviceSpecs = Instance.new("TextLabel")
        DeviceSpecs.Size = UDim2.new(1, -15, 0, 20)
        DeviceSpecs.Position = UDim2.new(0, 10, 0, 30)
        DeviceSpecs.BackgroundTransparency = 1
        DeviceSpecs.Text = string.format("💾 RAM: %dGB | ⚙️ CPU: %s", device.RAM, device.CPU)
        DeviceSpecs.TextColor3 = Color3.fromRGB(220, 220, 240)
        DeviceSpecs.TextSize = 13
        DeviceSpecs.Font = Enum.Font.Gotham
        DeviceSpecs.TextXAlignment = Enum.TextXAlignment.Left
        DeviceSpecs.Parent = DeviceButton
        
        -- Optimization info
        local OptInfo = Instance.new("TextLabel")
        OptInfo.Size = UDim2.new(1, -15, 0, 20)
        OptInfo.Position = UDim2.new(0, 10, 0, 52)
        OptInfo.BackgroundTransparency = 1
        OptInfo.Text = string.format("🎮 FPS: %d | 📊 Graphics: %s", device.Settings.FPS, device.Settings.Graphics)
        OptInfo.TextColor3 = Color3.fromRGB(200, 200, 220)
        OptInfo.TextSize = 12
        OptInfo.Font = Enum.Font.Gotham
        OptInfo.TextXAlignment = Enum.TextXAlignment.Left
        OptInfo.Parent = DeviceButton
        
        -- Click event
        DeviceButton.MouseButton1Click:Connect(function()
            CurrentDevice = device
            ApplyOptimization(device.Settings)
            
            -- Update info
            InfoText.Text = string.format(
                "✅ Đã tối ưu cho %s\n🎮 FPS: %d | 📊 Graphics: %s | ✨ Effects: %s",
                device.Name,
                device.Settings.FPS,
                device.Settings.Graphics,
                device.Settings.Effects and "ON" or "OFF"
            )
            
            -- Visual feedback
            TweenService:Create(DeviceButton, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(100, 255, 150)
            }):Play()
            wait(0.2)
            TweenService:Create(DeviceButton, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(45, 50, 65)
            }):Play()
            
            -- Notification
            game.StarterGui:SetCore("SendNotification", {
                Title = "✅ Tối Ưu Thành Công";
                Text = "Đã áp dụng cho " .. device.Name;
                Duration = 3;
            })
            
            -- Particles
            for i = 1, 10 do
                CreateParticle()
                wait(0.05)
            end
        end)
        
        -- Hover effect
    
    
    DeviceButton.MouseEnter:Connect(function()
            TweenService:Create(DeviceButton, TweenInfo.new(0.2), {
                Size = UDim2.new(1, -8, 0, 85)
            }):Play()
        end)
        
        DeviceButton.MouseLeave:Connect(function()
            TweenService:Create(DeviceButton, TweenInfo.new(0.2), {
                Size = UDim2.new(1, -10, 0, 80)
            }):Play()
        end)
        
        yPos = yPos + 90
    end
    
    DeviceFrame.CanvasSize = UDim2.new(0, 0, 0, yPos)
end

-- OS Selection Events
AndroidButton.MouseButton1Click:Connect(function()
    CurrentOS = "Android"
    OSFrame.Visible = false
    DeviceFrame.Visible = true
    DeviceTitle.Visible = true
    BackButton.Visible = true
    
    DeviceTitle.Text = "🤖 Android - Chọn Dòng Máy"
    CreateDeviceButtons("Android")
    
    InfoText.Text = "📱 Đã chọn Android. Chọn dòng máy của bạn để tối ưu!"
    
    -- Animation
    TweenService:Create(AndroidButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(80, 255, 150)
    }):Play()
    wait(0.2)
    TweenService:Create(AndroidButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(60, 200, 120)
    }):Play()
end)

iPhoneButton.MouseButton1Click:Connect(function()
    CurrentOS = "iPhone"
    OSFrame.Visible = false
    DeviceFrame.Visible = true
    DeviceTitle.Visible = true
    BackButton.Visible = true
    
    DeviceTitle.Text = "📱 iPhone - Chọn Dòng Máy"
    CreateDeviceButtons("iPhone")
    
    InfoText.Text = "📱 Đã chọn iPhone. Chọn dòng máy của bạn để tối ưu!"
    
    -- Animation
    TweenService:Create(iPhoneButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(130, 180, 255)
    }):Play()
    wait(0.2)
    TweenService:Create(iPhoneButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(100, 150, 255)
    }):Play()
end)

-- Back Button
BackButton.MouseButton1Click:Connect(function()
    OSFrame.Visible = true
    DeviceFrame.Visible = false
    DeviceTitle.Visible = false
    BackButton.Visible = false
    
    CurrentOS = nil
    InfoText.Text = "💡 Chọn hệ điều hành của bạn để bắt đầu"
end)

-- Close Button
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Hover effects for OS buttons
AndroidButton.MouseEnter:Connect(function()
    TweenService:Create(AndroidButton, TweenInfo.new(0.2), {
        Size = UDim2.new(1, 5, 0, 75)
    }):Play()
end)

AndroidButton.MouseLeave:Connect(function()
    TweenService:Create(AndroidButton, TweenInfo.new(0.2), {
        Size = UDim2.new(1, 0, 0, 70)
    }):Play()
end)

iPhoneButton.MouseEnter:Connect(function()
    TweenService:Create(iPhoneButton, TweenInfo.new(0.2), {
        Size = UDim2.new(1, 5, 0, 75)
    }):Play()
end)

iPhoneButton.MouseLeave:Connect(function()
    TweenService:Create(iPhoneButton, TweenInfo.new(0.2), {
        Size = UDim2.new(1, 0, 0, 70)
    }):Play()
end)

-- Notification
game.StarterGui:SetCore("SendNotification", {
    Title = "📱 LAG REDUCER PRO";
    Text = "Chọn hệ điều hành để bắt đầu tối ưu!";
    Duration = 5;
})

print("📱 LAG REDUCER PRO by Khỉ Cam - Loaded!")
print("✅ Hỗ trợ 18 dòng máy phổ biến!")

print("🎮 Tối ưu FPS, Graphics, Effects tự động!")
