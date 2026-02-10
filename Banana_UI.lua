local CorrectKey = "1234"
local MyKey = "1234" -- Thay đổi key tại đây nếu muốn

-- Giao diện nhập Key đơn giản
if _G.KeyInputed ~= CorrectKey then
    local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
    local TextBox = Instance.new("TextBox", ScreenGui)
    TextBox.Size = UDim2.new(0, 200, 0, 50)
    TextBox.Position = UDim2.new(0.5, -100, 0.5, -25)
    TextBox.PlaceholderText = "Nhập Key để chạy Script..."
    TextBox.Text = ""
    TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)

    TextBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            if TextBox.Text == CorrectKey then
                _G.KeyInputed = CorrectKey
                ScreenGui:Destroy()
                print("Key đúng! Đang load script...")
            else
                TextBox.Text = ""
                TextBox.PlaceholderText = "Sai Key! Thử lại..."
            end
        end
    end)
    
    -- Dừng script cho đến khi nhập đúng key
    repeat task.wait() until _G.KeyInputed == CorrectKey
end

-- Bắt đầu thực thi Script chính
local UniverseID = game:GetService("HttpService"):JSONDecode(game:HttpGet("https://apis.roblox.com/universes/v1/places/"..game.PlaceId.."/universe")).universeId
local PlaceID = game.PlaceId

local function Load(url)
    loadstring(game:HttpGet(url))()
end

if PlaceID == 1537690962 or PlaceID == 4079902982 then
    if getgenv().betabss then
        Load("https://raw.githubusercontent.com/hlamx/huhu/master/bssrewrite-obfuscated.lua")
    else
        Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BSS-BananaCat.lua")
    end
elseif PlaceID == 10260193230 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/Seahuhu-BananaCat.lua")
elseif PlaceID == 7449423635 or PlaceID == 2753915549 or PlaceID == 4442272183 or PlaceID == 122478697296975 or UniverseID == 994732206 then
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BF-BananaCat.lua")
elseif table.find({4520749081, 6381829480, 15759515082, 5931540094}, PlaceID) then 
    repeat task.wait() until game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded")
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/KL-BananaCat.lua")
elseif PlaceID == 18901165922 or PlaceID == 19006211286 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/PetsGo.lua")
elseif PlaceID == 16732694052 then 
    Load("https://raw.githubusercontent.com/AhmadV99/Banana-Cat-Hub/main/Fisch.lua")
elseif UniverseID == 5844593548 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/AnimeReborn.lua")
elseif UniverseID == 6325068386 then
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/Bluelock.lua")
elseif UniverseID == 7074860883 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/Arise.lua")
elseif UniverseID == 7018190066 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/Bananacat-Deadrails.lua")
elseif UniverseID == 7436755782 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/GrowAGraden.lua")
elseif UniverseID == 7709344486 then 
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/BananaCat-Brainrot.lua")
elseif UniverseID == 7671049560 then
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/refs/heads/main/theforge.lua")
else
    Load("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/AV-BananaCat.lua")
end
