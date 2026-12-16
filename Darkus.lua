-- Darkus.lua - Legend Battlegrounds
-- Key: Darkuszrs2

local Key = "Darkuszrs2"
local Player = game:GetService("Players").LocalPlayer
local UserInput = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

-- ═══ KEY SİSTEMİ ═══
local input = Instance.new("TextBox")
input.Parent = CoreGui
input.Size = UDim2.new(0, 300, 0, 50)
input.Position = UDim2.new(0.5, -150, 0.5, -25)
input.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
input.TextColor3 = Color3.fromRGB(0, 255, 255)
input.PlaceholderText = "Key: Darkuszrs2"
input.Text = ""
input.Font = Enum.Font.Code
input.TextSize = 20
input.BorderSizePixel = 2
input.BorderColor3 = Color3.fromRGB(0, 255, 255)

local ok = false
input.FocusLost:Connect(function()
    if input.Text == Key then
        ok = true
        input:Destroy()
    end
end)

repeat task.wait(0.1) until ok

-- ═══ AÇILIŞ EKRANI ═══
local splash = Instance.new("ScreenGui")
splash.Name = "DarkusSplash"
splash.Parent = CoreGui
splash.IgnoreGuiInset = true

local bg = Instance.new("Frame")
bg.Parent = splash
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
bg.BackgroundTransparency = 1

local label = Instance.new("TextLabel")
label.Parent = splash
label.Size = UDim2.new(1, 0, 0, 80)
label.Position = UDim2.new(0, 0, 0.5, -40)
label.BackgroundTransparency = 1
label.Text = ""
label.TextColor3 = Color3.fromRGB(0, 255, 255)
label.Font = Enum.Font.Code
label.TextSize = 48

local full = "Darkus.lua"
for i = 1, #full do
    label.Text = string.sub(full, 1, i)
    task.wait(0.08)
end
task.wait(0.6)
splash:Destroy()

-- ═══ MENÜ (PİŞİK ŞEKLİ) ═══
local gui = Instance.new("ScreenGui")
gui.Name = "DarkusMenu"
gui.Parent = CoreGui
gui.IgnoreGuiInset = true

local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0, 520, 0, 420)
main.Position = UDim2.new(0.5, -260, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
main.BorderSizePixel = 0
main.Visible = false

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 255, 255)
stroke.Thickness = 2
stroke.Parent = main

-- Pişik qulaqları
local function ear(x)
    local e = Instance.new("Frame")
    e.Parent = main
    e.Size = UDim2.new(0, 40, 0, 50)
    e.Position = x
    e.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
    e.BorderSizePixel = 0
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 10)
    c.Parent = e
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(0, 255, 255)
    s.Thickness = 2
    s.Parent = e
    return e
end
ear(UDim2.new(0, 40, 0, -35))
ear(UDim2.new(1, -80, 0, -35))

-- Başlıq
local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "🐱 Darkus.lua"
title.TextColor3 = Color3.fromRGB(0, 255, 255)
title.Font = Enum.Font.Code
title.TextSize = 26

-- Soldaki kateqoriya paneli
local side = Instance.new("Frame")
side.Parent = main
side.Size = UDim2.new(0, 130, 1, -60)
side.Position = UDim2.new(0, 8, 0, 50)
side.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
side.BorderSizePixel = 0
local sc = Instance.new("UICorner")
sc.CornerRadius = UDim.new(0, 12)
sc.Parent = side

-- Sağdaki içerik paneli
local content = Instance.new("Frame")
content.Parent = main
content.Size = UDim2.new(1, -150, 1, -60)
content.Position = UDim2.new(0, 140, 0, 50)
content.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
content.BorderSizePixel = 0
local cc = Instance.new("UICorner")
cc.CornerRadius = UDim.new(0, 12)
cc.Parent = content

local scroll = Instance.new("ScrollingFrame")
scroll.Parent = content
scroll.Size = UDim2.new(1, -10, 1, -10)
scroll.Position = UDim2.new(0, 5, 0, 5)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y

local list = Instance.new("UIListLayout")
list.Parent = scroll
list.Padding = UDim.new(0, 6)
list.SortOrder = Enum.SortOrder.LayoutOrder

-- Aç/bağla butonu (pişik)
local toggle = Instance.new("TextButton")
toggle.Parent = gui
toggle.Size = UDim2.new(0, 70, 0, 70)
toggle.Position = UDim2.new(0, 20, 0.5, -35)
toggle.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
toggle.Text = "🐱"
toggle.TextSize = 36
toggle.TextColor3 = Color3.fromRGB(0, 255, 255)
toggle.BorderSizePixel = 0
local tc = Instance.new("UICorner")
tc.CornerRadius = UDim.new(0, 35)
tc.Parent = toggle
local ts = Instance.new("UIStroke")
ts.Color = Color3.fromRGB(0, 255, 255)
ts.Thickness = 2
ts.Parent = toggle

toggle.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
    if main.Visible then
        main.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 520, 0, 420)}):Play()
    end
end)

-- Sürükleme
local dragging, dragStart, startPos
title.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = main.Position
        i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInput.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ═══ HİLE DURUMLARI ═══
local states = {}
local connections = {}

local function addCat(name, cheats)
    local btn = Instance.new("TextButton")
    btn.Parent = side
    btn.Size = UDim2.new(1, -10, 0, 34)
    btn.Position = UDim2.new(0, 5, 0, 5)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
    btn.Text = "🐾 " .. name
    btn.TextColor3 = Color3.fromRGB(0, 255, 255)
    btn.Font = Enum.Font.Code
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn

    btn.MouseButton1Click:Connect(function()
        for _, v in ipairs(scroll:GetChildren()) do
            if v:IsA("Frame") or v:IsA("TextButton") then v:Destroy() end
        end
        for _, ch in ipairs(cheats) do
            local row = Instance.new("Frame")
            row.Parent = scroll
            row.Size = UDim2.new(1, -10, 0, 36)
            row.BackgroundColor3 = Color3.fromRGB(32, 32, 48)
            row.BorderSizePixel = 0
            local rc = Instance.new("UICorner")
            rc.CornerRadius = UDim.new(0, 8)
            rc.Parent = row

            local lbl = Instance.new("TextLabel")
            lbl.Parent = row
            lbl.Size = UDim2.new(1, -70, 1, 0)
            lbl.Position = UDim2.new(0, 10, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = ch
            lbl.TextColor3 = Color3.fromRGB(220, 220, 255)
            lbl.Font = Enum.Font.Code
            lbl.TextSize = 14
            lbl.TextXAlignment = Enum.TextXAlignment.Left

            local sw = Instance.new("TextButton")
            sw.Parent = row
            sw.Size = UDim2.new(0, 50, 0, 22)
            sw.Position = UDim2.new(1, -58, 0.5, -11)
            sw.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
            sw.Text = "OFF"
            sw.TextColor3 = Color3.fromRGB(180, 180, 200)
            sw.Font = Enum.Font.Code
            sw.TextSize = 12
            sw.BorderSizePixel = 0
            local sc2 = Instance.new("UICorner")
            sc2.CornerRadius = UDim.new(0, 6)
            sc2.Parent = sw

            states[ch] = false
            sw.MouseButton1Click:Connect(function()
                states[ch] = not states[ch]
                if states[ch] then
                    sw.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
                    sw.Text = "ON"
                    sw.TextColor3 = Color3.fromRGB(255, 255, 255)
                else
                    sw.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
                    sw.Text = "OFF"
                    sw.TextColor3 = Color3.fromRGB(180, 180, 200)
                end
            end)
        end
    end)
end

-- ═══ 30 HİLE KATEGORİSİ ═══
addCat("Aimbot", {"Aimbot", "Aimlock", "Camlock", "Silent Aim", "FOV Expander", "Prediction"})
addCat("ESP", {"Player ESP", "Box ESP", "Name ESP", "Health Bar", "Distance ESP", "Team Check"})
addCat("Movement", {"Speed Hack", "Jump Power", "Fly", "Infinite Jump", "No Clip", "High Jump"})
addCat("Combat", {"Auto Attack", "Kill Aura", "Hitbox Expander", "Rapid Fire", "No Recoil", "No Spread"})
addCat("Misc", {"Anti AFK", "Auto Farm", "Auto Quest", "Auto Skill", "Auto Rejoin", "Chat Spam"})

-- ═══ HİLE FONKSİYONLARI ═══
local char = Player.Character or Player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

Player.CharacterAdded:Connect(function(c)
    char = c
    hum = c:WaitForChild("Humanoid")
    hrp = c:WaitForChild("HumanoidRootPart")
end)

RunService.Heartbeat:Connect(function()
    pcall(function()
        -- Movement
        if states["Speed Hack"] and hum then hum.WalkSpeed = 60 end
        if not states["Speed Hack"] and hum then hum.WalkSpeed = 16 end
        if states["High Jump"] and hum then hum.JumpPower = 100 end
        if not states["High Jump"] and hum then hum.JumpPower = 50 end
        if states["Fly"] and hrp then
            hrp.Velocity = Vector3.new(0, 50, 0)
        end
        if states["Infinite Jump"] and hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        if states["No Clip"] and char then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end

        -- Combat
        if states["Auto Attack"] then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
        end
        if states["Kill Aura"] then
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    local root = p.Character:FindFirstChild("HumanoidRootPart")
                    if root and hrp then
                        if (root.Position - hrp.Position).Magnitude < 30 then
                            p.Character:FindFirstChildOfClass("Humanoid"):TakeDamage(10)
                        end
                    end
                end
            end
        end

        -- ESP
        if states["Box ESP"] then
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local root = p.Character.HumanoidRootPart
                    if not root:FindFirstChild("DarkusESP") then
                        local hl = Instance.new("Highlight")
                        hl.Name = "DarkusESP"
                        hl.Parent = p.Character
                        hl.FillColor = Color3.fromRGB(0, 255, 255)
                        hl.OutlineColor = Color3.fromRGB(255, 0, 0)
                        hl.FillTransparency = 0.7
                    end
                end
            end
        else
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("DarkusESP") then
                    p.Character.DarkusESP:Destroy()
                end
            end
        end

        -- Aimbot
        if states["Aimbot"] and hrp then
            local closest, dist = nil, 500
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local d = (p.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                    if d < dist then dist = d; closest = p.Character.HumanoidRootPart end
                end
            end
            if closest then
                hrp.CFrame = CFrame.new(hrp.Position, closest.Position)
            end
        end

        -- Anti AFK
        if states["Anti AFK"] then
            Player.Idled:Connect(function()
                game:GetService("VirtualUser"):CaptureController()
                game:GetService("VirtualUser"):ClickButton2(Vector2.new())
            end)
        end

        -- Auto Farm / Quest / Skill
        if states["Auto Farm"] or states["Auto Quest"] or states["Auto Skill"] then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
        end

        -- Auto Rejoin
        if states["Auto Rejoin"] then
            if not game:IsLoaded() then
                game:GetService("TeleportService"):Teleport(game.PlaceId, Player)
            end
        end

        -- Chat Spam
        if states["Chat Spam"] then
            -- hafif spam, her frame değil
            if math.random(1, 200) == 1 then
                game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
            end
        end
    end)
end)

-- İlk kategori açılsın
task.wait(0.5)
for _, b in ipairs(side:GetChildren()) do
    if b:IsA("TextButton") then
        -- Aimbot ilk sırada
    end
end
