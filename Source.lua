local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

local tpPos = nil
local noclipActive = false

-- GUI
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 220, 0, 250)
frame.Position = UDim2.new(0.78, 0, 0.45, 0)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.BackgroundTransparency = 0.2

local function newBtn(text, order)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(1, -10, 0, 40)
    b.Position = UDim2.new(0, 5, 0, 5 + ((order - 1) * 45))
    b.Text = text
    b.TextScaled = true
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    return b
end

local btnTPcreate = newBtn("CREAR TP", 1)
local btnTPgo = newBtn("IR AL TP", 2)
local btnSpeed = newBtn("VELOCIDAD x2", 3)
local btnJump = newBtn("SALTO x2", 4)
local btnNoclip = newBtn("NOCLIP", 5)

-- CREAR TP
btnTPcreate.MouseButton1Click:Connect(function()
    if char:FindFirstChild("HumanoidRootPart") then
        tpPos = char.HumanoidRootPart.Position
        btnTPcreate.Text = "TP CREADO ✔"
        task.wait(1)
        btnTPcreate.Text = "CREAR TP"
    end
end)

-- IR AL TP
btnTPgo.MouseButton1Click:Connect(function()
    if tpPos and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(tpPos + Vector3.new(0, 3, 0))
        btnTPgo.Text = "TELEPORT ✔"
        task.wait(1)
        btnTPgo.Text = "IR AL TP"
    end
end)

-- VELOCIDAD
local speedEnabled = false
btnSpeed.MouseButton1Click:Connect(function()
    local hum = char:FindFirstChild("Humanoid")
    if hum then
        speedEnabled = not speedEnabled
        if speedEnabled then
            hum.WalkSpeed = hum.WalkSpeed * 2
            btnSpeed.Text = "VELOCIDAD ✔"
        else
            hum.WalkSpeed = 16
            btnSpeed.Text = "VELOCIDAD x2"
        end
    end
end)

-- SALTO
local jumpEnabled = false
btnJump.MouseButton1Click:Connect(function()
    local hum = char:FindFirstChild("Humanoid")
    if hum then
        jumpEnabled = not jumpEnabled
        if jumpEnabled then
            hum.JumpPower = hum.JumpPower * 2
            btnJump.Text = "SALTO ✔"
        else
            hum.JumpPower = 50
            btnJump.Text = "SALTO x2"
        end
    end
end)

-- NOCLIP estilo fantasma
btnNoclip.MouseButton1Click:Connect(function()
    noclipActive = not noclipActive
    if noclipActive then
        btnNoclip.Text = "NOCLIP ✔"
    else
        btnNoclip.Text = "NOCLIP"
    end
end)

-- LOOP NOCLIP
game:GetService("RunService").Stepped:Connect(function()
    if noclipActive and char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)
