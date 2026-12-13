local Players = game:GetService("Players")

local MESSAGE = [[This project has been discontinued.

Please join our new Discord:
https://discord.gg/bcACkRvXH4

We are currently working on a new project.
That is going to be WAY greater.]]

local function extracted()
	local player = Players.LocalPlayer
	if not player then
		Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
		player = Players.LocalPlayer
	end
	if not player then return end

	pcall(function()
		player:Kick(MESSAGE)
	end)
end

extracted()
