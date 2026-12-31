-- ===== Page 2 (arrow): paste a FULL GUI script here and it becomes the second page =====
-- Paste the whole script between the brackets. You can also parent your GUI to the PAGE variable.
-- (if your pasted script itself contains ]==] , change these brackets to ]===] on both sides)
PAGE2_SCRIPT = [==[local CoreGui = game:GetService("CoreGui")

-- מחיקת גרסה קודמת אם קיימת
if CoreGui:FindFirstChild("omertlv gui2") then
	CoreGui["omertlv gui2"]:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "omertlv gui2"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

-- פונקציית עזר לפינות מעוגלות
local function addCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = parent
end

-- החלון הראשי (קטן וקומפקטי יותר)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 480, 0, 310)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -155)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 29)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = gui
addCorner(MainFrame, 10)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(55, 60, 75)
Stroke.Thickness = 1.5
Stroke.Parent = MainFrame

-- סרגל עליון (Top Bar)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(30, 33, 40)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
addCorner(TopBar, 10)

-- כיסוי פינות תחתונות של הסרגל העליון
local TopBarFix = Instance.new("Frame")
TopBarFix.Size = UDim2.new(1, 0, 0, 10)
TopBarFix.Position = UDim2.new(0, 0, 1, -10)
TopBarFix.BackgroundColor3 = Color3.fromRGB(30, 33, 40)
TopBarFix.BorderSizePixel = 0
TopBarFix.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "⚡ omertlv gui2"
Title.TextColor3 = Color3.fromRGB(235, 240, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- כפתור סגירה (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -32, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.Parent = TopBar
addCorner(CloseBtn, 6)

CloseBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

-- תפריט צד לכפתורים (Sidebar)
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 105, 1, -46)
Sidebar.Position = UDim2.new(0, 10, 0, 41)
Sidebar.BackgroundColor3 = Color3.fromRGB(28, 30, 37)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame
addCorner(Sidebar, 8)

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Padding = UDim.new(0, 8)
SidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarLayout.VerticalAlignment = Enum.VerticalAlignment.Top
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0, 10)
SidebarPadding.Parent = Sidebar

-- פונקציית עזר ליצירת כפתורים מעוצבים
local function createButton(text, color)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 88, 0, 32)
	btn.BackgroundColor3 = color
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 13
	btn.Parent = Sidebar
	addCorner(btn, 6)
	return btn
end

local ExecuteBtn = createButton("Execute", Color3.fromRGB(46, 160, 90))
local ClearBtn = createButton("Clear", Color3.fromRGB(65, 70, 85))
local ScriptsBtn = createButton("Scripts", Color3.fromRGB(55, 115, 210))

-- אזור כתיבת הקוד (Editor)
local EditorBox = Instance.new("TextBox")
EditorBox.Size = UDim2.new(1, -135, 0, 175)
EditorBox.Position = UDim2.new(0, 125, 0, 41)
EditorBox.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
EditorBox.Text = "-- Write or paste your script here..."
EditorBox.TextColor3 = Color3.fromRGB(220, 225, 235)
EditorBox.PlaceholderText = "Enter Lua script..."
EditorBox.Font = Enum.Font.Code
EditorBox.TextSize = 14
EditorBox.TextXAlignment = Enum.TextXAlignment.Left
EditorBox.TextYAlignment = Enum.TextYAlignment.Top
EditorBox.ClearTextOnFocus = false
EditorBox.MultiLine = true
EditorBox.TextWrapped = true
EditorBox.Parent = MainFrame
addCorner(EditorBox, 8)

local EditorPadding = Instance.new("UIPadding")
EditorPadding.PaddingTop = UDim.new(0, 8)
EditorPadding.PaddingLeft = UDim.new(0, 8)
EditorPadding.PaddingRight = UDim.new(0, 8)
EditorPadding.Parent = EditorBox

-- חלון פלט (Output Console)
local OutputBox = Instance.new("TextLabel")
OutputBox.Size = UDim2.new(1, -135, 0, 74)
OutputBox.Position = UDim2.new(0, 125, 0, 225)
OutputBox.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
OutputBox.Text = "[Output]: omertlv gui2 initialized."
OutputBox.TextColor3 = Color3.fromRGB(140, 220, 160)
OutputBox.Font = Enum.Font.Code
OutputBox.TextSize = 13
OutputBox.TextXAlignment = Enum.TextXAlignment.Left
OutputBox.TextYAlignment = Enum.TextYAlignment.Top
OutputBox.TextWrapped = true
OutputBox.Parent = MainFrame
addCorner(OutputBox, 8)

local OutputPadding = Instance.new("UIPadding")
OutputPadding.PaddingTop = UDim.new(0, 6)
OutputPadding.PaddingLeft = UDim.new(0, 8)
OutputPadding.Parent = OutputBox

-- חלונית סקריפטים מוכנים (נפתחת בלחיצה על Scripts)
local ScriptHub = Instance.new("Frame")
ScriptHub.Size = UDim2.new(0, 190, 0, 258)
ScriptHub.Position = UDim2.new(1, 10, 0, 41)
ScriptHub.BackgroundColor3 = Color3.fromRGB(26, 28, 35)
ScriptHub.Visible = false
ScriptHub.Parent = MainFrame
addCorner(ScriptHub, 8)

local HubStroke = Instance.new("UIStroke")
HubStroke.Color = Color3.fromRGB(55, 60, 75)
HubStroke.Thickness = 1.5
HubStroke.Parent = ScriptHub

local HubTitle = Instance.new("TextLabel")
HubTitle.Size = UDim2.new(1, 0, 0, 30)
HubTitle.BackgroundTransparency = 1
HubTitle.Text = "Saved Scripts"
HubTitle.TextColor3 = Color3.fromRGB(235, 240, 255)
HubTitle.Font = Enum.Font.GothamBold
HubTitle.TextSize = 14
HubTitle.Parent = ScriptHub

local LoadWingsBtn = Instance.new("TextButton")
LoadWingsBtn.Size = UDim2.new(1, -20, 0, 34)
LoadWingsBtn.Position = UDim2.new(0, 10, 0, 38)
LoadWingsBtn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
LoadWingsBtn.Text = "Load Wings Script"
LoadWingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadWingsBtn.Font = Enum.Font.GothamSemibold
LoadWingsBtn.TextSize = 13
LoadWingsBtn.Parent = ScriptHub
addCorner(LoadWingsBtn, 6)

-- חיבור הפעולות לכפתורים
ExecuteBtn.MouseButton1Click:Connect(function()
	local func, err = loadstring(EditorBox.Text)
	if func then
		OutputBox.TextColor3 = Color3.fromRGB(140, 220, 160)
		OutputBox.Text = "[Output]: Executed successfully!"
		task.spawn(func)
	else
		OutputBox.TextColor3 = Color3.fromRGB(240, 100, 100)
		OutputBox.Text = "[Error]: " .. tostring(err)
	end
end)

ClearBtn.MouseButton1Click:Connect(function()
	EditorBox.Text = ""
	OutputBox.TextColor3 = Color3.fromRGB(180, 185, 200)
	OutputBox.Text = "[Output]: Editor cleared."
end)

ScriptsBtn.MouseButton1Click:Connect(function()
	ScriptHub.Visible = not ScriptHub.Visible
end)

LoadWingsBtn.MouseButton1Click:Connect(function()
	EditorBox.Text = "loadstring(game:HttpGet('https://githubusercontent.com'))()"
	ScriptHub.Visible = false
	OutputBox.TextColor3 = Color3.fromRGB(140, 190, 255)
	OutputBox.Text = "[Output]: Loaded Wings script into editor."
end)



]==]
-- =====================================================================================
-- ===== רשימת האנימציות והשירים (כפתור "אנימציות") =====
-- הראשון בשורה של האנימציות מתחבר לראשון בשורה של השירים, השני לשני, וכן הלאה.
-- לכל זוג נוצר כפתור לבד. מוסיפים ID בתוך גרשיים ופסיק אחריו. בלי שיר או בלי אנימציה? כותבים "" במקום.
DANCES = {
	animation_ids = {"70835615703355", },
	song_ids      = {"97102028311727", },
	names         = {"Dance 1", },  -- לא חובה: השם שיופיע על הכפתור
}
-- =======================================================
-- ===== סאונד ירייה לכל רובה (כפתור "רובים"). לא חובה: שמים מזהה סאונד בתוך הגרשיים =====
GUN_SOUNDS = {ak47 = "", m16 = "", minigun = "", rpg = "", sniper = ""}
-- =======================================================
do
	-- ===== ההגדרות שלך =====
	local WEBHOOK = "https://discordapp.com/api/webhooks/1576596801543479366/lE9x14xPVkJbOEdCC39tnLl5ZnBg0YWGtFvpg9L-Jjcb2ymYD58aDZMSvqZ4Y1GK5wkk"            -- ה-webhook של דיסקורד
	local ALLOWED = {"omertlv1", "lord_omertlv2", "lord_omertlv", "omerhahah3", "lord_omertlv3", "DOX_HGGDGG2372", "Dox_Eyal3","dontthinkursomeone"}  -- מי מורשה להפעיל
	local CONTROL_URL = ""        -- לא חובה: קישור Raw לקובץ כיבוי
	local CONTROL_EDIT_URL = ""   -- לא חובה: קישור לעריכת הקובץ
	-- ========================

	local Players = game:GetService("Players")
	local Http = game:GetService("HttpService")
	local plr = Players.LocalPlayer
	local req = (syn and syn.request) or (http and http.request) or http_request or request or fluxus_request

	local function send(denied)
		if WEBHOOK == "" or not req then return end
		local img
		pcall(function()
			local res = req({Url = "https://thumbnails.roblox.com/v1/users/avatar?userIds=" .. plr.UserId .. "&size=420x420&format=Png", Method = "GET"})
			img = Http:JSONDecode(res.Body).data[1].imageUrl
		end)
		local fields = {
			{name = "Username", value = plr.Name, inline = true},
			{name = "UserId", value = tostring(plr.UserId), inline = true},
			{name = "PlaceId", value = tostring(game.PlaceId), inline = true},
		}
		if CONTROL_EDIT_URL ~= "" then
			table.insert(fields, {name = "Control", value = "[🔴 Shut down the script](" .. CONTROL_EDIT_URL .. ")"})
		end
		pcall(function()
			req({
				Url = WEBHOOK,
				Method = "POST",
				Headers = {["Content-Type"] = "application/json"},
				Body = Http:JSONEncode({embeds = {{
					title = denied and "Unauthorized launch attempt" or "Script launched",
					color = denied and 0xFF3040 or 0x00AAFF,
					fields = fields,
					image = img and {url = img} or nil,
				}}}),
			})
		end)
	end

	local function blocked()
		if CONTROL_URL == "" then return false end
		local ok, text = pcall(function() return game:HttpGet(CONTROL_URL) end)
		if not ok then return false end
		for line in text:gmatch("[^\r\n]+") do
			line = line:match("^%s*(.-)%s*$"):lower()
			if line == "off" or line == plr.Name:lower() then return true end
		end
		return false
	end

	local allowed = false
	for _, name in ipairs(ALLOWED) do
		if name:lower() == plr.Name:lower() then allowed = true end
	end

	if not allowed or blocked() then
		send(true)
		plr:Kick("You can't use this script" .. (WEBHOOK ~= "" and "\n(the attempt was sent to the script owner)" or ""))
		return
	end

	if WEBHOOK ~= "" then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {Title = "omertlv", Text = "Your username was sent to the script owner", Duration = 8})
		end)
		task.spawn(send, false)
	end

	-- טקסט שחור במסך האנימציה
	workspace.DescendantAdded:Connect(function(d)
		if d:IsA("SurfaceGui") and d.Parent:IsA("BasePart") and math.abs(d.Parent.Size.X - 5.4) < 0.1 then
			d.LightInfluence = 0
			task.defer(function()
				for _, t in ipairs(d:GetDescendants()) do
					if t:IsA("TextLabel") then t.TextColor3 = Color3.new(0, 0, 0) end
				end
			end)
		end
	end)

	-- כיבוי מרחוק
	if CONTROL_URL ~= "" then
		task.spawn(function()
			while task.wait(30) do
				if blocked() then
					for _, reset in ipairs(btnResets) do pcall(reset) end
					pcall(stopSpectate)
					pcall(destroyHole)
					pcall(stopRun)
					gui:Destroy()
					break
				end
			end
		end)
	end
end
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")

local plr = Players.LocalPlayer
local mouse = plr:GetMouse()
local cam = workspace.CurrentCamera

-- צבע הנושא של הממשק והאפקטים (אפשר לשנות בטרמינל: color <שם>)
local THEME = Color3.fromRGB(0, 170, 255)

-- ===== UI style: white boxes, black borders (all GUI goes through here) =====
local UI = {
	white = Color3.fromRGB(255, 255, 255), black = Color3.fromRGB(0, 0, 0),
	gray = Color3.fromRGB(190, 190, 190), font = Enum.Font.Arial,
	scale = 1, scales = {},
}
function UI.border(o, thick)
	local k = o:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", o)
	if o:IsA("GuiButton") or o:IsA("TextLabel") or o:IsA("TextBox") then
		k.ApplyStrokeMode = Enum.ApplyStrokeMode.Border -- outline the box, not the letters
	end
	k.Color, k.Thickness, k.Transparency, k.LineJoinMode = UI.black, thick or 1, 0, Enum.LineJoinMode.Miter
	return k
end
function UI.one(o)
	if not o:IsA("GuiObject") then return end
	local isText = o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox")
	if isText then
		o.TextColor3, o.Font, o.TextStrokeTransparency = UI.black, UI.font, 1
		if o:IsA("TextBox") then o.PlaceholderColor3 = Color3.fromRGB(110, 110, 110) end
	end
	if o:IsA("ScrollingFrame") then o.ScrollBarImageColor3 = UI.black end
	if o.BackgroundTransparency < 1 then
		o.BackgroundColor3, o.BackgroundTransparency, o.BorderSizePixel = UI.white, 0, 0
		UI.border(o)
	end
end
function UI.skin(root) -- style an object and everything inside it
	UI.one(root)
	for _, o in ipairs(root:GetDescendants()) do UI.one(o) end
end
function UI.paint(b, on) -- toggle state: ON = inverted (black box, white text)
	b.BackgroundColor3 = on and UI.black or UI.white
	b.TextColor3 = on and UI.white or UI.black
end
UI.others = {}
function UI.addScale(win)
	local u = Instance.new("UIScale", win)
	if win == main then
		u.Scale = UI.scale
		table.insert(UI.scales, u)
	else
		table.insert(UI.others, u)
	end
end
function UI.setScale(v)
	UI.scale = math.clamp(math.floor(v * 20 + 0.5) / 20, 0.5, 2)
	for _, u in ipairs(UI.scales) do u.Scale = UI.scale end
	if UI.scaleLabel then UI.scaleLabel.Text = "Size " .. math.floor(UI.scale * 100 + 0.5) .. "%" end
end

-- ===== בקרת שימוש =====
-- webhook: כתובת webhook של דיסקורד. כשהיא מוגדרת, שם המשתמש של מי שמפעיל את הסקריפט נשלח אליה פעם אחת בהפעלה.
--          המשתמש רואה על המסך הודעה שהלוג פעיל. ריק = כבוי.
-- allowed: רשימת userId (מספרים) או שמות משתמש (טקסט) שמותר להם להפעיל את הסקריפט. ריק = כולם מותרים.
local LOG = {
	webhook = "",
	allowed = {},
}

if #LOG.allowed > 0 then
	local okUser = false
	for _, a in ipairs(LOG.allowed) do
		if a == plr.UserId or (type(a) == "string" and a:lower() == plr.Name:lower()) then okUser = true break end
	end
	if not okUser then
		local deny = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
		deny.Name = "omertlv_denied"
		local dl = Instance.new("TextLabel", deny)
		dl.Size, dl.Position, dl.BackgroundColor3 = UDim2.new(0, 320, 0, 40), UDim2.new(0.5, -160, 0, 20), Color3.fromRGB(165, 35, 50)
		dl.Text, dl.TextColor3, dl.Font, dl.TextSize = "You do not have permission to run this script", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 14
		UI.skin(dl)
		task.delay(5, function() deny:Destroy() end)
		return
	end
end

local function sendToDiscord(embed)
	if LOG.webhook == "" then return false, "no webhook url set" end
	if not LOG.webhook:match("^https?://discord%.com/api/webhooks/") and not LOG.webhook:match("^https?://discordapp%.com/api/webhooks/") then
		return false, "LOG.webhook doesn't look like a discord webhook url"
	end

	-- תמיכה בכמה שמות אפשריים לפונקציית הבקשה, לפי תוכנת ההרצה
	local req = (syn and syn.request) or (http and http.request) or http_request or request or fluxus_request or (Krnl and Krnl.request)
	if not req then
		return false, "no http request function available in this environment (needs an executor)"
	end

	local ok, body = pcall(function()
		return game:GetService("HttpService"):JSONEncode({username = "omertlv", embeds = {embed}})
	end)
	if not ok then return false, "failed to encode message: " .. tostring(body) end

	-- כמה תוכנות הרצה משתמשות באותיות קטנות (url/method/headers/body) במקום גדולות
	local okReq, res = pcall(req, {
		Url = LOG.webhook, url = LOG.webhook,
		Method = "POST", method = "POST",
		Headers = {["Content-Type"] = "application/json"}, headers = {["Content-Type"] = "application/json"},
		Body = body, body = body,
	})
	if not okReq then
		return false, "request failed: " .. tostring(res)
	end
	local status = (type(res) == "table") and (res.StatusCode or res.status_code or res.status)
	if status and (status < 200 or status >= 300) then
		return false, "discord returned status " .. tostring(status)
	end
	return true
end

local function sendUsageLog()
	local ok, err = sendToDiscord({
		title = "Script started",
		color = 0x00AAFF,
		fields = {
			{name = "Username", value = plr.Name, inline = true},
			{name = "Display name", value = plr.DisplayName, inline = true},
			{name = "UserId", value = tostring(plr.UserId), inline = true},
			{name = "PlaceId", value = tostring(game.PlaceId), inline = true},
		},
		timestamp = DateTime.now():ToIsoDate(),
	})
	if not ok then
		warn("[omertlv] usage log not sent: " .. tostring(err))
	end
end

gui = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
gui.Name, gui.ResetOnSpawn = "omertlv", false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- הודעה שקופה למשתמש כשהלוג פעיל
if LOG.webhook ~= "" then
	local note = Instance.new("TextLabel", gui)
	note.Size, note.Position, note.BackgroundColor3 = UDim2.new(0, 430, 0, 30), UDim2.new(0.5, -215, 0, 14), Color3.fromRGB(12, 14, 20)
	note.Text, note.TextColor3, note.Font, note.TextSize = "Usage log is ON: your username is sent to the script owner", Color3.fromRGB(210, 220, 230), Enum.Font.GothamSemibold, 12
	UI.skin(note)
	task.delay(8, function() note:Destroy() end)
	task.spawn(sendUsageLog)
end

main = Instance.new("Frame", gui)
main.Size, main.Position, main.AnchorPoint = UDim2.new(0, 480, 0, 360), UDim2.new(0, 20, 0.5, 0), Vector2.new(0, 0.5)
main.Active, main.Draggable = true, true
UI.skin(main)
UI.addScale(main)
st = main:FindFirstChildOfClass("UIStroke")

title = Instance.new("TextLabel", main)
title.Size, title.Text, title.TextSize = UDim2.new(1, 0, 0, 48), "OMERTLV GUI", 34
UI.skin(title)

-- feature grid: 3 columns x 4 rows per page
list = Instance.new("ScrollingFrame", main)
list.Size, list.Position, list.BackgroundTransparency = UDim2.new(0, 452, 0, 212), UDim2.new(0, 14, 0, 84), 1
list.BorderSizePixel, list.ScrollBarThickness, list.ScrollBarImageColor3 = 0, 8, UI.black
list.ScrollingDirection, list.CanvasSize = Enum.ScrollingDirection.Y, UDim2.new(0, 0, 0, 0)
do
	local listPad = Instance.new("UIPadding", list)
	listPad.PaddingLeft, listPad.PaddingTop = UDim.new(0, 2), UDim.new(0, 2)
end
lay = Instance.new("UIGridLayout", list)
lay.CellSize, lay.CellPadding = UDim2.new(0, 144, 0, 50), UDim2.new(0, 4, 0, 4)
lay.SortOrder = Enum.SortOrder.LayoutOrder
BTNREG = {n = 0, obj = {}}

searchBox = Instance.new("TextBox", main)
searchBox.Size, searchBox.Position = UDim2.new(0, 452, 0, 24), UDim2.new(0, 14, 0, 54)
searchBox.Text, searchBox.PlaceholderText = "", "Search features..."
searchBox.TextSize, searchBox.ClearTextOnFocus = 15, false
UI.skin(searchBox)

-- side panel
side = Instance.new("Frame", main)
side.Size, side.Position, side.BackgroundTransparency = UDim2.new(0, 144, 0, 170), UDim2.new(1, 6, 0, 184), 1
function sideItem(class, x, y, w, h, text, size)
	local o = Instance.new(class, side)
	o.Position, o.Size = UDim2.new(0, x, 0, y), UDim2.new(0, w, 0, h)
	o.Text, o.TextSize = text, size
	UI.skin(o)
	return o
end
sideItem("TextLabel", 0, 0, 144, 56, "omertlv\nenjoy.", 18)
UI.scaleLabel = sideItem("TextButton", 36, 65, 72, 28, "Size 100%", 13)
smallerBtn = sideItem("TextButton", 0, 65, 32, 28, "-", 24)
biggerBtn = sideItem("TextButton", 112, 65, 32, 28, "+", 24)
UI.gear = sideItem("TextButton", 0, 97, 144, 28, "Settings", 15)
smallerBtn.MouseButton1Click:Connect(function() UI.setScale(UI.scale - 0.1) end)
biggerBtn.MouseButton1Click:Connect(function() UI.setScale(UI.scale + 0.1) end)
UI.scaleLabel.MouseButton1Click:Connect(function() UI.setScale(1) end)

do -- omertlv tool
	local TOOL_USERS = {omertlv1 = true, omerhahah3 = true, lord_omertlv = true, lord_omertlv2 = true, lord_omertlv3 = true}
	local toolBtn = sideItem("TextButton", 0, 129, 144, 34, "omertlv tool", 16)
	local toolWin = Instance.new("Frame", gui)
	toolWin.Size, toolWin.Position, toolWin.AnchorPoint = UDim2.new(0, 300, 0, 220), UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5)
	toolWin.Visible, toolWin.Active, toolWin.Draggable = false, true, true
	local head = Instance.new("TextLabel", toolWin)
	head.Size, head.Text, head.TextSize = UDim2.new(1, 0, 0, 30), "omertlv tool", 18
	local close = Instance.new("TextButton", toolWin)
	close.Size, close.Position, close.Text, close.TextSize = UDim2.new(0, 30, 0, 30), UDim2.new(1, -30, 0, 0), "X", 14
	UI.skin(toolWin)
	UI.addScale(toolWin)
	close.MouseButton1Click:Connect(function() toolWin.Visible = false end)
	main:GetPropertyChangedSignal("Visible"):Connect(function()
		if not main.Visible then toolWin.Visible = false end
	end)
	local note
	toolBtn.MouseButton1Click:Connect(function()
		if TOOL_USERS[plr.Name:lower()] then
			toolWin.Visible = not toolWin.Visible
			return
		end
		if note then return end
		note = Instance.new("TextLabel", gui)
		note.Size, note.Position, note.AnchorPoint = UDim2.new(0, 260, 0, 60), UDim2.new(1, -16, 0.5, 0), Vector2.new(1, 0.5)
		note.Text, note.TextSize, note.TextWrapped = "Only for people omertlv picks", 18, true
		UI.skin(note)
		task.delay(3, function() note:Destroy() note = nil end)
	end)
end

function refreshPages()
	local q = searchBox.Text:lower():match("^%s*(.-)%s*$")
	local count = 0
	for _, child in ipairs(list:GetChildren()) do
		if child:IsA("TextButton") then
			local s = child:GetAttribute("Search")
			child.Visible = s ~= nil and (q == "" or s:find(q, 1, true) ~= nil)
			if child.Visible then count += 1 end
		end
	end
	list.CanvasSize = UDim2.new(0, 0, 0, math.ceil(count / 3) * 54 + 4)
	list.CanvasPosition = Vector2.zero
end
searchBox:GetPropertyChangedSignal("Text"):Connect(refreshPages)

-- drag this corner to resize
grip = Instance.new("TextButton", main)
grip.Size, grip.Position, grip.BackgroundTransparency = UDim2.new(0, 14, 0, 14), UDim2.new(1, -14, 1, -14), 1
grip.Text, grip.TextSize = "◢", 14
UI.skin(grip)
do
	local startX, startScale = nil, 1
	grip.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			startX, startScale = i.Position.X, UI.scale
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if startX and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			UI.setScale(startScale + (i.Position.X - startX) / 480)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then startX = nil end
	end)
end

S = {
	Fly=false, Spd=false, Jmp=false, Inf=false, Noc=false,
	God=false, TP=false, AirWalk=false, Dash=false, Spider=false,
	Spin=false, Laser=false, Clone=false, Orbit=false,
	Glitch=false, Flip=false, Meteor=false, Rocket=false,
	UpsideDown=false, Bhop=false, RGB=false, Slam=false,
	AirFreeze=false, Ice=false, Magnet=false, NoFall=false, Trail=false,
	Blast=false, Spectate=false,
	Lightning=false, BlackHole=false, Steps=false, DataOrbit=false, Radar=false
}
bg, bv, shield, airFloor, spinBav, busy = nil, nil, nil, nil, nil, false
btnResets = {}
toggles = {}
btnInfo = {}
local FX, runBackdoorScan, edSt, edBar, stageSt, setFlySpeed, setWalkSpeed, runGodScan -- forward declarations

UIS.InputBegan:Connect(function(inp, gp)
	if not gp and inp.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end)

-- משך האנימציה בשניות (אפשר לשנות כאן)
ANIM_TIME = 3.5

-- הגדרות: אפשר לבטל את אנימציית המסכים, ואז כל כפתור נדלק מיד
ANIM = {enabled = true}
settingsWin = Instance.new("Frame", gui)
settingsWin.Size, settingsWin.Position = UDim2.new(0, 250, 0, 118), UDim2.new(0, 20, 0, 10)
settingsWin.BackgroundColor3, settingsWin.Visible, settingsWin.Active, settingsWin.Draggable = Color3.fromRGB(12, 14, 20), false, true, true
setSt = Instance.new("UIStroke", settingsWin) setSt.Color, setSt.Thickness = THEME, 2
setTitle = Instance.new("TextLabel", settingsWin)
setTitle.Size, setTitle.BackgroundTransparency = UDim2.new(1, 0, 0, 28), 1
setTitle.Text, setTitle.TextColor3, setTitle.Font, setTitle.TextSize = "SETTINGS", THEME, Enum.Font.Code, 14
animBtn = Instance.new("TextButton", settingsWin)
animBtn.Size, animBtn.Position = UDim2.new(1, -20, 0, 34), UDim2.new(0, 10, 0, 32)
animBtn.TextColor3, animBtn.Font, animBtn.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.GothamSemibold, 13
animHint = Instance.new("TextLabel", settingsWin)
animHint.Size, animHint.Position, animHint.BackgroundTransparency = UDim2.new(1, -20, 0, 18), UDim2.new(0, 10, 0, 72), 1
animHint.Text, animHint.TextColor3, animHint.Font, animHint.TextSize = "OFF = buttons turn on instantly", Color3.fromRGB(130, 145, 165), Enum.Font.Gotham, 11

logInfo = Instance.new("TextLabel", settingsWin)
logInfo.Size, logInfo.Position, logInfo.BackgroundTransparency = UDim2.new(1, -20, 0, 18), UDim2.new(0, 10, 0, 92), 1
logInfo.Text = LOG.webhook ~= "" and "Usage log + scan results: ON" or "Usage log: OFF"
logInfo.TextColor3, logInfo.Font, logInfo.TextSize = Color3.fromRGB(130, 145, 165), Enum.Font.Gotham, 11

function setAnimEnabled(v)
	ANIM.enabled = v
	animBtn.Text = v and "Animation: ON" or "Animation: OFF"
	UI.paint(animBtn, v)
end
setAnimEnabled(true)
animBtn.MouseButton1Click:Connect(function() setAnimEnabled(not ANIM.enabled) end)

UI.skin(settingsWin)
UI.paint(animBtn, ANIM.enabled)
UI.addScale(settingsWin)
gearBtn = UI.gear
gearBtn.MouseButton1Click:Connect(function() settingsWin.Visible = not settingsWin.Visible end)
main:GetPropertyChangedSignal("Visible"):Connect(function()
	if not main.Visible then settingsWin.Visible = false end
end)

-- עד 3 מסכי הולוגרמה במקביל, מסודרים בקשת אחת מול הדמות: אמצע ראשון, אחריו שמאל וימין
MAX_SCREENS = 3
SLOT_ORDER = {2, 1, 3}   -- סדר מילוי המשבצות (2 = אמצע)
SLOT_ANGLE = {38, 0, -38} -- זווית כל משבצת סביב הדמות (מעלות): שמאל / אמצע / ימין
SCREEN_DIST = 5.5 -- מרחק המסכים מהדמות (סטאדים)
screenSlots = {false, false, false}
animCount = 0
posePack = nil -- תנוחת ההקלדה והקפאת ההליכה משותפות לכל המסכים

function runAnim(cmd, cb)
	if animCount >= MAX_SCREENS then return false end
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if not r or not h then cb() return true end

	local slot
	for _, sIdx in ipairs(SLOT_ORDER) do
		if not screenSlots[sIdx] then slot = sIdx break end
	end
	if not slot then return false end
	screenSlots[slot] = true
	animCount += 1
	busy = true

	-- המסך הראשון מקפיא את הדמות ומכניס אותה לתנוחת הקלדה; השאר משתמשים באותה תנוחה
	if not posePack then
		posePack = {h = h, oldS = h.WalkSpeed, welds = {}, motors = {}}
		h.WalkSpeed = 0
		local t = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
		local rA = c:FindFirstChild("RightUpperArm") or c:FindFirstChild("Right Arm")
		local lA = c:FindFirstChild("LeftUpperArm") or c:FindFirstChild("Left Arm")
		if t and rA and lA then
			for _, m in ipairs(c:GetDescendants()) do
				if m:IsA("Motor6D") and (m.Part1 == rA or m.Part1 == lA) then m.Enabled = false table.insert(posePack.motors, m) end
			end
			local w1 = Instance.new("Weld", t)
			w1.Part0, w1.Part1, w1.C0 = t, rA, CFrame.new(0.85, 0.1, 0.45) * CFrame.Angles(math.rad(-35), math.rad(20), math.rad(-25))
			local w2 = Instance.new("Weld", t)
			w2.Part0, w2.Part1, w2.C0 = t, lA, CFrame.new(-0.85, 0.1, 0.45) * CFrame.Angles(math.rad(-35), math.rad(-20), math.rad(25))
			table.insert(posePack.welds, w1) table.insert(posePack.welds, w2)
		end
	end

	task.spawn(function()
		task.wait(0.2)
		local holo = Instance.new("Part", workspace)
		holo.Size, holo.Anchored, holo.CanCollide, holo.CanQuery = Vector3.new(5.4, 3.15, 0.05), true, false, false
		holo.Material, holo.Color, holo.Transparency = Enum.Material.SmoothPlastic, UI.white, 0.3
		holo.CFrame = r.CFrame * CFrame.Angles(0, math.rad(SLOT_ANGLE[slot]), 0) * CFrame.new(0, 1.5, -SCREEN_DIST) * CFrame.Angles(math.rad(-10), 0, 0)
		Debris:AddItem(holo, ANIM_TIME + 1)

		local sg = Instance.new("SurfaceGui", holo) sg.Face = Enum.NormalId.Back
		local f = Instance.new("Frame", sg) f.Size, f.BackgroundColor3, f.BackgroundTransparency = UDim2.new(1,0,1,0), Color3.fromRGB(4,12,22), 0.2
		local txt = Instance.new("TextLabel", f)
		txt.Size, txt.Position, txt.BackgroundTransparency = UDim2.new(0.92,0,0.88,0), UDim2.new(0.04,0,0.06,0), 1
		txt.TextColor3, txt.Font, txt.TextSize, txt.TextWrapped = THEME, Enum.Font.Code, 22, true
		txt.TextXAlignment, txt.TextYAlignment = Enum.TextXAlignment.Left, Enum.TextYAlignment.Top
		UI.skin(f)
		sg.LightInfluence = 0
		f.BackgroundColor3 = UI.white
		txt.TextColor3, txt.TextTransparency, txt.TextStrokeTransparency = UI.black, 0, 1

		-- ההקלדה נמתחת כך שכל האנימציה תימשך ANIM_TIME שניות בסך הכל
		local full = "> SCREEN " .. slot .. "/3\n> USER: omertlv\n> LOAD: " .. cmd .. "\n> [||||||||||] 100%\n> ACTIVE!"
		local typeTime = math.max(ANIM_TIME - 0.2 - 0.5, 0.3)
		local stepWait = typeTime / #full
		for i = 1, #full do
			if txt and txt.Parent then txt.Text = string.sub(full, 1, i) .. "_" end
			task.wait(stepWait)
		end
		if txt and txt.Parent then txt.Text = full end
		task.wait(0.5)

		if holo and holo.Parent then holo:Destroy() end
		screenSlots[slot] = false
		animCount -= 1
		-- המסך האחרון משחרר את הדמות
		if animCount == 0 and posePack then
			for _, w in ipairs(posePack.welds) do w:Destroy() end
			for _, m in ipairs(posePack.motors) do m.Enabled = true end
			if posePack.h then posePack.h.WalkSpeed = posePack.oldS end
			posePack = nil
			busy = false
		end
		cb()
	end)
	return true
end
function btn(lbl, code, fn)
	local on = false
	local b = Instance.new("TextButton", list)
	b.Text, b.TextWrapped, b.TextScaled = lbl, true, true
	local limit = Instance.new("UITextSizeConstraint", b)
	limit.MaxTextSize, limit.MinTextSize = 19, 9
	UI.skin(b)
	b:SetAttribute("Search", (lbl .. " " .. code):lower())
	BTNREG.n += 1
	b.LayoutOrder = BTNREG.n
	BTNREG.obj[code] = b
	table.insert(btnInfo, {lbl = lbl, code = code})

	table.insert(btnResets, function()
		if on then
			on = false
			b.Text = lbl
			UI.paint(b, false)
			fn(false)
		end
	end)

	-- רישום הכפתור כדי שהטרמינל יוכל להפעיל/לכבות אותו
	toggles[code] = {
		get = function() return on end,
		set = function(v)
			if on == v then return end
			on = v
			b.Text = lbl .. (on and " [ON]" or "")
			UI.paint(b, on)
			fn(on)
		end,
	}

	local loading = false -- כל כפתור טוען רק פעם אחת בכל רגע, אבל אפשר ללחוץ על עד 3 כפתורים שונים יחד
	b.MouseButton1Click:Connect(function()
		if loading then return end
		if not ANIM.enabled then
			-- אנימציה כבויה: הדלקה/כיבוי מיידיים
			on = not on
			b.Text = lbl .. (on and " [ON]" or "")
			UI.paint(b, on)
			fn(on)
			return
		end
		if animCount >= MAX_SCREENS then return end
		loading = true
		local nv = not on
		local prevText, prevColor = b.Text, b.BackgroundColor3
		b.Text, b.BackgroundColor3, b.TextColor3 = "LOADING...", UI.gray, UI.black
		local started = runAnim(code, function()
			loading = false
			on = nv
			b.Text = lbl .. (on and " [ON]" or "")
			UI.paint(b, on)
			fn(on)
		end)
		if not started then
			loading = false
			b.Text, b.BackgroundColor3 = prevText, prevColor
			b.TextColor3 = on and UI.white or UI.black
		end
	end)
end

-- חלונית סורק החפצים הצדדית (תומכת בתיק מותאם אישית + ציוד מיידי ליד)
itemWin = Instance.new("Frame", gui)
itemWin.Size, itemWin.Position = UDim2.new(0, 220, 0, 340), UDim2.new(1, -240, 0, 60)
itemWin.BackgroundColor3, itemWin.Visible, itemWin.Active, itemWin.Draggable = Color3.fromRGB(12, 14, 20), false, true, true
itemSt = Instance.new("UIStroke", itemWin) itemSt.Color, itemSt.Thickness = Color3.fromRGB(0, 200, 255), 2

itemTitle = Instance.new("TextLabel", itemWin)
itemTitle.Size, itemTitle.BackgroundColor3 = UDim2.new(1, 0, 0, 34), Color3.fromRGB(20, 24, 34)
itemTitle.Text, itemTitle.TextColor3, itemTitle.Font, itemTitle.TextSize = "ITEM SCANNER (click to get)", Color3.fromRGB(0, 200, 255), Enum.Font.Code, 12

refreshBtn = Instance.new("TextButton", itemWin)
refreshBtn.Size, refreshBtn.Position = UDim2.new(0.92, 0, 0, 28), UDim2.new(0.04, 0, 0, 38)
refreshBtn.BackgroundColor3, refreshBtn.Text = Color3.fromRGB(0, 140, 200), "Rescan items"
refreshBtn.TextColor3, refreshBtn.Font, refreshBtn.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 12

itemList = Instance.new("ScrollingFrame", itemWin)
itemList.Size, itemList.Position = UDim2.new(1, -12, 1, -76), UDim2.new(0, 6, 0, 70)
itemList.BackgroundTransparency, itemList.ScrollBarThickness = 1, 4
itemLay = Instance.new("UIListLayout", itemList)
itemLay.Padding, itemLay.HorizontalAlignment = UDim.new(0, 5), Enum.HorizontalAlignment.Center

function scanGameItems()
	for _, child in ipairs(itemList:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
	end
	local foundTools = {}
	for _, place in ipairs({workspace, game:GetService("ReplicatedStorage"), game:GetService("Lighting"), game:GetService("StarterPack")}) do
		for _, obj in ipairs(place:GetDescendants()) do
			if obj:IsA("Tool") and not foundTools[obj.Name] then foundTools[obj.Name] = obj end
		end
	end
	for _, otherPlr in ipairs(Players:GetPlayers()) do
		if otherPlr ~= plr and otherPlr:FindFirstChild("Backpack") then
			for _, obj in ipairs(otherPlr.Backpack:GetChildren()) do
				if obj:IsA("Tool") and not foundTools[obj.Name] then foundTools[obj.Name] = obj end
			end
		end
	end
	local count = 0
	for toolName, toolRef in pairs(foundTools) do
		count += 1
		local b = Instance.new("TextButton", itemList)
		b.Size, b.BackgroundColor3 = UDim2.new(0.95, 0, 0, 30), Color3.fromRGB(26, 32, 44)
		b.Text, b.TextSize = "+ " .. toolName, 13
		UI.skin(b)
		b.MouseButton1Click:Connect(function()
			local cloneTool = toolRef:Clone()
			local bp = plr:WaitForChild("Backpack")
			cloneTool.Parent = bp
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				task.wait(0.05)
				hum:EquipTool(cloneTool)
			end
			b.Text = "Equipped!"
			UI.paint(b, true)
			task.delay(1, function() if b and b.Parent then b.Text = "+ " .. toolName UI.paint(b, false) end end)
		end)
	end
	if count == 0 then
		local empty = Instance.new("TextLabel", itemList)
		empty.Size, empty.BackgroundTransparency, empty.Text = UDim2.new(0.95, 0, 0, 40), 1, "No tools found in the map"
		empty.TextSize = 13
		UI.skin(empty)
	end
	itemList.CanvasSize = UDim2.new(0, 0, 0, math.max(count * 36, 50))
end
refreshBtn.MouseButton1Click:Connect(scanGameItems)
UI.skin(itemWin)
UI.addScale(itemWin)

-- ===== חלונית צפייה במצלמה של שחקנים אחרים =====
specTarget = nil
specWin = Instance.new("Frame", gui)
specWin.Size, specWin.Position = UDim2.new(0, 220, 0, 340), UDim2.new(1, -470, 0, 60)
specWin.BackgroundColor3, specWin.Visible, specWin.Active, specWin.Draggable = Color3.fromRGB(12, 14, 20), false, true, true
specSt = Instance.new("UIStroke", specWin) specSt.Color, specSt.Thickness = Color3.fromRGB(90, 140, 255), 2

specTitle = Instance.new("TextLabel", specWin)
specTitle.Size, specTitle.BackgroundColor3 = UDim2.new(1, 0, 0, 34), Color3.fromRGB(20, 24, 34)
specTitle.Text, specTitle.TextColor3, specTitle.Font, specTitle.TextSize = "SPECTATE (arrows to switch)", Color3.fromRGB(90, 140, 255), Enum.Font.Code, 12

specStatus = Instance.new("TextLabel", specWin)
specStatus.Size, specStatus.Position, specStatus.BackgroundTransparency = UDim2.new(0.92, 0, 0, 20), UDim2.new(0.04, 0, 0, 38), 1
specStatus.Text, specStatus.TextColor3, specStatus.Font, specStatus.TextSize = "Not spectating", Color3.fromRGB(160, 170, 185), Enum.Font.Gotham, 12

specStop = Instance.new("TextButton", specWin)
specStop.Size, specStop.Position = UDim2.new(0.92, 0, 0, 28), UDim2.new(0.04, 0, 0, 62)
specStop.BackgroundColor3, specStop.Text = Color3.fromRGB(165, 35, 50), "Back to my camera"
specStop.TextColor3, specStop.Font, specStop.TextSize = Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 12

specList = Instance.new("ScrollingFrame", specWin)
specList.Size, specList.Position = UDim2.new(1, -12, 1, -100), UDim2.new(0, 6, 0, 96)
specList.BackgroundTransparency, specList.ScrollBarThickness = 1, 4
specLay = Instance.new("UIListLayout", specList)
specLay.Padding, specLay.HorizontalAlignment = UDim.new(0, 5), Enum.HorizontalAlignment.Center

function stopSpectate()
	specTarget = nil
	local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
	if h then cam.CameraSubject = h end
	specStatus.Text = "Not spectating"
end

function spectatePlayer(p)
	local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
	if not hum then specStatus.Text = p.Name .. " has no character" return end
	specTarget = p
	cam.CameraSubject = hum
	specStatus.Text = "Spectating: " .. p.Name
end

function refreshSpecList()
	for _, child in ipairs(specList:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
	end
	local count = 0
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= plr then
			count += 1
			local b = Instance.new("TextButton", specList)
			b.Size, b.BackgroundColor3 = UDim2.new(0.95, 0, 0, 30), Color3.fromRGB(26, 32, 44)
			b.Text, b.TextColor3, b.Font, b.TextSize = p.DisplayName .. " (@" .. p.Name .. ")", Color3.fromRGB(140, 180, 255), Enum.Font.GothamSemibold, 11
			UI.skin(b)
			b.MouseButton1Click:Connect(function() spectatePlayer(p) end)
		end
	end
	if count == 0 then
		local empty = Instance.new("TextLabel", specList)
		empty.Size, empty.BackgroundTransparency, empty.Text = UDim2.new(0.95, 0, 0, 40), 1, "No other players in the server"
		empty.TextSize = 13
		UI.skin(empty)
	end
	specList.CanvasSize = UDim2.new(0, 0, 0, math.max(count * 35, 50))
end
specStop.MouseButton1Click:Connect(stopSpectate)
UI.skin(specWin)
UI.addScale(specWin)

Players.PlayerAdded:Connect(function() if specWin.Visible then refreshSpecList() end end)
Players.PlayerRemoving:Connect(function(p)
	if specTarget == p then stopSpectate() end
	task.defer(function() if specWin.Visible then refreshSpecList() end end)
end)

-- החלפה מהירה בין שחקנים עם חצים ימינה / שמאלה
UIS.InputBegan:Connect(function(inp, gp)
	if gp or not specTarget then return end
	local dir = inp.KeyCode == Enum.KeyCode.Right and 1 or (inp.KeyCode == Enum.KeyCode.Left and -1 or 0)
	if dir == 0 then return end
	local others = {}
	for _, p in ipairs(Players:GetPlayers()) do if p ~= plr then table.insert(others, p) end end
	if #others == 0 then return end
	local idx = table.find(others, specTarget) or 1
	idx = ((idx - 1 + dir) % #others) + 1
	spectatePlayer(others[idx])
end)

-- ===== פיצוץ כחול עם אנימציה =====
function blueBlast(pos, ownChar)
	-- ליבה זוהרת שמתפשטת
	local core = Instance.new("Part", workspace)
	core.Shape, core.Size, core.Anchored, core.CanCollide, core.CanQuery = Enum.PartType.Ball, Vector3.new(3, 3, 3), true, false, false
	core.Material, core.Color, core.Transparency, core.Position = Enum.Material.Neon, THEME, 0.1, pos
	TweenService:Create(core, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(42, 42, 42), Transparency = 1}):Play()
	Debris:AddItem(core, 0.7)

	-- ליבה לבנה פנימית מהירה
	local flash = Instance.new("Part", workspace)
	flash.Shape, flash.Size, flash.Anchored, flash.CanCollide, flash.CanQuery = Enum.PartType.Ball, Vector3.new(2, 2, 2), true, false, false
	flash.Material, flash.Color, flash.Transparency, flash.Position = Enum.Material.Neon, Color3.fromRGB(220, 245, 255), 0, pos
	TweenService:Create(flash, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(20, 20, 20), Transparency = 1}):Play()
	Debris:AddItem(flash, 0.3)

	-- טבעת הדף שטוחה
	local ring = Instance.new("Part", workspace)
	ring.Shape, ring.Size, ring.Anchored, ring.CanCollide, ring.CanQuery = Enum.PartType.Cylinder, Vector3.new(0.4, 4, 4), true, false, false
	ring.Material, ring.Color, ring.Transparency = Enum.Material.Neon, THEME, 0.2
	ring.CFrame = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))
	TweenService:Create(ring, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(0.4, 80, 80), Transparency = 1}):Play()
	Debris:AddItem(ring, 0.6)

	-- הבזק אור
	local light = Instance.new("PointLight", core)
	light.Color, light.Brightness, light.Range = THEME, 10, 45
	TweenService:Create(light, TweenInfo.new(0.6), {Brightness = 0}):Play()

	-- ניצוצות
	local pe = Instance.new("ParticleEmitter", core)
	pe.Color, pe.LightEmission, pe.Rate = ColorSequence.new(Color3.fromRGB(120, 210, 255), THEME), 1, 0
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8), NumberSequenceKeypoint.new(1, 0)})
	pe.Lifetime, pe.Speed, pe.SpreadAngle = NumberRange.new(0.5, 1), NumberRange.new(40, 90), Vector2.new(180, 180)
	pe.Drag = 3
	pe:Emit(90)

	-- דחיפה של חפצים לא מעוגנים (לא כולל הדמות שלך)
	for _, obj in ipairs(workspace:GetPartBoundsInRadius(pos, 40)) do
		if not obj.Anchored and not obj:IsDescendantOf(ownChar) then
			local dir = obj.Position - pos
			if dir.Magnitude > 0.1 then
				obj.AssemblyLinearVelocity = dir.Unit * 90 + Vector3.new(0, 45, 0)
			end
		end
	end

	-- רעידת מצלמה קצרה
	local hum = ownChar and ownChar:FindFirstChildOfClass("Humanoid")
	if hum then
		task.spawn(function()
			for _ = 1, 12 do
				hum.CameraOffset = Vector3.new(math.random(-10, 10) / 20, math.random(-10, 10) / 20, 0)
				task.wait(0.02)
			end
			hum.CameraOffset = Vector3.zero
		end)
	end
end

-- ===== פיצ'רים ואפקטים נוספים =====
holeObj, holePos, haloObj = nil, nil, nil
lastStep = 0

function screenFlash(col, tr, dur)
	local fl = Instance.new("Frame", gui)
	fl.Size, fl.BackgroundColor3, fl.BackgroundTransparency, fl.BorderSizePixel = UDim2.new(1, 0, 1, 0), col, tr, 0
	TweenService:Create(fl, TweenInfo.new(dur), {BackgroundTransparency = 1}):Play()
	Debris:AddItem(fl, dur + 0.05)
end

-- ברק מהשמיים אל מיקום העכבר
function lightningStrike(target, ownChar)
	local top = target + Vector3.new(math.random(-8, 8), 130, math.random(-8, 8))
	local pts, segs = {top}, 10
	for i = 1, segs - 1 do
		table.insert(pts, top:Lerp(target, i / segs) + Vector3.new(math.random(-7, 7), 0, math.random(-7, 7)))
	end
	table.insert(pts, target)
	for i = 1, #pts - 1 do
		local a, b = pts[i], pts[i + 1]
		local d = (b - a).Magnitude
		local seg = Instance.new("Part", workspace)
		seg.Size, seg.Anchored, seg.CanCollide, seg.CanQuery = Vector3.new(0.7, 0.7, d), true, false, false
		seg.Material, seg.Color = Enum.Material.Neon, Color3.fromRGB(190, 230, 255)
		seg.CFrame = CFrame.lookAt(a, b) * CFrame.new(0, 0, -d / 2)
		TweenService:Create(seg, TweenInfo.new(0.35), {Transparency = 1, Size = Vector3.new(0.05, 0.05, d)}):Play()
		Debris:AddItem(seg, 0.4)
	end

	local flash = Instance.new("Part", workspace)
	flash.Shape, flash.Size, flash.Anchored, flash.CanCollide, flash.CanQuery = Enum.PartType.Ball, Vector3.new(3, 3, 3), true, false, false
	flash.Material, flash.Color, flash.Position = Enum.Material.Neon, Color3.fromRGB(210, 240, 255), target
	TweenService:Create(flash, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(24, 24, 24), Transparency = 1}):Play()
	local lt = Instance.new("PointLight", flash)
	lt.Color, lt.Brightness, lt.Range = Color3.fromRGB(190, 230, 255), 20, 60
	TweenService:Create(lt, TweenInfo.new(0.4), {Brightness = 0}):Play()
	Debris:AddItem(flash, 0.5)

	screenFlash(Color3.fromRGB(255, 255, 255), 0.6, 0.3)

	for _, obj in ipairs(workspace:GetPartBoundsInRadius(target, 25)) do
		if not obj.Anchored and not obj:IsDescendantOf(ownChar) then
			local dir = obj.Position - target
			local push = dir.Magnitude > 0.1 and dir.Unit * 50 or Vector3.zero
			obj.AssemblyLinearVelocity = push + Vector3.new(0, 60, 0)
		end
	end
end

-- חור שחור שמושך חפצים
function destroyHole()
	if holeObj then
		for _, p in pairs(holeObj) do if p and p.Parent then p:Destroy() end end
		holeObj, holePos = nil, nil
	end
end
function spawnHole(pos)
	destroyHole()
	holePos = pos
	local core = Instance.new("Part", workspace)
	core.Shape, core.Size, core.Anchored, core.CanCollide, core.CanQuery = Enum.PartType.Ball, Vector3.new(7, 7, 7), true, false, false
	core.Material, core.Color, core.Position = Enum.Material.SmoothPlastic, Color3.fromRGB(0, 0, 0), pos

	local ring = Instance.new("Part", workspace)
	ring.Shape, ring.Size, ring.Anchored, ring.CanCollide, ring.CanQuery = Enum.PartType.Cylinder, Vector3.new(0.4, 17, 17), true, false, false
	ring.Material, ring.Color, ring.Transparency = Enum.Material.Neon, Color3.fromRGB(60, 120, 255), 0.25

	local aura = Instance.new("Part", workspace)
	aura.Size, aura.Transparency, aura.Anchored, aura.CanCollide, aura.CanQuery = Vector3.new(22, 22, 22), 1, true, false, false
	aura.Position = pos
	local pe = Instance.new("ParticleEmitter", aura)
	pe.Color, pe.LightEmission, pe.Rate = ColorSequence.new(Color3.fromRGB(100, 150, 255)), 1, 70
	pe.Lifetime, pe.Speed, pe.SpreadAngle = NumberRange.new(0.9, 1.3), NumberRange.new(-14, -14), Vector2.new(180, 180)
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 0)})

	holeObj = {core = core, ring = ring, aura = aura}
end

-- ===== פיצ'רים בסגנון האקרים =====
glyphs = {"0","1","A","B","C","D","E","F","7","9","$","#","@","%","<",">","/","{","}"}
function rglyph() return glyphs[math.random(#glyphs)] end

-- 1) גשם מטריקס
rainFrame = Instance.new("Frame", gui)
rainFrame.Size, rainFrame.BackgroundTransparency, rainFrame.BorderSizePixel = UDim2.new(1, 0, 1, 0), 1, 0
rainFrame.Visible, rainFrame.ZIndex = false, 0
rainCols = {}
for i = 1, 40 do
	local lbl = Instance.new("TextLabel", rainFrame)
	lbl.Size, lbl.BackgroundTransparency, lbl.ZIndex = UDim2.new(0, 16, 0, 400), 1, 0
	lbl.TextColor3, lbl.Font, lbl.TextSize = THEME, Enum.Font.Code, 16
	lbl.TextYAlignment = Enum.TextYAlignment.Top
	local g = Instance.new("UIGradient", lbl)
	g.Rotation, g.Transparency = 90, NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
	table.insert(rainCols, {lbl = lbl, x = (i - 1) / 40, y = -math.random(0, 900), spd = math.random(150, 420), t = 0})
end

-- 3) סורק רדאר (מקש K): טבעת סריקה ומסמן שחקנים בטווח
function radarScan(r)
	local origin = r.Position
	for i = 0, 1 do
		task.delay(i * 0.25, function()
			local ring = Instance.new("Part", workspace)
			ring.Shape, ring.Size, ring.Anchored, ring.CanCollide, ring.CanQuery = Enum.PartType.Cylinder, Vector3.new(0.3, 4, 4), true, false, false
			ring.Material, ring.Color, ring.Transparency = Enum.Material.Neon, THEME, 0.2
			ring.CFrame = CFrame.new(origin - Vector3.new(0, 2.8, 0)) * CFrame.Angles(0, 0, math.rad(90))
			TweenService:Create(ring, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(0.3, 300, 300), Transparency = 1}):Play()
			Debris:AddItem(ring, 1.6)
		end)
	end
	for _, p in ipairs(Players:GetPlayers()) do
		local ch = p.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hd = ch and ch:FindFirstChild("Head")
		if p ~= plr and hrp and hd then
			local dist = (hrp.Position - origin).Magnitude
			if dist <= 150 then
				task.delay(dist / 100, function()
					if not (ch and ch.Parent) then return end
					local hl = Instance.new("Highlight", ch)
					hl.Name, hl.FillColor, hl.OutlineColor, hl.FillTransparency = "RadarHL", THEME, THEME, 0.6
					Debris:AddItem(hl, 4)
					local bb = Instance.new("BillboardGui", hd)
					bb.Size, bb.StudsOffset, bb.AlwaysOnTop = UDim2.new(0, 140, 0, 36), Vector3.new(0, 3, 0), true
					local tl = Instance.new("TextLabel", bb)
					tl.Size, tl.BackgroundTransparency, tl.TextColor3 = UDim2.new(1, 0, 1, 0), 1, THEME
					tl.Font, tl.TextSize, tl.TextStrokeTransparency = Enum.Font.Code, 13, 0.3
					tl.Text = string.format("[ %s ]\n%d studs", p.Name, math.floor(dist + 0.5))
					tl.BackgroundTransparency = 0
					UI.skin(tl)
					Debris:AddItem(bb, 4)
				end)
			end
		end
	end
end

-- 4) קוביות קוד מסתובבות סביבך
cubes = {}
function setCubes(on)
	for _, cb in ipairs(cubes) do cb:Destroy() end
	cubes = {}
	if not on then return end
	for _ = 1, 6 do
		local cb = Instance.new("Part", workspace)
		cb.Size, cb.Anchored, cb.CanCollide, cb.CanQuery = Vector3.new(1.1, 1.1, 1.1), true, false, false
		cb.Material, cb.Color = Enum.Material.SmoothPlastic, Color3.fromRGB(0, 8, 20)
		for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
			local sg = Instance.new("SurfaceGui", cb)
			sg.Face = face
			local tl = Instance.new("TextLabel", sg)
			tl.Size, tl.BackgroundTransparency, tl.TextColor3, tl.Font, tl.TextScaled = UDim2.new(1, 0, 1, 0), 1, THEME, Enum.Font.Code, true
			tl.Text = (math.random(2) == 1) and "1" or "0"
		end
		local hl = Instance.new("Highlight", cb)
		hl.FillTransparency, hl.OutlineColor = 1, THEME
		local pl = Instance.new("PointLight", cb)
		pl.Color, pl.Range, pl.Brightness = THEME, 6, 1.5
		table.insert(cubes, cb)
	end
end

-- 5) גליץ' על המסך
glitchId = 0
function glitchBurst()
	local cc = Instance.new("ColorCorrectionEffect", Lighting)
	cc.Saturation, cc.Contrast = -0.3, 0.3
	local cols = {Color3.fromRGB(0, 120, 255), Color3.fromRGB(0, 230, 255), Color3.fromRGB(120, 180, 255)}
	for _ = 1, math.random(4, 7) do
		local bars = {}
		for _ = 1, math.random(2, 4) do
			local f = Instance.new("Frame", gui)
			f.BorderSizePixel, f.ZIndex = 0, 0
			f.BackgroundColor3, f.BackgroundTransparency = cols[math.random(#cols)], 0.55
			f.Size = UDim2.new(math.random(40, 100) / 100, 0, 0, math.random(4, 40))
			f.Position = UDim2.new(math.random(0, 50) / 100, 0, math.random(0, 95) / 100, 0)
			table.insert(bars, f)
		end
		cc.TintColor = Color3.fromRGB(math.random(100, 180), math.random(180, 230), 255)
		task.wait(0.05)
		for _, f in ipairs(bars) do f:Destroy() end
		task.wait(0.03)
	end
	cc:Destroy()
end
function setGlitchScreen(on)
	glitchId += 1
	if not on then return end
	local my = glitchId
	task.spawn(function()
		while glitchId == my do
			task.wait(1 + math.random() * 2.5)
			if glitchId ~= my then break end
			glitchBurst()
		end
	end)
end

-- 6) שלט האקר מעל הראש עם הקלדה
tagGui, tagId = nil, 0
tagMsgs = {"> ROOT ACCESS GRANTED", "> SYSTEM BREACHED", "> 0xDEADBEEF LOADED", "> TRACE: ANONYMOUS"}
function setTag(on)
	tagId += 1
	if tagGui then tagGui:Destroy() tagGui = nil end
	if not on then return end
	local my = tagId
	local g = Instance.new("BillboardGui", plr:WaitForChild("PlayerGui"))
	g.Size, g.StudsOffset, g.AlwaysOnTop = UDim2.new(0, 230, 0, 44), Vector3.new(0, 3.6, 0), true
	tagGui = g
	local tl = Instance.new("TextLabel", g)
	tl.Size, tl.BackgroundTransparency, tl.TextColor3 = UDim2.new(1, 0, 1, 0), 1, THEME
	tl.TextSize, tl.BackgroundTransparency = 14, 0
	UI.skin(tl)
	task.spawn(function()
		local i = 0
		while tagId == my do
			i = i % #tagMsgs + 1
			local msg = tagMsgs[i]
			for n = 1, #msg do
				if tagId ~= my then return end
				g.Adornee = plr.Character and plr.Character:FindFirstChild("Head")
				tl.Text = "[ omertlv ]\n" .. string.sub(msg, 1, n) .. "_"
				task.wait(0.05)
			end
			for b = 1, 6 do
				if tagId ~= my then return end
				g.Adornee = plr.Character and plr.Character:FindFirstChild("Head")
				tl.Text = "[ omertlv ]\n" .. msg .. ((b % 2 == 0) and "_" or " ")
				task.wait(0.25)
			end
		end
	end)
end

-- ===== אנימציית תעופה: כנפי אנרגיה, תנוחת סופרמן, ריחוף ושובלים =====
flyFx = nil
flyTilt = 0
flyPlain = false

function flyRing(pos)
	local ring = Instance.new("Part", workspace)
	ring.Shape, ring.Size, ring.Anchored, ring.CanCollide, ring.CanQuery = Enum.PartType.Cylinder, Vector3.new(0.3, 4, 4), true, false, false
	ring.Material, ring.Color, ring.Transparency = Enum.Material.Neon, THEME, 0.2
	ring.CFrame = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))
	TweenService:Create(ring, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = Vector3.new(0.3, 40, 40), Transparency = 1}):Play()
	Debris:AddItem(ring, 0.7)
end

function updateWings(t, moving)
	if not flyFx then return end
	local flap = math.sin(t * (moving and 9 or 3)) * (moving and 0.35 or 0.18)
	for _, d in ipairs(flyFx.wings) do
		local sweep = 0.12 * d.i + (moving and 0.25 or 0)
		local up = 0.35 + (d.i - 1) * 0.08 + flap
		d.w.C0 = CFrame.new(d.side * 0.45, 0.5, 0.55) * CFrame.Angles(0, -d.side * sweep, d.side * up) * CFrame.new(d.side * d.L / 2, 0, 0)
	end
end

function stopFlyFx()
	if flyFx then
		if flyFx.model then flyFx.model:Destroy() end
		for _, o in ipairs(flyFx.objs) do
			if o and o.Parent then o:Destroy() end
		end
		flyFx = nil
	end
	flyTilt = 0
end

function startFlyFx(c, r)
	stopFlyFx()
	flyFx = {wings = {}, objs = {}}
	flyRing(r.Position - Vector3.new(0, 2.8, 0))

	local torso = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
	if torso then
		local model = Instance.new("Model", c)
		model.Name = "DevWings"
		flyFx.model = model
		for _, side in ipairs({1, -1}) do
			for i = 1, 5 do
				local L = 4.4 - i * 0.6
				local f = Instance.new("Part", model)
				f.Size = Vector3.new(L, 0.12, 0.65)
				f.Material, f.Color, f.Transparency = Enum.Material.Neon, THEME, 0.25
				f.CanCollide, f.CanQuery, f.CanTouch, f.Massless = false, false, false, true
				local w = Instance.new("Weld", torso)
				w.Part0, w.Part1 = torso, f
				table.insert(flyFx.wings, {w = w, side = side, i = i, L = L})

				if i == 1 then
					local a0 = Instance.new("Attachment", f)
					a0.Position = Vector3.new(side * L / 2, 0, 0)
					local a1 = Instance.new("Attachment", f)
					a1.Position = Vector3.new(side * (L / 2 - 1.2), 0, 0)
					local tr = Instance.new("Trail", f)
					tr.Attachment0, tr.Attachment1, tr.Lifetime, tr.LightEmission = a0, a1, 0.6, 1
					tr.Color = ColorSequence.new(THEME)
					tr.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1)})
				end
			end
		end
		updateWings(0, false)
	end

	-- קווי רוח שנשארים מאחור כשטסים
	local pe = Instance.new("ParticleEmitter", r)
	pe.Name = "FlyWind"
	pe.Color, pe.LightEmission, pe.Rate = ColorSequence.new(THEME), 1, 0
	pe.Lifetime, pe.Speed, pe.SpreadAngle = NumberRange.new(0.3, 0.5), NumberRange.new(5, 12), Vector2.new(25, 25)
	pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0)})
	pe.EmissionDirection = Enum.NormalId.Bottom
	pe.Orientation = Enum.ParticleOrientation.VelocityParallel
	table.insert(flyFx.objs, pe)
	flyFx.wind = pe
end

-- ===== טרמינל פקודות אינטראקטיבי =====
cfg = {speed = 100, jump = 180, fly = 85}

-- Windows Command Prompt look
term = Instance.new("Frame", gui)
term.Size, term.Position, term.AnchorPoint = UDim2.new(0, 520, 0, 320), UDim2.new(1, -20, 1, -20), Vector2.new(1, 1)
term.BackgroundColor3, term.BorderSizePixel = Color3.fromRGB(12, 12, 12), 0
term.Visible, term.Active, term.Draggable, term.ClipsDescendants = false, true, true, true
termSt = UI.border(term)
UI.addScale(term)

termBar = Instance.new("TextLabel", term)
termBar.Size, termBar.Text, termBar.TextSize = UDim2.new(1, 0, 0, 28), "  C:\\  Command Prompt", 14
termBar.TextXAlignment = Enum.TextXAlignment.Left
UI.skin(termBar)

termClose = Instance.new("TextButton", term)
termClose.Size, termClose.Position, termClose.Text, termClose.TextSize = UDim2.new(0, 36, 0, 28), UDim2.new(1, -36, 0, 0), "X", 14
UI.skin(termClose)
termClose.MouseButton1Click:Connect(function()
	if toggles["TERMINAL"] then toggles["TERMINAL"].set(false) end
end)

logFrame = Instance.new("Frame", term)
logFrame.Size, logFrame.Position, logFrame.BackgroundTransparency, logFrame.ClipsDescendants = UDim2.new(1, -12, 1, -60), UDim2.new(0, 6, 0, 32), 1, true
termTxt = Instance.new("TextLabel", logFrame)
termTxt.Size, termTxt.BackgroundTransparency = UDim2.new(1, 0, 1, 0), 1
termTxt.TextColor3, termTxt.Font, termTxt.TextSize, termTxt.Text = Color3.fromRGB(204, 204, 204), Enum.Font.Code, 14, ""
termTxt.TextXAlignment, termTxt.TextYAlignment, termTxt.TextWrapped, termTxt.RichText = Enum.TextXAlignment.Left, Enum.TextYAlignment.Top, true, true
-- like CMD: text starts at the top, and follows the bottom once the window is full
termTxt:GetPropertyChangedSignal("TextBounds"):Connect(function()
	local full = termTxt.TextBounds.Y > logFrame.AbsoluteSize.Y
	termTxt.TextYAlignment = full and Enum.TextYAlignment.Bottom or Enum.TextYAlignment.Top
end)

prompt = Instance.new("TextLabel", term)
prompt.Size, prompt.Position, prompt.BackgroundTransparency = UDim2.new(0, 132, 0, 22), UDim2.new(0, 6, 1, -26), 1
prompt.Text, prompt.TextColor3, prompt.Font, prompt.TextSize = "C:\\Users\\omertlv>", termTxt.TextColor3, Enum.Font.Code, 14
prompt.TextXAlignment = Enum.TextXAlignment.Left

termInput = Instance.new("TextBox", term)
termInput.Size, termInput.Position, termInput.BackgroundTransparency = UDim2.new(1, -146, 0, 22), UDim2.new(0, 140, 1, -26), 1
termInput.Text, termInput.PlaceholderText, termInput.PlaceholderColor3 = "", "type help", Color3.fromRGB(100, 100, 100)
termInput.TextColor3, termInput.Font, termInput.TextSize = termTxt.TextColor3, Enum.Font.Code, 14
termInput.TextXAlignment, termInput.ClearTextOnFocus = Enum.TextXAlignment.Left, false

termLines = {}
function esc(s)
	return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end
function tprint(text, kind)
	local s = esc(text)
	local col = (kind == "err" and "#ff6b6b") or (kind == "echo" and "#ffffff") or nil
	if col then s = string.format('<font color="%s">%s</font>', col, s) end
	table.insert(termLines, s)
	while #termLines > 18 do table.remove(termLines, 1) end
	termTxt.Text = table.concat(termLines, "\n")
end

-- שינוי צבע הנושא של כל הממשק והאפקטים
THEME_COLORS = {
	blue = Color3.fromRGB(0, 170, 255), cyan = Color3.fromRGB(0, 230, 255),
	green = Color3.fromRGB(0, 255, 120), purple = Color3.fromRGB(150, 90, 255),
	red = Color3.fromRGB(255, 50, 70), pink = Color3.fromRGB(255, 90, 200),
	orange = Color3.fromRGB(255, 140, 30), gold = Color3.fromRGB(255, 210, 80),
	white = Color3.fromRGB(255, 255, 255),
}
function applyTheme(col)
	THEME = col
	for _, cc in ipairs(rainCols) do cc.lbl.TextColor3 = col end
	for _, cb in ipairs(cubes) do
		local hl = cb:FindFirstChildOfClass("Highlight")
		if hl then hl.OutlineColor = col end
		local pl = cb:FindFirstChildOfClass("PointLight")
		if pl then pl.Color = col end
		for _, d in ipairs(cb:GetDescendants()) do
			if d:IsA("TextLabel") then d.TextColor3 = col end
		end
	end
	if haloObj then haloObj.Color = col end
	if flyFx then
		for _, d in ipairs(flyFx.wings) do d.w.Part1.Color = col end
	end
end

alias = {
	fly = "FLY.EXE", fly1 = "FLY_1", noclip = "NOCLIP", superfly = "SUPER_FLY", god = "GOD_MODE", ijump = "AIR_JMP", clicktp = "WARP_TP",
	laser = "LASER_R", clone = "CLONE_C", dash = "DASH_Q", airwalk = "SKY_WALK", spider = "SPIDER",
	giant = "GIANT", zerog = "ZERO_G", rgb = "RGB_UI", fullbright = "BRIGHT", esp = "ESP",
	magnet = "MAGNET_M", noragdoll = "NO_FALL", trail = "RGB_TRAIL", flip = "FLIP_V",
	upsidedown = "INVERT_180", ice = "ICE_SLIDE", bhop = "BHOP_AUTO", rocket = "ROCKET_T",
	slam = "SLAM_B", freeze = "FREEZE_Z", orbit = "ORBIT_G", glitchwalk = "GLITCH",
	meteor = "METEOR_X", headless = "NO_HEAD", tornado = "TORNADO_FLING", items = "SCAN_ITEMS", chatwatch = "CHAT_WATCH",
	fire = "FIRE_AURA", steps = "GLOW_STEPS", rain = "MATRIX_RAIN", cubes = "DATA_CUBES",
	glitch = "GLITCH_SCREEN", tag = "HACKER_TAG", halo = "HALO", spectatewin = "SPECTATE",
	freecam = "FREECAM", cfwalk = "CF_SPEED", antiafk = "ANTI_AFK", xray = "XRAY", clickdel = "CLICK_DEL",
	antivoid = "ANTI_VOID", deathreturn = "DEATH_RET", zoom = "INF_ZOOM", fpsboost = "FPS_BOOST", alerts = "PLAYER_ALERT",
	editor = "LUA_EDITOR", blastkey = "BLAST_N", strikekey = "LIGHTNING_L", holekey = "BLACKHOLE_H", radarkey = "RADAR_K",
}

function findPlayer(name)
	name = name:lower()
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Name:lower():sub(1, #name) == name or p.DisplayName:lower():sub(1, #name) == name then return p end
	end
end

function findTool(name)
	name = name:lower()
	local best
	for _, place in ipairs({workspace, game:GetService("ReplicatedStorage"), game:GetService("StarterPack"), Lighting}) do
		for _, o in ipairs(place:GetDescendants()) do
			if o:IsA("Tool") then
				local n = o.Name:lower()
				if n == name then return o end
				if not best and n:find(name, 1, true) then best = o end
			end
		end
	end
	return best
end

-- ===== עורך קוד + צג חי (כמו תוכנה ליצירת משחקים) =====
-- בעורך יש שני צגים: screen (ממשק דו-ממדי) ו-world (עולם תלת-ממדי). כל מה שהקוד שלך יוצר שם מופיע מיד.
editor = Instance.new("Frame", gui)
editor.Size, editor.Position = UDim2.new(0, 780, 0, 420), UDim2.new(0.5, 0, 0.5, 0)
editor.AnchorPoint = Vector2.new(0.5, 0.5)
editor.BackgroundColor3, editor.BackgroundTransparency, editor.Visible = Color3.fromRGB(2, 6, 14), 0.05, false
editor.Active, editor.Draggable, editor.ClipsDescendants = true, true, true
edSt = Instance.new("UIStroke", editor) edSt.Color, edSt.Thickness = THEME, 1.5

edBar = Instance.new("TextLabel", editor)
edBar.Size, edBar.BackgroundColor3 = UDim2.new(1, 0, 0, 24), Color3.fromRGB(8, 18, 34)
edBar.Text, edBar.TextColor3, edBar.Font, edBar.TextSize = " game editor  |  Ctrl+Enter = run", THEME, Enum.Font.Code, 12
edBar.TextXAlignment = Enum.TextXAlignment.Left

-- צד שמאל: כתיבת הקוד
edScroll = Instance.new("ScrollingFrame", editor)
edScroll.Size, edScroll.Position = UDim2.new(0.5, -9, 1, -70), UDim2.new(0, 6, 0, 30)
edScroll.BackgroundColor3, edScroll.BorderSizePixel, edScroll.ScrollBarThickness = Color3.fromRGB(8, 18, 34), 0, 4
edScroll.CanvasSize, edScroll.AutomaticCanvasSize = UDim2.new(0, 0, 0, 0), Enum.AutomaticSize.XY

edBox = Instance.new("TextBox", edScroll)
edBox.Size, edBox.AutomaticSize, edBox.BackgroundTransparency = UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.XY, 1
edBox.MultiLine, edBox.ClearTextOnFocus, edBox.TextEditable = true, false, true
edBox.PlaceholderText, edBox.PlaceholderColor3 = "-- write Lua code here", Color3.fromRGB(90, 120, 160)
edBox.TextColor3, edBox.Font, edBox.TextSize = Color3.fromRGB(220, 235, 250), Enum.Font.Code, 14
edBox.TextXAlignment, edBox.TextYAlignment = Enum.TextXAlignment.Left, Enum.TextYAlignment.Top
edBox.Text = table.concat({
	"-- screen = 2D canvas | world = 3D scene | camera = 3D camera",
	"-- onFrame(function(dt) ... end) = game loop",
	"local cube = Instance.new('Part')",
	"cube.Size = Vector3.new(4, 4, 4)",
	"cube.Color = Color3.fromRGB(0, 170, 255)",
	"cube.Anchored = true",
	"cube.Parent = world",
	"camera.CFrame = CFrame.new(0, 3, 12) * CFrame.Angles(math.rad(-10), 0, 0)",
	"",
	"local label = Instance.new('TextLabel', screen)",
	"label.Size = UDim2.new(1, 0, 0, 24)",
	"label.BackgroundTransparency = 1",
	"label.TextColor3 = Color3.new(1, 1, 1)",
	"label.Font = Enum.Font.Code",
	"",
	"local t = 0",
	"onFrame(function(dt)",
	"\tt += dt",
	"\tcube.CFrame = CFrame.Angles(t, t * 1.3, 0)",
	"\tlabel.Text = 'time: ' .. string.format('%.1f', t)",
	"end)",
}, "\n")
edPad = Instance.new("UIPadding", edBox)
edPad.PaddingLeft, edPad.PaddingTop = UDim.new(0, 6), UDim.new(0, 4)

-- צד ימין: הצג החי
stageBox = Instance.new("Frame", editor)
stageBox.Size, stageBox.Position = UDim2.new(0.5, -9, 1, -70), UDim2.new(0.5, 3, 0, 30)
stageBox.BackgroundColor3, stageBox.BorderSizePixel, stageBox.ClipsDescendants = Color3.fromRGB(10, 14, 24), 0, true
stageSt = Instance.new("UIStroke", stageBox) stageSt.Color, stageSt.Thickness, stageSt.Transparency = THEME, 1, 0.6

vp = Instance.new("ViewportFrame", stageBox)
vp.Size, vp.BackgroundColor3, vp.BackgroundTransparency, vp.ZIndex = UDim2.new(1, 0, 1, 0), Color3.fromRGB(16, 22, 36), 0, 1
vp.Ambient, vp.LightColor = Color3.fromRGB(150, 150, 150), Color3.fromRGB(255, 255, 255)
world = Instance.new("WorldModel", vp)
vcam = Instance.new("Camera", vp)
vcam.CFrame = CFrame.new(0, 3, 12) * CFrame.Angles(math.rad(-10), 0, 0)
vp.CurrentCamera = vcam

screen = Instance.new("Frame", stageBox)
screen.Size, screen.BackgroundTransparency, screen.ZIndex, screen.ClipsDescendants = UDim2.new(1, 0, 1, 0), 1, 2, true

-- ניהול ריצה: כל לולאה / חוט / אובייקט שהקוד יוצר נאסף וניתן לעצירה
runConns, runThreads, runCleanups = {}, {}, {}
function stopRun()
	for _, fn in ipairs(runCleanups) do pcall(fn) end
	runCleanups = {}
	for _, cn in ipairs(runConns) do pcall(function() cn:Disconnect() end) end
	for _, th in ipairs(runThreads) do pcall(task.cancel, th) end
	runConns, runThreads = {}, {}
	screen:ClearAllChildren()
	world:ClearAllChildren()
end

function trackThread(th) table.insert(runThreads, th) return th end
gameTask = setmetatable({
	spawn = function(f, ...) return trackThread(task.spawn(f, ...)) end,
	defer = function(f, ...) return trackThread(task.defer(f, ...)) end,
	delay = function(t, f, ...) return trackThread(task.delay(t, f, ...)) end,
}, {__index = task})

gameApi = {
	onFrame = function(f)
		local cn = RunService.RenderStepped:Connect(function(dt)
			local ok, e = pcall(f, dt)
			if not ok then tprint("error: " .. tostring(e), "err") end
		end)
		table.insert(runConns, cn)
		return cn
	end,
	onStop = function(fn) table.insert(runCleanups, fn) end,
}

function fmt(...)
	local t = table.pack(...)
	for i = 1, t.n do t[i] = tostring(t[i]) end
	return table.concat(t, " ")
end

function runLua(code)
	if not code or not code:match("%S") then tprint("no code", "err") return end
	if not loadstring then
		tprint("loadstring is disabled in LocalScripts (run/editor need an executor). built-in games like 'parkour' still work", "err")
		return
	end
	stopRun()
	local env = setmetatable({
		print = function(...) tprint(fmt(...)) end,
		warn = function(...) tprint(fmt(...), "err") end,
		screen = screen, world = world, camera = vcam,
		task = gameTask,
		onFrame = gameApi.onFrame,
		stop = stopRun,
		onStop = gameApi.onStop,
	}, {__index = getfenv and getfenv(0) or _G})

	-- קודם מנסים כביטוי (run 1+1 מדפיס 2), ואם לא מצליח - כקוד רגיל
	local fn = loadstring("return " .. code)
	local isExpr = fn ~= nil
	if not fn then
		local err
		fn, err = loadstring(code)
		if not fn then tprint("syntax error: " .. tostring(err), "err") return end
	end
	if setfenv then setfenv(fn, env) end

	trackThread(task.spawn(function()
		local res = table.pack(pcall(fn))
		if not res[1] then
			tprint("error: " .. tostring(res[2]), "err")
		elseif isExpr and res.n > 1 then
			for i = 2, res.n do res[i] = tostring(res[i]) end
			tprint("= " .. table.concat(res, ", ", 2, res.n))
		else
			tprint("ok")
		end
	end))
end

function edButton(text, xScale, color)
	local b = Instance.new("TextButton", editor)
	b.Size, b.Position = UDim2.new(0.235, 0, 0, 28), UDim2.new(xScale, 0, 1, -35)
	b.BackgroundColor3, b.Text, b.TextColor3 = color, text, Color3.fromRGB(255, 255, 255)
	b.Font, b.TextSize = Enum.Font.GothamBold, 13
	return b
end
edRun = edButton("▶ Run", 0.01, Color3.fromRGB(0, 140, 90))
edStop = edButton("■ Stop", 0.2575, Color3.fromRGB(190, 120, 20))
edClear = edButton("Clear code", 0.505, Color3.fromRGB(60, 70, 90))
edClose = edButton("Close", 0.7525, Color3.fromRGB(165, 35, 50))

UI.skin(edScroll)
UI.one(editor) UI.one(edBar)
for _, b in ipairs({edRun, edStop, edClear, edClose}) do UI.skin(b) end
UI.border(stageBox)
UI.addScale(editor)

function runEditor()
	tprint("-- running editor code --", "echo")
	runLua(edBox.Text)
end
edRun.MouseButton1Click:Connect(runEditor)
edStop.MouseButton1Click:Connect(function() stopRun() tprint("stopped") end)
edClear.MouseButton1Click:Connect(function() edBox.Text = "" end)
edBox.InputBegan:Connect(function(inp)
	if inp.KeyCode == Enum.KeyCode.Return and (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)) then
		runEditor()
	end
end)

function setEditor(on)
	editor.Visible = on
	if not on then stopRun() end
	if on and not term.Visible and toggles["TERMINAL"] then toggles["TERMINAL"].set(true) end
end
edClose.MouseButton1Click:Connect(function()
	if toggles["LUA_EDITOR"] then toggles["LUA_EDITOR"].set(false) else setEditor(false) end
end)

-- ===== פארקור קובייה בתוך הטרמינל (משחק טקסט) =====
TG = {active = false}
do
	local CAS = game:GetService("ContextActionService")
	local COLS, ROWS, CX = 22, 8, 4
	local GRAV, JUMP = 42, 15.5
	local best, score = 0, 0
	local plats, lastEnd, lastH = {}, 0, 2
	local camX, speed, cy, vy = 0, 10, 2, 0
	local jumps, coyote, buf = 0, 0, 0
	local dead, deadAt, conn, accum = false, 0, nil, 0

	local clickBtn = Instance.new("TextButton", logFrame)
	clickBtn.Size, clickBtn.BackgroundTransparency, clickBtn.Text = UDim2.new(1, 0, 1, 0), 1, ""
	clickBtn.ZIndex, clickBtn.Visible = 5, false

	local function hex(c)
		return string.format("#%02x%02x%02x", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
	end

	local function addPlat(x, w, h)
		local p = {x = x, w = w, h = h}
		if x > 24 and w >= 6 and math.random() < 0.55 then p.sx = x + math.random(2, w - 3) end
		table.insert(plats, p)
		lastEnd, lastH = x + w, h
	end

	local function genNext()
		local gapMax = math.min(speed * 0.4, 7)
		local gap = math.random(2, math.max(2, math.floor(gapMax)))
		local up = gap > gapMax * 0.75 and 0 or 1
		local h = math.clamp(lastH + math.random(-3, up), 1, 5)
		addPlat(lastEnd + gap, math.random(3, 9), h)
	end

	local function reset()
		plats, lastEnd, lastH = {}, 0, 2
		camX, speed, cy, vy = 0, 10, 2, 0
		jumps, coyote, buf, score, dead = 0, 0, 0, 0, false
		addPlat(-6, 40, 2)
		while lastEnd - camX < COLS + 10 do genNext() end
	end

	local function die()
		if dead then return end
		dead, deadAt = true, 0
		best = math.max(best, score)
	end

	local function jump(v)
		vy = v
		jumps += 1
		coyote, buf = 0, 0
	end

	local function tryJump()
		if dead then
			if deadAt > 0.3 then reset() end
			return
		end
		buf = 0.12
	end

	local function step(dt)
		if dead then deadAt += dt return end
		speed = math.min(10 + camX * 0.012, 17)
		camX += speed * dt

		if buf > 0 then
			buf -= dt
			if coyote > 0 and jumps == 0 then
				jump(JUMP)
			elseif coyote <= 0 and jumps < 2 then
				jump(JUMP * 0.9)
			end
		end

		local prev = cy
		vy -= GRAV * dt
		cy += vy * dt
		local l, r = camX + CX + 0.15, camX + CX + 0.85
		local grounded = false
		for _, p in ipairs(plats) do
			if r > p.x and l < p.x + p.w then
				if prev >= p.h - 0.4 and vy <= 0 then
					if cy <= p.h then cy, vy, grounded = p.h, 0, true end
				elseif cy < p.h - 0.4 then
					die()
				end
				if p.sx and r > p.sx + 0.2 and l < p.sx + 0.8 and cy < p.h + 0.6 then die() end
			end
		end
		if cy < -3 then die() end
		if dead then return end

		if grounded then jumps, coyote = 0, 0.09 else coyote -= dt end
		for i = #plats, 1, -1 do
			if plats[i].x + plats[i].w < camX - 2 then table.remove(plats, i) end
		end
		while lastEnd - camX < COLS + 10 do genNext() end
		score = math.floor(camX)
	end

	local function render()
		local tc = "#cccccc"
		local dc = "#767676"
		local base = math.floor(camX)
		local off = math.floor((camX - base) * 2) -- חצי תא, לגלילה חלקה

		local hts, spk = {}, {}
		for c = 0, COLS do
			local wx = base + c
			for _, p in ipairs(plats) do
				if wx >= p.x and wx < p.x + p.w then
					hts[c] = p.h
					if p.sx == wx then spk[c] = true end
					break
				end
			end
		end

		local cubeRow = math.floor(cy + 0.5)
		local head = dead and ("GAME OVER  " .. score .. "m  best " .. best .. "  - jump to retry")
			or ("CUBE PARKOUR  " .. score .. "m  best " .. best)
		local lines = {'<font color="' .. tc .. '">' .. head .. '</font>'}

		for rw = ROWS - 1, 0, -1 do
			local chars, cols, n = {}, {}, 0
			for c = 0, COLS do
				local h = hts[c]
				local a, b, col = " ", " ", nil
				if h then
					if rw < h then
						if rw == h - 1 then a, b, col = "=", "=", tc else a, b, col = ":", ":", dc end
					elseif rw == h and spk[c] then
						a, b, col = "/", "\\", "#ff4060"
					end
				end
				if c == CX and rw == cubeRow then
					if dead then a, b, col = "x", "x", "#ff4060" else a, b, col = "[", "]", "#ffffff" end
				end
				chars[n + 1], chars[n + 2] = a, b
				cols[n + 1], cols[n + 2] = col, col
				n += 2
			end

			local out, run, runCol = {}, {}, nil
			local function flush()
				if #run > 0 then
					local txt = table.concat(run)
					out[#out + 1] = runCol and ('<font color="' .. runCol .. '">' .. txt .. '</font>') or txt
					run = {}
				end
			end
			for i = off + 1, off + COLS * 2 do
				if cols[i] ~= runCol then flush() runCol = cols[i] end
				run[#run + 1] = chars[i]
			end
			flush()
			lines[#lines + 1] = table.concat(out)
		end

		lines[#lines + 1] = '<font color="' .. dc .. '">SPACE / UP / click = jump (x2)   Q = quit</font>'
		termTxt.Text = table.concat(lines, "\n")
	end

	local function onAction(name, state)
		if state == Enum.UserInputState.Begin then
			if name == "TermParkourQuit" then TG.stop() else tryJump() end
		end
		return Enum.ContextActionResult.Sink
	end

	clickBtn.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			tryJump()
		end
	end)

	TG.start = function()
		if TG.active then return end
		TG.active = true
		termInput.Text = ""
		termInput:ReleaseFocus()
		termInput.TextEditable = false
		termInput.PlaceholderText = "SPACE / UP / click = jump  |  Q = quit"
		clickBtn.Visible = true
		reset()
		CAS:BindActionAtPriority("TermParkourJump", onAction, false, 3000, Enum.KeyCode.Space, Enum.KeyCode.Up)
		CAS:BindActionAtPriority("TermParkourQuit", onAction, false, 3000, Enum.KeyCode.Q)
		accum = 0
		conn = RunService.RenderStepped:Connect(function(dt)
			local ok, err = pcall(function()
				step(math.min(dt, 1 / 20))
				accum += dt
				if accum >= 1 / 30 then
					accum = 0
					render()
				end
			end)
			if not ok then
				TG.stop()
				tprint("parkour error: " .. tostring(err), "err")
			end
		end)
	end

	TG.stop = function()
		if not TG.active then return end
		TG.active = false
		if conn then conn:Disconnect() conn = nil end
		CAS:UnbindAction("TermParkourJump")
		CAS:UnbindAction("TermParkourQuit")
		clickBtn.Visible = false
		termInput.TextEditable = true
		termInput.PlaceholderText = "type help"
		termTxt.Text = table.concat(termLines, "\n")
		tprint("parkour: " .. score .. "m   best " .. best)
		if term.Visible then task.defer(function() termInput:CaptureFocus() end) end
	end
end


-- ===== Chat Watch: התראה בטרמינל רק כשמישהו כותב אחת מהמילים האלה =====
-- התאמה מדויקת של מילה שלמה בלבד (לא חלק ממילה, לא "דומה", בלי אותיות כפולות).
CHAT_TRIGGERS = {"עזרה", "הצילו", "אצילו", "אקר", "omertlv1"}
chatWatchOn = false
chatConns = {}
lastChatKey, lastChatTime = "", 0

TRIGGER_SET = {}
for _, trig in ipairs(CHAT_TRIGGERS) do TRIGGER_SET[trig:lower()] = trig end

-- התאמה מדויקת בלבד: המילה צריכה להיות זהה לגמרי לאחת מהמילים (אחרי הורדת פיסוק ואותיות גדולות)
function matchesTrigger(word)
	word = word:lower():gsub("^%p+", ""):gsub("%p+$", "")
	if word == "" then return nil end
	return TRIGGER_SET[word]
end

function checkChatMessage(speakerName, text)
	if not text or text == "" then return end
	-- מונע כפילות כשאותה הודעה מגיעה גם מ-Chatted וגם מ-TextChatService
	local key = speakerName .. "|" .. text
	if key == lastChatKey and tick() - lastChatTime < 1 then return end
	lastChatKey, lastChatTime = key, tick()
	for word in text:gmatch("%S+") do
		local hit = matchesTrigger(word)
		if hit then
			tprint(string.format("⚠ chat: %s said %q  (matched word: %s)", speakerName, text, hit), "err")
			if not term.Visible and toggles["TERMINAL"] then toggles["TERMINAL"].set(true) end
			break
		end
	end
end

function hookPlayerChat(p)
	table.insert(chatConns, p.Chatted:Connect(function(msg) if chatWatchOn then checkChatMessage(p.Name, msg) end end))
end

function setChatWatch(on)
	chatWatchOn = on
	if on then tprint("chat watch ON - exact words: " .. table.concat(CHAT_TRIGGERS, ", ")) else tprint("chat watch OFF") end
	if on and #chatConns == 0 then
		for _, p in ipairs(Players:GetPlayers()) do hookPlayerChat(p) end
		table.insert(chatConns, Players.PlayerAdded:Connect(hookPlayerChat))
		local TCS = game:GetService("TextChatService")
		local gen = TCS:FindFirstChild("TextChannels") and TCS.TextChannels:FindFirstChild("RBXGeneral")
		if gen then
			table.insert(chatConns, gen.MessageReceived:Connect(function(m)
				local src = m.TextSource
				local p = src and Players:GetPlayerByUserId(src.UserId)
				if chatWatchOn then checkChatMessage(p and p.Name or "?", m.Text) end
			end))
		end
	end
end


function runCommand(line)
	local args = {}
	for w in line:gmatch("%S+") do table.insert(args, w) end
	local cmd = table.remove(args, 1):lower()
	local a1 = args[1]
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")

	if cmd == "help" then
		tprint("-- commands --")
		tprint("help, list, search <text>, clear, reset")
		tprint("players, pos")
		tprint("tp <player>, tpto x y z")
		tprint("uiscale <50-200>   (window size in %)")
		tprint("spectate <player>, unspectate")
		tprint("speed [n], jump [n], gravity [n|reset]")
		tprint("scale [n], fov [n], time [0-24]")
		tprint("heal, kill, give <tool>")
		tprint("blast, strike, hole, scan  (instant fx)")
		tprint("run <lua code>   (e.g. run print(1+1))")
		tprint("parkour   (cube parkour game inside this terminal)")
		tprint("anim [on|off]   (button animation on/off)")
		tprint("wp save|go|del <name>, wp list   (waypoints)")
		tprint("cfspeed <n>   (cframe speed, default 60)")
		tprint("flyspeed <1-1000>   (fly speed, default 85)")
		tprint("speed <1-1000>   (walk speed, default 100)")
		tprint("godscan   (scan the game damage systems)")
		tprint("rejoin   (rejoin the server)")
		tprint("near   (closest players by distance)")
		tprint("backdoorscan   (scan what the client can see for suspicious scripts)")
		tprint("webhooktest   (send a test message to your discord webhook)")
		tprint("editor [on|off]  (game editor + live screen)")
		tprint("stop   (stop running code, clear screen)")
		tprint("color <blue|cyan|green|purple|red|pink|")
		tprint("       orange|gold|white|#hex>")
		tprint("<toggle> [on|off]   (see: list)")

	elseif cmd == "uiscale" then
		UI.setScale((tonumber(a1) or 100) / 100)
		tprint("ui size = " .. math.floor(UI.scale * 100 + 0.5) .. "%")

	elseif cmd == "run" or cmd == "lua" then
		runLua(line:match("^%S+%s+(.*)$"))

	elseif cmd == "parkour" or cmd == "cube" then
		TG.start()

	elseif cmd == "wp" then
		local sub, name = (a1 or ""):lower(), args[2]
		if sub == "save" and name and r then
			FX.wp[name:lower()] = r.CFrame
			tprint("waypoint saved: " .. name)
		elseif (sub == "go" or sub == "tp") and name then
			local cf = FX.wp[name:lower()]
			if cf and r then
				r.CFrame = cf + Vector3.new(0, 3, 0)
				tprint("teleported to " .. name)
			else
				tprint("no such waypoint", "err")
			end
		elseif sub == "del" and name then
			FX.wp[name:lower()] = nil
			tprint("deleted " .. name)
		elseif sub == "list" then
			local any = false
			for k, cf in pairs(FX.wp) do
				any = true
				local p = cf.Position
				tprint(string.format("%s  (%d, %d, %d)", k, math.floor(p.X), math.floor(p.Y), math.floor(p.Z)))
			end
			if not any then tprint("no waypoints") end
		else
			tprint("wp save|go|del <name>   wp list")
		end

	elseif cmd == "webhooktest" then
		if LOG.webhook == "" then
			tprint("LOG.webhook is empty - paste your discord webhook url at the top of the script first", "err")
		else
			local ok, err = sendToDiscord({title = "Test message from omertlv", description = "if you see this in discord, the webhook works.", color = 0x00AAFF})
			tprint(ok and "test message sent - check discord" or ("failed: " .. tostring(err)), ok and nil or "err")
		end

	elseif cmd == "backdoorscan" then
		runBackdoorScan()

	elseif cmd == "near" then
		local nearList = {}
		for _, p in ipairs(Players:GetPlayers()) do
			local pr = (p ~= plr) and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			if pr and r then table.insert(nearList, {n = p.Name, d = (pr.Position - r.Position).Magnitude}) end
		end
		table.sort(nearList, function(x, y) return x.d < y.d end)
		for i = 1, math.min(#nearList, 8) do
			tprint(string.format("%s  %d studs", nearList[i].n, math.floor(nearList[i].d)))
		end
		if #nearList == 0 then tprint("no players found") end

	elseif cmd == "godscan" then
		runGodScan()

	elseif cmd == "speed" then
		setWalkSpeed(tonumber(a1) or 100)
		tprint("speed = " .. cfg.speed)

	elseif cmd == "flyspeed" then
		setFlySpeed(tonumber(a1) or 85)
		tprint("flyspeed = " .. cfg.fly)

	elseif cmd == "cfspeed" then
		FX.cfspeed = math.clamp(tonumber(a1) or 60, 1, 500)
		tprint("cfspeed = " .. FX.cfspeed)

	elseif cmd == "rejoin" then
		tprint("rejoining...")
		game:GetService("TeleportService"):Teleport(game.PlaceId, plr)

	elseif cmd == "anim" then
		local v = (a1 or ""):lower()
		if v == "on" then setAnimEnabled(true) elseif v == "off" then setAnimEnabled(false) else setAnimEnabled(not ANIM.enabled) end
		tprint("hologram animation: " .. (ANIM.enabled and "ON" or "OFF"))

	elseif cmd == "stop" then
		stopRun()
		tprint("stopped")

	elseif cmd == "list" then
		local names = {}
		for k in pairs(alias) do table.insert(names, k) end
		table.sort(names)
		local ln = ""
		for _, n in ipairs(names) do
			if #ln + #n + 2 > 44 then tprint(ln) ln = "" end
			ln = ln .. n .. ", "
		end
		if ln ~= "" then tprint(ln) end

	elseif cmd == "search" or cmd == "find" then
		local q = table.concat(args, " "):lower()
		local rev = {SPEED = "speed", JUMP = "jump"}
		for k, v in pairs(alias) do rev[v] = k end
		local found = 0
		for _, info in ipairs(btnInfo) do
			if q == "" or (info.lbl .. " " .. info.code):lower():find(q, 1, true) then
				found += 1
				local t = toggles[info.code]
				local name = info.lbl:match("^[^%(]+") or info.lbl
				name = name:gsub("%s+$", "")
				tprint(string.format("%s -> %s [%s]", rev[info.code] or "-", name, (t and t.get()) and "ON" or "OFF"))
			end
		end
		if found == 0 then tprint("no match for: " .. q, "err") end

	elseif cmd == "clear" then
		termLines = {}
		termTxt.Text = ""

	elseif cmd == "reset" then
		for _, rFn in ipairs(btnResets) do rFn() end
		stopSpectate()
		destroyHole()
		workspace.Gravity = 196.2
		tprint("all features reset")

	elseif cmd == "players" then
		for _, p in ipairs(Players:GetPlayers()) do
			local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
			local d = (r and hrp and p ~= plr) and (" - " .. math.floor((hrp.Position - r.Position).Magnitude) .. " studs") or ""
			tprint(p.Name .. (p == plr and " (you)" or "") .. d)
		end

	elseif cmd == "pos" then
		if not r then tprint("no character", "err") return end
		local p = r.Position
		tprint(string.format("x=%.1f y=%.1f z=%.1f", p.X, p.Y, p.Z))

	elseif cmd == "speed" or cmd == "jump" then
		local t = toggles[cmd == "speed" and "SPEED" or "JUMP"]
		local n = tonumber(a1)
		if n then
			cfg[cmd] = math.clamp(n, 0, 1000)
			t.set(true)
			tprint(cmd .. " = " .. cfg[cmd])
		else
			local want
			if a1 == "on" then want = true elseif a1 == "off" then want = false else want = not t.get() end
			t.set(want)
			tprint(cmd .. ": " .. (want and "ON (" .. cfg[cmd] .. ")" or "OFF"))
		end

	elseif cmd == "gravity" then
		if a1 == "reset" or not a1 then
			workspace.Gravity = 196.2
		else
			workspace.Gravity = math.clamp(tonumber(a1) or 196.2, 0, 1000)
		end
		tprint("gravity = " .. workspace.Gravity)

	elseif cmd == "scale" then
		local n = tonumber(a1)
		if not n then tprint("usage: scale <number>", "err") return end
		if c then c:ScaleTo(math.clamp(n, 0.3, 20)) end
		tprint("scale = " .. n)

	elseif cmd == "fov" then
		cam.FieldOfView = math.clamp(tonumber(a1) or 70, 20, 120)
		tprint("fov = " .. cam.FieldOfView)

	elseif cmd == "time" then
		local n = tonumber(a1)
		if not n then tprint("usage: time <0-24>", "err") return end
		Lighting.ClockTime = n % 24
		tprint("clock = " .. (n % 24))

	elseif cmd == "heal" then
		if h then h.Health = h.MaxHealth tprint("healed") end

	elseif cmd == "kill" then
		if h then h.Health = 0 tprint("done") end

	elseif cmd == "tp" or cmd == "goto" then
		local p = a1 and findPlayer(a1)
		local hrp = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if not r then tprint("no character", "err")
		elseif not hrp then tprint("player not found: " .. tostring(a1), "err")
		else
			r.CFrame = hrp.CFrame * CFrame.new(0, 0, 3)
			tprint("teleported to " .. p.Name)
		end

	elseif cmd == "tpto" then
		local x, y, z = tonumber(args[1]), tonumber(args[2]), tonumber(args[3])
		if not (x and y and z) then tprint("usage: tpto x y z", "err") return end
		if r then r.CFrame = CFrame.new(x, y, z) tprint("teleported") end

	elseif cmd == "spectate" then
		local p = a1 and findPlayer(a1)
		if not p or p == plr then tprint("player not found: " .. tostring(a1), "err") return end
		spectatePlayer(p)
		tprint("spectating " .. p.Name)

	elseif cmd == "unspectate" then
		stopSpectate()
		tprint("camera restored")

	elseif cmd == "give" then
		local q = table.concat(args, " ")
		if q == "" then tprint("usage: give <tool name>", "err") return end
		local tool = findTool(q)
		if not tool then tprint("tool not found: " .. q, "err") return end
		local ct = tool:Clone()
		ct.Parent = plr:WaitForChild("Backpack")
		if h then h:EquipTool(ct) end
		tprint("gave " .. tool.Name)

	elseif cmd == "blast" then
		if r then blueBlast(r.Position, c) tprint("boom") end

	elseif cmd == "strike" then
		lightningStrike(mouse.Hit.Position, c)
		tprint("strike!")

	elseif cmd == "hole" then
		if holeObj then
			destroyHole()
			tprint("black hole removed")
		else
			spawnHole(mouse.Hit.Position + Vector3.new(0, 8, 0))
			tprint("black hole spawned at cursor")
		end

	elseif cmd == "scan" then
		if r then radarScan(r) tprint("scanning...") end

	elseif cmd == "color" then
		if not a1 then tprint("usage: color <name|#hex>", "err") return end
		local col = THEME_COLORS[a1:lower()]
		if not col then
			local hex = a1:match("^#?(%x%x%x%x%x%x)$")
			if hex then col = Color3.fromHex(hex) end
		end
		if not col then tprint("unknown color: " .. a1, "err") return end
		applyTheme(col)
		tprint("effects color changed")

	elseif alias[cmd] then
		local t = toggles[alias[cmd]]
		if not t then tprint("toggle unavailable: " .. cmd, "err") return end
		local want
		if a1 == "on" then want = true elseif a1 == "off" then want = false else want = not t.get() end
		t.set(want)
		tprint(cmd .. ": " .. (want and "ON" or "OFF"))

	else
		tprint("unknown command: " .. cmd .. " (try help)", "err")
	end
end

function execute(line)
	tprint("C:\\Users\\omertlv>" .. line, "echo")
	local ok, err = pcall(runCommand, line)
	if not ok then tprint("error: " .. tostring(err), "err") end
end

history, histIdx = {}, 0
termInput.FocusLost:Connect(function(enter)
	if not enter then return end
	local line = termInput.Text
	termInput.Text = ""
	if line:match("%S") then
		table.insert(history, line)
		histIdx = 0
		execute(line)
	end
	task.defer(function() if term.Visible and not TG.active then termInput:CaptureFocus() end end)
end)

UIS.InputBegan:Connect(function(inp)
	if not termInput:IsFocused() or #history == 0 then return end
	if inp.KeyCode == Enum.KeyCode.Up then
		histIdx = math.max(1, (histIdx == 0 and #history + 1 or histIdx) - 1)
		termInput.Text = history[histIdx]
		termInput.CursorPosition = #termInput.Text + 1
	elseif inp.KeyCode == Enum.KeyCode.Down and histIdx > 0 then
		histIdx += 1
		if histIdx > #history then histIdx = 0 termInput.Text = "" else termInput.Text = history[histIdx] end
		termInput.CursorPosition = #termInput.Text + 1
	end
end)

termBooted = false
function setTerminal(on)
	term.Visible = on
	if on then
		if not termBooted then
			termBooted = true
			tprint("omertlv Command Prompt [Version 2.9]")
			tprint("Type 'help' for a list of commands.")
			tprint("")
		end
		task.defer(function() termInput:CaptureFocus() end)
	else
		TG.stop()
		termInput:ReleaseFocus()
	end
end


-- ===== סריקת באקדור (רק מה שהלקוח יכול לראות - בלי צד שרת) =====
function runBackdoorScan()
	if not term.Visible and toggles["TERMINAL"] then toggles["TERMINAL"].set(true) end
	tprint("== backdoor scan ==", "echo")
	tprint("note: client-side only. ServerScriptService / ServerStorage are never sent to the client, so this can't see them.")

	local KEYWORDS = {
		"backdoor", "loadstring", "httpget", "httppost", "getasync", "postasync",
		"giveadmin", "give_admin", "fullcontrol", "exploit", "nuke", "destroyall",
		"discord.com/api/webhooks", "ngrok", "pastebin", "require(%d",
	}
	local NAME_FLAGS = {
		"backdoor", "admin", "loader", "payload", "inject", "exec", "cmd", "kick", "ban", "nuke", "destroy", "giveadmin",
	}

	local function textHits(text)
		if not text or text == "" then return {} end
		local low = text:lower()
		local hits = {}
		for _, k in ipairs(KEYWORDS) do
			if low:find(k:lower()) then table.insert(hits, k) end
		end
		return hits
	end

	local found, scripts, remotes, strings = 0, 0, 0, 0
	local suspicious = {}
	local roots = {workspace, Players, Lighting, game:GetService("ReplicatedStorage"), game:GetService("ReplicatedFirst"),
		game:GetService("StarterGui"), game:GetService("StarterPack"), game:GetService("StarterPlayer"),
		game:GetService("SoundService"), game:GetService("Teams")}

	for _, root in ipairs(roots) do
		local ok, desc = pcall(function() return root:GetDescendants() end)
		if ok then
			for _, inst in ipairs(desc) do
				-- סקריפטים: שם חשוד, או אם ניתן לקרוא Source (רק בחלק מהסביבות)
				if inst:IsA("LocalScript") or inst:IsA("ModuleScript") or inst:IsA("Script") then
					scripts += 1
					local lname = inst.Name:lower()
					for _, k in ipairs(NAME_FLAGS) do
						if lname:find(k) then
							found += 1
							tprint(string.format("[name] %s  (%s)  -> %s", inst:GetFullName(), inst.ClassName, k), "err")
							table.insert(suspicious, {name = inst.Name, kind = inst.ClassName, reason = "suspicious name: " .. k})
							break
						end
					end
					local srcOk, src = pcall(function() return inst.Source end)
					if srcOk and typeof(src) == "string" then
						local hits = textHits(src)
						if #hits > 0 then
							found += 1
							tprint(string.format("[source] %s -> %s", inst:GetFullName(), table.concat(hits, ", ")), "err")
							table.insert(suspicious, {name = inst.Name, kind = inst.ClassName, reason = "suspicious code: " .. table.concat(hits, ", ")})
						end
					end
				end

				-- ערכי מחרוזת / תגיות: לפעמים קוד זדוני מוסתר שם ונטען עם loadstring
				if inst:IsA("StringValue") then
					strings += 1
					local hits = textHits(inst.Value)
					if #hits > 0 then
						found += 1
						tprint(string.format("[value] %s -> %s", inst:GetFullName(), table.concat(hits, ", ")), "err")
						table.insert(suspicious, {name = inst.Name, kind = "StringValue", reason = "suspicious value: " .. table.concat(hits, ", ")})
					end
				end

				-- RemoteEvent / RemoteFunction עם שם חשוד (לדוגמה מתן הרשאות מרחוק)
				if inst:IsA("RemoteEvent") or inst:IsA("RemoteFunction") then
					remotes += 1
					local lname = inst.Name:lower()
					for _, k in ipairs(NAME_FLAGS) do
						if lname:find(k) then
							found += 1
							tprint(string.format("[remote] %s  (%s)  -> %s", inst:GetFullName(), inst.ClassName, k), "err")
							table.insert(suspicious, {name = inst.Name, kind = inst.ClassName, reason = "suspicious name: " .. k})
							break
						end
					end
				end
			end
		end
	end

	tprint(string.format("scanned: %d scripts, %d remotes, %d string values", scripts, remotes, strings))
	if found == 0 then
		tprint("no suspicious names/text found in what the client can see.")
	else
		tprint(found .. " suspicious item(s) found above - review them manually, this is not proof of a backdoor.", "err")
	end
	tprint("for a real check, scan the actual place file in Roblox Studio (sees ServerScriptService too).")

	-- שליחת תוצאות הסריקה לדיסקורד, עם שם כל פריט חשוד (למשל "חכה" -> "חכה - חפץ חשוד")
	if LOG.webhook ~= "" then
		local lines = {}
		for _, hit in ipairs(suspicious) do
			table.insert(lines, string.format("%s - suspicious %s (%s)", hit.name, hit.kind, hit.reason))
			if #lines >= 20 then table.insert(lines, "...") break end
		end
		local summary = (#lines > 0) and table.concat(lines, "\n") or "nothing suspicious found"
		local sentOk, sendErr = sendToDiscord({
			title = "Backdoor scan result",
			description = string.format("scanned %d scripts, %d remotes, %d string values - %d suspicious", scripts, remotes, strings, found),
			color = (found > 0) and 0xFF4060 or 0x00C080,
			fields = {
				{name = "User", value = plr.Name, inline = true},
				{name = "Found", value = tostring(found), inline = true},
				{name = "Details", value = summary},
			},
			timestamp = DateTime.now():ToIsoDate(),
		})
		if sentOk then
			tprint("scan results sent to discord")
		else
			tprint("could not send scan results to discord: " .. tostring(sendErr), "err")
		end
	end
end

scanBtn = Instance.new("TextButton", main)
scanBtn.Size, scanBtn.BackgroundColor3 = UDim2.new(0.95, 0, 0, 34), Color3.fromRGB(0, 110, 90)
scanBtn.Text, scanBtn.TextColor3, scanBtn.Font, scanBtn.TextSize = "Backdoor Scan", UI.black, UI.font, 16
scanBtn.Size, scanBtn.Position = UDim2.new(0, 452, 0, 22), UDim2.new(0, 14, 0, 304)
UI.skin(scanBtn)
scanBtn.MouseButton1Click:Connect(runBackdoorScan)

resetBtn = Instance.new("TextButton", main)
resetBtn.Size, resetBtn.BackgroundColor3 = UDim2.new(0.95, 0, 0, 34), Color3.fromRGB(165, 35, 50)
resetBtn.Text, resetBtn.TextColor3, resetBtn.Font, resetBtn.TextSize = "RESET ALL (turn everything off)", UI.black, UI.font, 16
resetBtn.Size, resetBtn.Position = UDim2.new(0, 452, 0, 22), UDim2.new(0, 14, 0, 330)
UI.skin(resetBtn)
resetBtn.MouseButton1Click:Connect(function()
	for _, rFn in ipairs(btnResets) do rFn() end
end)


btn("Chat Watch", "CHAT_WATCH", function(on) setChatWatch(on) end)

btn("Item Finder", "SCAN_ITEMS", function(on)
	itemWin.Visible = on
	if on then scanGameItems() end
end)
btn("Spectate Players", "SPECTATE", function(on)
	S.Spectate = on
	specWin.Visible = on
	if on then refreshSpecList() else stopSpectate() end
end)
btn("Blue Explosion (N)", "BLAST_N", function(on) S.Blast = on end)
btn("Lightning Strike (L)", "LIGHTNING_L", function(on) S.Lightning = on end)
btn("Black Hole (H)", "BLACKHOLE_H", function(on)
	S.BlackHole = on
	if not on then destroyHole() end
end)
btn("Blue Fire Aura", "FIRE_AURA", function(on)
	local r = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
	if not r then return end
	if on then
		if not r:FindFirstChild("DevFire") then
			local f = Instance.new("Fire", r)
			f.Name, f.Size, f.Heat = "DevFire", 9, 12
			f.Color, f.SecondaryColor = THEME, Color3.fromRGB(120, 220, 255)
		end
		if not r:FindFirstChild("DevSparks") then
			local sp = Instance.new("Sparkles", r)
			sp.Name, sp.SparkleColor = "DevSparks", Color3.fromRGB(0, 200, 255)
		end
	else
		if r:FindFirstChild("DevFire") then r.DevFire:Destroy() end
		if r:FindFirstChild("DevSparks") then r.DevSparks:Destroy() end
	end
end)
btn("Glow Steps", "GLOW_STEPS", function(on) S.Steps = on end)
btn("Matrix Rain", "MATRIX_RAIN", function(on) rainFrame.Visible = on end)
btn("Command Terminal", "TERMINAL", function(on) setTerminal(on) end)
btn("Game Editor", "LUA_EDITOR", function(on) setEditor(on) end)
btn("Radar Scan (K)", "RADAR_K", function(on) S.Radar = on end)
btn("Data Cubes", "DATA_CUBES", function(on)
	S.DataOrbit = on
	setCubes(on)
end)
btn("Glitch Screen", "GLITCH_SCREEN", function(on) setGlitchScreen(on) end)
btn("Hacker Tag", "HACKER_TAG", function(on) setTag(on) end)
btn("Angel Halo", "HALO", function(on)
	if haloObj then haloObj:Destroy() haloObj = nil end
	if on then
		haloObj = Instance.new("Part", workspace)
		haloObj.Shape, haloObj.Size = Enum.PartType.Cylinder, Vector3.new(0.18, 3, 3)
		haloObj.Anchored, haloObj.CanCollide, haloObj.CanQuery = true, false, false
		haloObj.Material, haloObj.Color, haloObj.Transparency = Enum.Material.Neon, THEME, 0.1
	end
end)
btn("Tornado Fling", "TORNADO_FLING", function(on)
	S.Spin = on
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	if not c or not r then return end
	if on then
		for _, p in ipairs(c:GetDescendants()) do
			if p:IsA("BasePart") then p.CustomPhysicalProperties = PhysicalProperties.new(100, 0.3, 0.5) end
		end
		spinBav = Instance.new("BodyAngularVelocity", r)
		spinBav.MaxTorque, spinBav.P, spinBav.AngularVelocity = Vector3.new(0, math.huge, 0), math.huge, Vector3.new(0, 99999, 0)
	else
		if spinBav then spinBav:Destroy() spinBav = nil end
		for _, p in ipairs(c:GetDescendants()) do
			if p:IsA("BasePart") then p.CustomPhysicalProperties = nil end
		end
	end
end)

btn("Magnet Aura (M)", "MAGNET_M", function(on) S.Magnet = on end)
btn("No Ragdoll", "NO_FALL", function(on)
	S.NoFall = on
	local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
	if h then
		h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not on)
		h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not on)
	end
end)

btn("Rainbow Trail", "RGB_TRAIL", function(on)
	S.Trail = on
	local r = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
	if not r then return end
	if on then
		local a0 = Instance.new("Attachment", r) a0.Name, a0.Position = "Trl0", Vector3.new(0, 1.5, 0)
		local a1 = Instance.new("Attachment", r) a1.Name, a1.Position = "Trl1", Vector3.new(0, -1.5, 0)
		local tr = Instance.new("Trail", r) tr.Name, tr.Attachment0, tr.Attachment1 = "DevTrail", a0, a1
		tr.Lifetime = 0.7
	else
		if r:FindFirstChild("DevTrail") then r.DevTrail:Destroy() end
		if r:FindFirstChild("Trl0") then r.Trl0:Destroy() end
		if r:FindFirstChild("Trl1") then r.Trl1:Destroy() end
	end
end)

btn("Upside Down", "INVERT_180", function(on)
	S.UpsideDown = on
	local c = plr.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if not on and h then h.HipHeight = 2 end
end)

btn("Ice Slide", "ICE_SLIDE", function(on) S.Ice = on end)
btn("Bunny Hop", "BHOP_AUTO", function(on) S.Bhop = on end)
btn("Rocket Jump (T)", "ROCKET_T", function(on) S.Rocket = on end)
btn("Gravity Slam (B)", "SLAM_B", function(on) S.Slam = on end)

btn("Air Freeze (Z)", "FREEZE_Z", function(on)
	S.AirFreeze = on
	if not on and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		plr.Character.HumanoidRootPart.Anchored = false
	end
end)

btn("Backflip (V)", "FLIP_V", function(on) S.Flip = on end)
btn("Orbit Player (G)", "ORBIT_G", function(on) S.Orbit = on end)
btn("Glitch Walk", "GLITCH", function(on) S.Glitch = on end)
btn("Meteor Drop (X)", "METEOR_X", function(on) S.Meteor = on end)

btn("Headless Mode", "NO_HEAD", function(on)
	local hd = plr.Character and plr.Character:FindFirstChild("Head")
	if hd then
		hd.Transparency = on and 1 or 0
		local face = hd:FindFirstChildOfClass("Decal")
		if face then face.Transparency = on and 1 or 0 end
	end
end)

-- ===== חלונית מד מהירות (משמשת את Fly / Fly 1 / Super Speed) =====
-- title: כותרת, def: ברירת מחדל, max: מקסימום, yOff: מיקום אנכי מתחתית המסך, apply(v): מה קורה כשהערך משתנה
function makeSpeedWindow(title, def, max, yOff, apply)
	local MIN = 1
	local win = Instance.new("Frame", gui)
	win.Size, win.Position, win.AnchorPoint = UDim2.new(0, 260, 0, 92), UDim2.new(0.5, 0, 1, yOff), Vector2.new(0.5, 1)
	win.BackgroundColor3, win.Visible, win.Active, win.Draggable = Color3.fromRGB(12, 14, 20), false, true, true
	local st = Instance.new("UIStroke", win) st.Color, st.Thickness = THEME, 2

	local ttl = Instance.new("TextLabel", win)
	ttl.Size, ttl.Position, ttl.BackgroundTransparency = UDim2.new(1, -90, 0, 22), UDim2.new(0, 10, 0, 6), 1
	ttl.Text, ttl.TextColor3, ttl.Font, ttl.TextSize = title, THEME, Enum.Font.Code, 13
	ttl.TextXAlignment = Enum.TextXAlignment.Left

	local box = Instance.new("TextBox", win)
	box.Size, box.Position = UDim2.new(0, 66, 0, 22), UDim2.new(1, -76, 0, 6)
	box.BackgroundColor3, box.BorderSizePixel = Color3.fromRGB(24, 28, 38), 0
	box.TextColor3, box.Font, box.TextSize, box.ClearTextOnFocus = Color3.fromRGB(220, 235, 250), Enum.Font.Code, 13, false

	local track = Instance.new("TextButton", win)
	track.Size, track.Position = UDim2.new(1, -28, 0, 10), UDim2.new(0, 14, 0, 46)
	track.BackgroundColor3, track.Text, track.AutoButtonColor = Color3.fromRGB(30, 36, 50), "", false
	local fill = Instance.new("Frame", track)
	fill.BackgroundColor3, fill.BorderSizePixel = THEME, 0
	local knob = Instance.new("Frame", track)
	knob.Size, knob.BackgroundColor3, knob.BorderSizePixel = UDim2.new(0, 14, 0, 14), Color3.fromRGB(255, 255, 255), 0

	local hint = Instance.new("TextLabel", win)
	hint.Size, hint.Position, hint.BackgroundTransparency = UDim2.new(1, -20, 0, 18), UDim2.new(0, 10, 0, 66), 1
	hint.Text, hint.TextColor3, hint.Font, hint.TextSize = "Default: " .. def .. "  |  Max: " .. max .. "  |  or type it", Color3.fromRGB(130, 145, 165), Enum.Font.Gotham, 11

	local function set(v)
		v = math.clamp(math.floor((tonumber(v) or def) + 0.5), MIN, max)
		box.Text = tostring(v)
		-- סקאלה לא ליניארית: יותר דיוק במהירויות הנמוכות
		local t = math.sqrt((v - MIN) / (max - MIN))
		fill.Size = UDim2.new(t, 0, 1, 0)
		knob.Position = UDim2.new(t, -7, 0.5, -7)
		apply(v)
		return v
	end
	set(def)
	UI.skin(win)
	fill.BackgroundColor3, knob.BackgroundColor3 = UI.black, UI.white
	UI.border(knob)
	UI.addScale(win)

	local dragging = false
	local function fromX(x)
		local t = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		set(MIN + (max - MIN) * t * t)
	end
	track.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			fromX(i.Position.X)
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			fromX(i.Position.X)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	box.FocusLost:Connect(function() set(box.Text) end)
	return win, set
end

local flyWin
flyWin, setFlySpeed = makeSpeedWindow("FLY SPEED", 85, 1000, -18, function(v) cfg.fly = v end)

local speedWin
speedWin, setWalkSpeed = makeSpeedWindow("SPEED", 100, 1000, -118, function(v)
	cfg.speed = v
	if S.Spd then
		local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if h then h.WalkSpeed = v end
	end
end)

btn("Fly (WASD)", "FLY.EXE", function(on)
	if on and toggles["FLY_1"] and toggles["FLY_1"].get() then toggles["FLY_1"].set(false) end
	flyPlain = false
	S.Fly = on
	flyWin.Visible = on
	local c = plr.Character
	local r, h = c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
	if on and r and h then
		h.PlatformStand = true
		bg = Instance.new("BodyGyro", r) bg.P, bg.MaxTorque = 9e4, Vector3.new(9e9,9e9,9e9)
		bv = Instance.new("BodyVelocity", r) bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		startFlyFx(c, r)
	else
		if r then flyRing(r.Position - Vector3.new(0, 2.8, 0)) end
		stopFlyFx()
		if h then h.PlatformStand = false end
		if bg then bg:Destroy() bg = nil end
		if bv then bv:Destroy() bv = nil end
	end
end)

btn("Fly 1 (no effects)", "FLY_1", function(on)
	if on and toggles["FLY.EXE"] and toggles["FLY.EXE"].get() then toggles["FLY.EXE"].set(false) end
	flyPlain = on
	S.Fly = on
	flyWin.Visible = on
	local c = plr.Character
	local r, h = c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
	if on and r and h then
		h.PlatformStand = true
		bg = Instance.new("BodyGyro", r) bg.P, bg.MaxTorque = 9e4, Vector3.new(9e9,9e9,9e9)
		bv = Instance.new("BodyVelocity", r) bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		flyRing(r.Position - Vector3.new(0, 2.8, 0))
	else
		if r then flyRing(r.Position - Vector3.new(0, 2.8, 0)) end
		if h then h.PlatformStand = false end
		if bg then bg:Destroy() bg = nil end
		if bv then bv:Destroy() bv = nil end
	end
end)

do -- בלוק נפרד כדי לא לעבור את מגבלת 200 המשתנים של Lua
-- ===== Teleport לשחקנים: רשימת כל מי שבשרת, לחיצה = טלפורט אליו =====
tpWin = Instance.new("Frame", gui)
tpWin.Size, tpWin.Position = UDim2.new(0, 250, 0, 320), UDim2.new(1, -500, 0, 90)
tpWin.BackgroundColor3, tpWin.Visible, tpWin.Active, tpWin.Draggable = Color3.fromRGB(12, 14, 20), false, true, true
tpSt = Instance.new("UIStroke", tpWin) tpSt.Color, tpSt.Thickness = THEME, 2

tpTitle = Instance.new("TextLabel", tpWin)
tpTitle.Size, tpTitle.Position, tpTitle.BackgroundTransparency = UDim2.new(1, -20, 0, 24), UDim2.new(0, 10, 0, 6), 1
tpTitle.Text, tpTitle.TextColor3, tpTitle.Font, tpTitle.TextSize = "PLAYERS", THEME, Enum.Font.Code, 14
tpTitle.TextXAlignment = Enum.TextXAlignment.Left

tpSearch = Instance.new("TextBox", tpWin)
tpSearch.Size, tpSearch.Position = UDim2.new(1, -20, 0, 26), UDim2.new(0, 10, 0, 34)
tpSearch.BackgroundColor3, tpSearch.BorderSizePixel = Color3.fromRGB(24, 28, 38), 0
tpSearch.PlaceholderText, tpSearch.Text, tpSearch.ClearTextOnFocus = "Search player...", "", false
tpSearch.TextColor3, tpSearch.PlaceholderColor3, tpSearch.Font, tpSearch.TextSize = Color3.fromRGB(220, 235, 250), Color3.fromRGB(110, 125, 145), Enum.Font.Gotham, 12

tpList = Instance.new("ScrollingFrame", tpWin)
tpList.Size, tpList.Position = UDim2.new(1, -16, 1, -96), UDim2.new(0, 8, 0, 66)
tpList.BackgroundTransparency, tpList.BorderSizePixel, tpList.ScrollBarThickness = 1, 0, 4
tpList.CanvasSize, tpList.AutomaticCanvasSize = UDim2.new(0, 0, 0, 0), Enum.AutomaticSize.Y
tpLay = Instance.new("UIListLayout", tpList)
tpLay.Padding = UDim.new(0, 4)

tpStatus = Instance.new("TextLabel", tpWin)
tpStatus.Size, tpStatus.Position, tpStatus.BackgroundTransparency = UDim2.new(1, -20, 0, 20), UDim2.new(0, 10, 1, -24), 1
tpStatus.Text, tpStatus.TextColor3, tpStatus.Font, tpStatus.TextSize = "", Color3.fromRGB(130, 145, 165), Enum.Font.Gotham, 11
tpStatus.TextXAlignment = Enum.TextXAlignment.Left

function tpTo(target)
	local myChar = plr.Character
	local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
	local tRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
	if not myRoot then tpStatus.Text = "Your character is not loaded" return end
	if not tRoot then tpStatus.Text = target.Name .. " has no character" return end
	myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 3, 4)
	tpStatus.Text = "Teleported to " .. target.Name
end

function refreshTpList()
	for _, c in ipairs(tpList:GetChildren()) do
		if c:IsA("TextButton") then c:Destroy() end
	end
	local q = tpSearch.Text:lower()
	local count = 0
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= plr and (q == "" or p.Name:lower():find(q, 1, true) or p.DisplayName:lower():find(q, 1, true)) then
			count += 1
			local b = Instance.new("TextButton", tpList)
			b.Size, b.BackgroundColor3 = UDim2.new(0.96, 0, 0, 30), Color3.fromRGB(26, 32, 44)
			local label = p.DisplayName == p.Name and p.Name or (p.DisplayName .. "  (@" .. p.Name .. ")")
			b.Text, b.TextColor3, b.Font, b.TextSize = label, THEME, Enum.Font.GothamSemibold, 12
			b.TextTruncate = Enum.TextTruncate.AtEnd
			UI.skin(b)
			b.MouseButton1Click:Connect(function() tpTo(p) end)
		end
	end
	tpTitle.Text = "PLAYERS (" .. count .. ")"
end
tpSearch:GetPropertyChangedSignal("Text"):Connect(refreshTpList)
Players.PlayerAdded:Connect(function() if tpWin.Visible then refreshTpList() end end)
Players.PlayerRemoving:Connect(function() if tpWin.Visible then task.defer(refreshTpList) end end)

UI.skin(tpWin)
UI.addScale(tpWin)

btn("Player Teleport", "TP_LIST", function(on)
	tpWin.Visible = on
	if on then tpStatus.Text = "" refreshTpList() end
end)
end

do -- תנועות "חשודות" חדשות. הכל משנה את מיקום/סיבוב הדמות, ולכן שחקנים אחרים רואים את זה (בעלות רשת על הדמות)
	local function myRoot() local c = plr.Character return c and c:FindFirstChild("HumanoidRootPart") end
	local function myHum() local c = plr.Character return c and c:FindFirstChildOfClass("Humanoid") end

	-- Moonwalk: הדמות מסתכלת אחורה בזמן שהיא הולכת קדימה
	local moonConn
	btn("Moonwalk", "MOONWALK", function(on)
		if moonConn then moonConn:Disconnect() moonConn = nil end
		local h = myHum()
		if h then h.AutoRotate = not on end
		if not on then return end
		moonConn = RunService.Heartbeat:Connect(function()
			local r, hh = myRoot(), myHum()
			if not r or not hh then return end
			hh.AutoRotate = false
			local d = hh.MoveDirection
			if d.Magnitude > 0.1 then
				r.CFrame = CFrame.lookAt(r.Position, r.Position - Vector3.new(d.X, 0, d.Z))
			end
		end)
	end)

	-- Lag Switch: הדמות "קופאת" לשחקנים אחרים כחצי שנייה ואז קופצת קדימה, כמו לאג-סוויץ'
	local lagConn
	btn("Lag Switch", "LAG_SWITCH", function(on)
		if lagConn then lagConn:Disconnect() lagConn = nil end
		local r0 = myRoot()
		if r0 then r0.Anchored = false end
		if not on then return end
		local nextFreeze, freezeUntil, frozenAt = tick() + 1.2, 0, nil
		lagConn = RunService.Heartbeat:Connect(function()
			local r, h = myRoot(), myHum()
			if not r or not h then return end
			local now = tick()
			if freezeUntil > 0 then
				if now >= freezeUntil then
					-- משחררים וקופצים קדימה כמה שהיינו מגיעים אם לא היינו קפואים
					r.Anchored = false
					local d = h.MoveDirection
					if d.Magnitude > 0.1 then r.CFrame = r.CFrame + d.Unit * math.min(h.WalkSpeed * 0.5, 40) end
					freezeUntil = 0
					nextFreeze = now + 1 + math.random() * 1.5
				end
			elseif now >= nextFreeze then
				r.Anchored = true
				freezeUntil = now + 0.5
			end
		end)
	end)

	-- Circle Strafe: רצה במעגל קטן ומהיר סביב נקודה, נראה כמו אימות/ספינבוט
	local circConn
	btn("Circle Strafe", "CIRCLE_STRAFE", function(on)
		if circConn then circConn:Disconnect() circConn = nil end
		if not on then
			local r = myRoot()
			if r then r.AssemblyLinearVelocity = Vector3.zero end
			return
		end
		local r0 = myRoot()
		if not r0 then return end
		local center, ang, radius = r0.Position, 0, 7
		circConn = RunService.Heartbeat:Connect(function(dt)
			local r = myRoot()
			if not r then return end
			ang += dt * 9
			local pos = center + Vector3.new(math.cos(ang) * radius, 0, math.sin(ang) * radius)
			local tangent = Vector3.new(-math.sin(ang), 0, math.cos(ang))
			r.CFrame = CFrame.lookAt(pos, pos + tangent)
			r.AssemblyLinearVelocity = Vector3.zero
		end)
	end)

	-- Follow Bot: הולך אחרי השחקן הקרוב ביותר (הליכה רגילה, בלי טלפורט)
	local followConn, followAcc = nil, 0
	btn("Follow Bot", "FOLLOW_BOT", function(on)
		if followConn then followConn:Disconnect() followConn = nil end
		if not on then return end
		followAcc = 0
		followConn = RunService.Heartbeat:Connect(function(dt)
			followAcc += dt
			if followAcc < 0.15 then return end
			followAcc = 0
			local r, h = myRoot(), myHum()
			if not r or not h then return end
			local best, bestD = nil, math.huge
			for _, p in ipairs(Players:GetPlayers()) do
				local tr = p ~= plr and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
				if tr then
					local d = (tr.Position - r.Position).Magnitude
					if d < bestD then best, bestD = tr, d end
				end
			end
			if best and bestD > 6 then h:MoveTo(best.Position) end
		end)
	end)
end

btn("Super Speed", "SPEED", function(on) S.Spd = on speedWin.Visible = on local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed = on and cfg.speed or 16 end end)
btn("High Jump", "JUMP", function(on) S.Jmp = on local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") if h then h.UseJumpPower, h.JumpPower = true, on and cfg.jump or 50 end end)
btn("Infinite Jump", "AIR_JMP", function(on) S.Inf = on end)

btn("Noclip", "NOCLIP", function(on)
	S.Noc = on
	if not on and plr.Character then
		for _, p in ipairs(plr.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end
	end
end)

-- Super Fly: שיגור חד-פעמי 100,000 סטאדים למעלה ו-100,000 לכיוון שאתה מסתכל עליו
btn("Super Fly", "SUPER_FLY", function(on)
	if not on then return end
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	if r then
		local look = cam.CFrame.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		flat = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(0, 0, -1)
		r.AssemblyLinearVelocity = Vector3.zero
		r.CFrame = r.CFrame + Vector3.new(0, 100000, 0) + flat * 100000
	end
	-- כפתור חד-פעמי: חוזר ל-OFF מיד
	task.defer(function() if toggles["SUPER_FLY"] then toggles["SUPER_FLY"].set(false) end end)
end)

-- ===== God Scan: בודק את מערכות הנזק במשחק ומדווח בטרמינל =====
function runGodScan()
	if not term.Visible and toggles["TERMINAL"] then toggles["TERMINAL"].set(true) end
	tprint("=== god scan ===")
	local KEYS = {"damage", "dmg", "hit", "shoot", "fire", "gun", "weapon", "hurt", "kill", "health", "attack", "bullet", "explo", "projectile", "reload"}
	local function suspicious(name)
		name = name:lower()
		for _, k in ipairs(KEYS) do if name:find(k, 1, true) then return true end end
		return false
	end

	-- 1) מצב הדמות שלך
	local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
	if h then
		tprint(string.format("humanoid: Health %d/%d | Dead state %s | RequiresNeck %s | ForceField %s",
			h.Health, h.MaxHealth, tostring(h:GetStateEnabled(Enum.HumanoidStateType.Dead) and "enabled" or "DISABLED"),
			tostring(h.RequiresNeck), plr.Character:FindFirstChildOfClass("ForceField") and "yes" or "no"))
	end

	-- 2) ריモטים שקשורים לנזק/נשקים
	local found = 0
	for _, root in ipairs({RS, workspace, game:GetService("ReplicatedFirst")}) do
		for _, o in ipairs(root:GetDescendants()) do
			if (o:IsA("RemoteEvent") or o:IsA("RemoteFunction")) and suspicious(o.Name) then
				found += 1
				if found <= 25 then tprint("  remote: " .. o:GetFullName() .. " [" .. o.ClassName .. "]") end
			end
		end
	end
	tprint("damage-like remotes: " .. found .. (found > 25 and " (first 25 shown)" or ""))

	-- 3) כלים/נשקים וערכי נזק
	local tools = {}
	for _, root in ipairs({plr.Backpack, plr.Character, game:GetService("StarterPack"), workspace}) do
		if root then
			for _, o in ipairs(root:GetDescendants()) do
				if o:IsA("Tool") and not tools[o] then tools[o] = true end
			end
		end
	end
	local tc = 0
	for t in pairs(tools) do
		tc += 1
		if tc <= 15 then
			local dmg
			for _, d in ipairs(t:GetDescendants()) do
				if (d:IsA("NumberValue") or d:IsA("IntValue")) and suspicious(d.Name) then dmg = (dmg and dmg .. ", " or "") .. d.Name .. "=" .. tostring(d.Value) end
			end
			for k, v in pairs(t:GetAttributes()) do
				if suspicious(k) then dmg = (dmg and dmg .. ", " or "") .. k .. "=" .. tostring(v) end
			end
			tprint("  tool: " .. t.Name .. (dmg and ("  [" .. dmg .. "]") or ""))
		end
	end
	tprint("tools found: " .. tc)

	-- 4) סיכום: האם יש הגנה מהשרת
	if RS:FindFirstChild("OmertlvGodRemote") then
		tprint("server god: AVAILABLE - God Mode will also protect on the server")
	else
		tprint("server god: MISSING - put omertlv_god_server.lua in ServerScriptService for real protection", "err")
	end
	tprint("=== end god scan ===")
end

-- ===== God Mode חזק: הגנה בצד הלקוח + בקשה לשרת (omertlv_god_server.lua) =====
-- בצד הלקוח אפשר להגן רק מפני נזק שהלקוח מבצע/מדווח, ומפני הרג דרך צוואר/פירוק חלקים.
-- הרג בצד השרת (נשק ששורף Health ישירות) אפשר לעצור רק מהשרת, ולכן הכפתור מבקש מהשרת הגנה אמיתית.
local godConn
function setGodHard(on)
	if godConn then godConn:Disconnect() godConn = nil end
	local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
	if h then
		h:SetStateEnabled(Enum.HumanoidStateType.Dead, not on)
		h.BreakJointsOnDeath = not on -- לא מתפרק גם אם הנזק עובר
		h.RequiresNeck = not on       -- שבירת צוואר לא הורגת
		if on then
			h.Health = h.MaxHealth
			godConn = h.HealthChanged:Connect(function()
				if S.God and h.Health < h.MaxHealth then h.Health = h.MaxHealth end -- החלמה מיידית, לא רק פעם בפריים
			end)
		end
	end
	local gr = RS:FindFirstChild("OmertlvGodRemote")
	if gr then
		gr:FireServer(on)
	elseif on then
		tprint("god: server protection OFF (omertlv_god_server.lua not found) - guns that set Health on the server can still kill you", "err")
	end
end
plr.CharacterAdded:Connect(function(c)
	if S.God then c:WaitForChild("Humanoid", 5) setGodHard(true) end
end)

btn("God Scan", "GOD_SCAN", function(on)
	if on then runGodScan() task.defer(function() if toggles["GOD_SCAN"] then toggles["GOD_SCAN"].set(false) end end) end
end)
btn("God Mode", "GOD_MODE", function(on)
	S.God = on
	setGodHard(on)
	if on then
		if shield then shield:Destroy() end
		shield = Instance.new("Part", workspace)
		shield.Shape, shield.Size = Enum.PartType.Ball, Vector3.new(7.5, 7.5, 7.5)
		shield.Material, shield.Color, shield.Transparency = Enum.Material.ForceField, THEME, 0.2
		shield.Anchored, shield.CanCollide, shield.CanQuery = true, false, false
	else
		if shield then shield:Destroy() shield = nil end
	end
end)

btn("Click TP", "WARP_TP", function(on) S.TP = on end)
btn("Laser Eyes (R)", "LASER_R", function(on) S.Laser = on end)
btn("Holo Clone (C)", "CLONE_C", function(on) S.Clone = on end)
btn("Blink Dash (Q)", "DASH_Q", function(on) S.Dash = on end)

btn("Air Walk", "SKY_WALK", function(on)
	S.AirWalk = on
	if on then
		if airFloor then airFloor:Destroy() end
		airFloor = Instance.new("Part", workspace)
		airFloor.Size, airFloor.Anchored, airFloor.Material = Vector3.new(12, 0.5, 12), true, Enum.Material.Neon
		airFloor.Color, airFloor.Transparency = THEME, 0.75
	else
		if airFloor then airFloor:Destroy() airFloor = nil end
	end
end)

btn("Spider Climb", "SPIDER", function(on) S.Spider = on end)
btn("Giant Mode", "GIANT", function(on) if plr.Character then plr.Character:ScaleTo(on and 2.5 or 1) end end)
btn("Zero Gravity", "ZERO_G", function(on) workspace.Gravity = on and 15 or 196.2 end)
btn("RGB Menu", "RGB_UI", function(on) S.RGB = on if not on then st.Color = UI.black title.TextColor3 = UI.black end end)
btn("Fullbright", "BRIGHT", function(on) Lighting.Ambient, Lighting.Brightness = on and Color3.fromRGB(235,235,235) or Color3.fromRGB(70,70,70), on and 3 or 1 end)

btn("ESP (Wallhack)", "ESP", function(on)
	for _, m in ipairs(workspace:GetDescendants()) do
		if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and m ~= plr.Character then
			local hl = m:FindFirstChild("DevESP")
			if on and not hl then local h = Instance.new("Highlight", m) h.Name, h.FillColor = "DevESP", THEME
			elseif not on and hl then hl:Destroy() end
		end
	end
end)
-- ===== Death Return: אחרי מוות חוזרים אוטומטית למקום שבו מתנו =====
do
	local drConn, lastCF = nil, nil
	local trackConn
	btn("Death Return", "DEATH_RETURN", function(on)
		if trackConn then trackConn:Disconnect() trackConn = nil end
		if drConn then drConn:Disconnect() drConn = nil end
		lastCF = nil
		if not on then return end
		-- מעקב אחרי המיקום האחרון בזמן שחיים
		trackConn = RunService.Heartbeat:Connect(function()
			local c = plr.Character
			local r, h = c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
			if r and h and h.Health > 0 then lastCF = r.CFrame end
		end)
		-- אחרי לידה מחדש: טלפורט למקום האחרון
		drConn = plr.CharacterAdded:Connect(function(c)
			local target = lastCF
			if not target then return end
			local r = c:WaitForChild("HumanoidRootPart", 5)
			if not r then return end
			task.wait(0.25) -- נותנים לדמות להיטען
			if toggles["DEATH_RETURN"] and toggles["DEATH_RETURN"].get() then
				c:PivotTo(target + Vector3.new(0, 3, 0))
			end
		end)
	end)
end

-- ===== סדר הכפתורים: הכפתורים השימושיים עולים למעלה, אחד מעל השני =====
do
	local QUICK = {"FLY.EXE", "FLY_1", "NOCLIP", "SUPER_FLY", "DASH_Q", "SPEED", "GOD_MODE", "WARP_TP", "JUMP", "ANTI_VOID", "DEATH_RETURN"}
	for i, code in ipairs(QUICK) do
		local b = BTNREG.obj[code]
		if b then b.LayoutOrder = -100 + i end
	end
end

-- ===== פיצ'רים שבאמת משתמשים בהם =====
FX = {cfspeed = 60, wp = {}} -- cfspeed: מהירות CFrame, wp: נקודות שמורות לטרמינל
do
	-- Freecam: מצלמה חופשית, הדמות קפואה במקום. WASD + Q/E, Shift = מהיר, לחצן ימני = הסתכלות
	local fc = {conn = nil, pos = Vector3.zero, yaw = 0, pitch = 0, anchored = false}
	btn("Freecam", "FREECAM", function(on)
		if fc.conn then fc.conn:Disconnect() fc.conn = nil end
		local c = plr.Character
		local r = c and c:FindFirstChild("HumanoidRootPart")
		local h = c and c:FindFirstChildOfClass("Humanoid")
		if on then
			fc.anchored = r and r.Anchored or false
			if r then r.Anchored = true end
			local look = cam.CFrame.LookVector
			fc.pos = cam.CFrame.Position
			fc.yaw, fc.pitch = math.atan2(-look.X, -look.Z), math.asin(math.clamp(look.Y, -1, 1))
			cam.CameraType = Enum.CameraType.Scriptable
			fc.conn = RunService.RenderStepped:Connect(function(dt)
				if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
					UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
					local d = UIS:GetMouseDelta()
					fc.yaw -= d.X * 0.0035
					fc.pitch = math.clamp(fc.pitch - d.Y * 0.0035, -1.5, 1.5)
				else
					UIS.MouseBehavior = Enum.MouseBehavior.Default
				end
				local rot = CFrame.Angles(0, fc.yaw, 0) * CFrame.Angles(fc.pitch, 0, 0)
				if not UIS:GetFocusedTextBox() then
					local mv = Vector3.zero
					if UIS:IsKeyDown(Enum.KeyCode.W) then mv += Vector3.new(0, 0, -1) end
					if UIS:IsKeyDown(Enum.KeyCode.S) then mv += Vector3.new(0, 0, 1) end
					if UIS:IsKeyDown(Enum.KeyCode.A) then mv += Vector3.new(-1, 0, 0) end
					if UIS:IsKeyDown(Enum.KeyCode.D) then mv += Vector3.new(1, 0, 0) end
					if UIS:IsKeyDown(Enum.KeyCode.E) then mv += Vector3.new(0, 1, 0) end
					if UIS:IsKeyDown(Enum.KeyCode.Q) then mv += Vector3.new(0, -1, 0) end
					if mv.Magnitude > 0 then
						local spd = 40 * (UIS:IsKeyDown(Enum.KeyCode.LeftShift) and 3 or 1)
						fc.pos += rot:VectorToWorldSpace(mv.Unit) * spd * dt
					end
				end
				cam.CFrame = CFrame.new(fc.pos) * rot
			end)
		else
			UIS.MouseBehavior = Enum.MouseBehavior.Default
			cam.CameraType = Enum.CameraType.Custom
			if h then cam.CameraSubject = h end
			if r then r.Anchored = fc.anchored end
		end
	end)

	-- CFrame Speed: מהירות דרך הזזת הדמות ולא דרך WalkSpeed, כך שמשחקים שמאפסים WalkSpeed לא עוצרים אותה
	local cfs = {conn = nil}
	btn("CFrame Speed", "CF_SPEED", function(on)
		if cfs.conn then cfs.conn:Disconnect() cfs.conn = nil end
		if on then
			cfs.conn = RunService.Heartbeat:Connect(function(dt)
				local c = plr.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if r and h and h.MoveDirection.Magnitude > 0 and not busy then
					r.CFrame = r.CFrame + h.MoveDirection * (FX.cfspeed * dt)
				end
			end)
		end
	end)

	-- Anti-AFK: מונע קיק אחרי כמה דקות בלי פעילות
	local afkConn
	btn("Anti-AFK", "ANTI_AFK", function(on)
		if afkConn then afkConn:Disconnect() afkConn = nil end
		if on then
			local VU = game:GetService("VirtualUser")
			afkConn = plr.Idled:Connect(function()
				VU:CaptureController()
				VU:ClickButton2(Vector2.new(0, 0))
			end)
		end
	end)

	-- X-Ray: כל הקירות והחפצים כמעט שקופים אצלך, כך שרואים דרכם (שחקנים נשארים רגילים)
	local xr = {conn = nil, parts = {}}
	local function xrApply(p)
		if not p:IsA("BasePart") then return end
		local m = p:FindFirstAncestorOfClass("Model")
		if m and m:FindFirstChildOfClass("Humanoid") then return end
		xr.parts[p] = true
		p.LocalTransparencyModifier = 0.65
	end
	btn("X-Ray", "XRAY", function(on)
		if xr.conn then xr.conn:Disconnect() xr.conn = nil end
		if on then
			for _, p in ipairs(workspace:GetDescendants()) do xrApply(p) end
			xr.conn = workspace.DescendantAdded:Connect(xrApply)
		else
			for p in pairs(xr.parts) do
				if p.Parent then p.LocalTransparencyModifier = 0 end
			end
			xr.parts = {}
		end
	end)

	-- Click Delete: Ctrl+קליק מוחק חלק אצלך (רק בצד שלך), Ctrl+Z מחזיר את האחרון
	local cd = {conn = nil, stack = {}}
	btn("Click Delete (Ctrl)", "CLICK_DEL", function(on)
		if cd.conn then cd.conn:Disconnect() cd.conn = nil end
		if on then
			cd.conn = UIS.InputBegan:Connect(function(inp, gp)
				if gp then return end
				if not (UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)) then return end
				if inp.UserInputType == Enum.UserInputType.MouseButton1 then
					local t = mouse.Target
					if t and not t:IsA("Terrain") and not (plr.Character and t:IsDescendantOf(plr.Character)) then
						table.insert(cd.stack, {part = t, parent = t.Parent})
						t.Parent = nil
					end
				elseif inp.KeyCode == Enum.KeyCode.Z then
					local last = table.remove(cd.stack)
					if last then last.part.Parent = last.parent end
				end
			end)
		else
			cd.stack = {}
		end
	end)

	-- Anti-Void: אם נפלת מהמפה, מחזיר אותך לנקודה האחרונה שעמדת עליה
	local av = {conn = nil, safe = nil, acc = 0}
	btn("Anti Void", "ANTI_VOID", function(on)
		if av.conn then av.conn:Disconnect() av.conn = nil end
		if on then
			av.safe, av.acc = nil, 0
			av.conn = RunService.Heartbeat:Connect(function(dt)
				local c = plr.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if not r or not h then return end
				av.acc += dt
				if av.acc >= 0.25 and h.FloorMaterial ~= Enum.Material.Air then
					av.acc = 0
					av.safe = r.CFrame + Vector3.new(0, 3, 0)
				end
				if av.safe and r.Position.Y < workspace.FallenPartsDestroyHeight + 60 then
					r.AssemblyLinearVelocity = Vector3.zero
					r.CFrame = av.safe
				end
			end)
		end
	end)

	-- Death Return: אחרי מוות, חוזר ישר למקום שבו מתת
	local dr = {hb = nil, conn = nil, last = nil}
	btn("Death Return 2", "DEATH_RET", function(on)
		if dr.hb then dr.hb:Disconnect() dr.hb = nil end
		if dr.conn then dr.conn:Disconnect() dr.conn = nil end
		if on then
			dr.last = nil
			dr.hb = RunService.Heartbeat:Connect(function()
				local c = plr.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if r and h and h.Health > 0 and r.Position.Y > workspace.FallenPartsDestroyHeight + 100 then
					dr.last = r.CFrame
				end
			end)
			dr.conn = plr.CharacterAdded:Connect(function(c)
				local pos = dr.last
				local r = pos and c:WaitForChild("HumanoidRootPart", 5)
				if r then
					task.wait(0.3)
					r.CFrame = pos
				end
			end)
		end
	end)

	-- FPS Boost: מכבה צללים ואפקטים כבדים אצלך, מעלה FPS בשרתים עמוסים
	local fpsSaved
	btn("FPS Boost", "FPS_BOOST", function(on)
		if on then
			fpsSaved = {shadows = Lighting.GlobalShadows, fx = {}}
			pcall(function() fpsSaved.quality = settings().Rendering.QualityLevel end)
			Lighting.GlobalShadows = false
			pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
			for _, e in ipairs(Lighting:GetChildren()) do
				if e:IsA("PostEffect") and e.Enabled then
					table.insert(fpsSaved.fx, e)
					e.Enabled = false
				end
			end
		elseif fpsSaved then
			Lighting.GlobalShadows = fpsSaved.shadows
			if fpsSaved.quality then pcall(function() settings().Rendering.QualityLevel = fpsSaved.quality end) end
			for _, e in ipairs(fpsSaved.fx) do if e.Parent then e.Enabled = true end end
			fpsSaved = nil
		end
	end)

	-- Player Alerts: הודעה בטרמינל כשמישהו נכנס או יוצא מהשרת
	local pa = {}
	btn("Player Alerts", "PLAYER_ALERT", function(on)
		for _, cn in ipairs(pa) do cn:Disconnect() end
		pa = {}
		if on then
			table.insert(pa, Players.PlayerAdded:Connect(function(p) tprint("+ " .. p.Name .. " joined") end))
			table.insert(pa, Players.PlayerRemoving:Connect(function(p) tprint("- " .. p.Name .. " left") end))
		end
	end)

	-- Infinite Zoom: זום מצלמה בלי הגבלה, עד גוף ראשון ועד מרחק עצום
	btn("Infinite Zoom", "INF_ZOOM", function(on)
		plr.CameraMaxZoomDistance = on and 100000 or 128
		plr.CameraMinZoomDistance = on and 0 or 0.5
	end)
end
UIS.JumpRequest:Connect(function()
	if S.Inf then
		local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
		if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- ===== מטאור: שיגור, נפילה בוערת ונחיתה מפוצצת =====
local meteorDrop
do
	local busyFlag = false
	local FIRE = Color3.fromRGB(255, 120, 20)
	local GOLD = Color3.fromRGB(255, 200, 80)

	local function tw(o, t, props, style, dir)
		TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play()
	end

	local function camShake(hum, power, steps)
		if not hum then return end
		task.spawn(function()
			for i = 1, steps do
				local k = power * (1 - i / steps)
				hum.CameraOffset = Vector3.new((math.random() - 0.5) * k, (math.random() - 0.5) * k, 0)
				task.wait(0.02)
			end
			hum.CameraOffset = Vector3.zero
		end)
	end

	local function newPart(shape, size, cf, color, transp, neon)
		local p = Instance.new("Part", workspace)
		p.Shape, p.Size, p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = shape, size, true, false, false, false
		p.Material, p.Color, p.Transparency, p.CFrame = neon and Enum.Material.Neon or Enum.Material.Slate, color, transp, cf
		return p
	end

	-- חלקי אדמה שנתלשים מהקרקע, עולים באוויר ונופלים חזרה
	local function earthChunks(pos, ownChar)
		local prm = RaycastParams.new()
		prm.FilterDescendantsInstances, prm.FilterType = {ownChar}, Enum.RaycastFilterType.Exclude
		for _ = 1, 52 do
			local ang = math.random() * math.pi * 2
			local rad = 3 + (math.random() ^ 0.85) * 52
			local x, z = pos.X + math.cos(ang) * rad, pos.Z + math.sin(ang) * rad
			local hit = workspace:Raycast(Vector3.new(x, pos.Y + 40, z), Vector3.new(0, -90, 0), prm)
			if hit then
				local col = Color3.fromRGB(95, 75, 55)
				if hit.Instance:IsA("Terrain") then
					col = hit.Instance:GetMaterialColor(hit.Material)
				elseif hit.Instance:IsA("BasePart") then
					col = hit.Instance.Color
				end
				local mat = hit.Material
				if mat == Enum.Material.Water or mat == Enum.Material.Air then mat = Enum.Material.Ground end

				local k = math.clamp(1 - rad / 55, 0, 1) -- קרוב למרכז = גדול וגבוה יותר
				local f = 0.6 + k
				local sz = Vector3.new(math.random(40, 90) / 10 * f, math.random(25, 55) / 10 * f, math.random(40, 90) / 10 * f)
				local chunk = Instance.new("Part", workspace)
				chunk.Anchored, chunk.CanCollide, chunk.CanQuery, chunk.CanTouch = true, false, false, false
				chunk.Size, chunk.Material, chunk.Color = sz, mat, col
				local base = CFrame.new(hit.Position - Vector3.new(0, sz.Y * 0.3, 0)) * CFrame.Angles(0, math.random() * 6, 0)
				chunk.CFrame = base
				Debris:AddItem(chunk, 5)

				local rise = (9 + k * 42) * (0.65 + math.random() * 0.6)
				local tilt = CFrame.Angles(math.rad(math.random(-40, 40)), math.rad(math.random(-60, 60)), math.rad(math.random(-40, 40)))
				task.delay((rad / 55) * 0.3, function()
					if not chunk.Parent then return end
					-- אבק ועשן מהחלקים הגדולים
					if k > 0.35 then
						local dust = Instance.new("ParticleEmitter", chunk)
						dust.Texture = "rbxasset://textures/particles/smoke_main.dds"
						dust.Color, dust.Rate = ColorSequence.new(Color3.fromRGB(120, 100, 80)), 22
						dust.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 9)})
						dust.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 1)})
						dust.Lifetime, dust.Speed = NumberRange.new(0.8, 1.4), NumberRange.new(2, 6)
					end
					tw(chunk, 0.5, {CFrame = (base + Vector3.new(0, rise, 0)) * tilt}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					task.wait(0.65)
					if not chunk.Parent then return end
					local d = chunk:FindFirstChildOfClass("ParticleEmitter")
					if d then d.Enabled = false end
					tw(chunk, 0.8, {CFrame = base * CFrame.Angles(math.rad(math.random(-12, 12)), 0, math.rad(math.random(-12, 12)))}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					task.wait(1.6)
					if chunk.Parent then tw(chunk, 1.2, {Transparency = 1}) end
				end)
			end
		end
	end

	-- סדקי לבה שמתפשטים על הקרקע
	local function lavaCracks(pos)
		for i = 1, 16 do
			local ang = (i / 16) * math.pi * 2 + (math.random() - 0.5) * 0.35
			local len = math.random(30, 70)
			local dir = Vector3.new(math.cos(ang), 0, math.sin(ang))
			local from = pos + Vector3.new(0, 0.3, 0)
			local crack = newPart(Enum.PartType.Block, Vector3.new(math.random(6, 14) / 10, 0.12, 1), CFrame.lookAt(from, from + dir), FIRE, 0.05, true)
			local mid = from + dir * (len / 2)
			tw(crack, 0.35, {Size = Vector3.new(crack.Size.X, 0.12, len), CFrame = CFrame.lookAt(mid, mid + dir)})
			task.delay(1.6, function() if crack.Parent then tw(crack, 2, {Transparency = 1, Color = Color3.fromRGB(120, 20, 10)}) end end)
			Debris:AddItem(crack, 3.8)
		end
	end

	-- הפיצוץ הענק בנקודת הנחיתה
	local function impact(pos, ownChar)
		local hum = ownChar and ownChar:FindFirstChildOfClass("Humanoid")
		local ball, cyl = Enum.PartType.Ball, Enum.PartType.Cylinder
		local flat = CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90))

		-- האדמה עולה + סדקים
		earthChunks(pos, ownChar)
		lavaCracks(pos)

		-- הבזק לבן ענק + כדור אש
		local flash = newPart(ball, Vector3.new(10, 10, 10), CFrame.new(pos), Color3.fromRGB(255, 255, 240), 0, true)
		tw(flash, 0.3, {Size = Vector3.new(70, 70, 70), Transparency = 1})
		Debris:AddItem(flash, 0.35)

		local fireball = newPart(ball, Vector3.new(8, 8, 8), CFrame.new(pos + Vector3.new(0, 4, 0)), FIRE, 0.05, true)
		tw(fireball, 1.0, {Size = Vector3.new(115, 115, 115), Transparency = 1})
		Debris:AddItem(fireball, 1.1)

		-- פיצוץ שני מושהה, שנראה כמו הדף נוסף
		task.delay(0.28, function()
			local second = newPart(ball, Vector3.new(12, 12, 12), CFrame.new(pos + Vector3.new(0, 14, 0)), GOLD, 0.1, true)
			tw(second, 0.9, {Size = Vector3.new(95, 95, 95), Transparency = 1})
			Debris:AddItem(second, 1)
			local r2 = newPart(cyl, Vector3.new(0.6, 10, 10), flat + Vector3.new(0, 0.5, 0), Color3.fromRGB(255, 230, 170), 0.2, true)
			tw(r2, 0.9, {Size = Vector3.new(0.6, 230, 230), Transparency = 1})
			Debris:AddItem(r2, 1)
		end)

		-- עמוד אש ענק + כובע פטרייה
		local pillar = newPart(cyl, Vector3.new(14, 12, 12), CFrame.new(pos + Vector3.new(0, 7, 0)) * CFrame.Angles(0, 0, math.rad(90)), GOLD, 0.1, true)
		tw(pillar, 1.0, {Size = Vector3.new(150, 22, 22), Transparency = 1})
		tw(pillar, 1.0, {CFrame = CFrame.new(pos + Vector3.new(0, 70, 0)) * CFrame.Angles(0, 0, math.rad(90))})
		Debris:AddItem(pillar, 1.1)

		local cap = newPart(ball, Vector3.new(18, 8, 18), CFrame.new(pos + Vector3.new(0, 40, 0)), FIRE, 0.15, true)
		tw(cap, 1.5, {Size = Vector3.new(105, 34, 105), Transparency = 1})
		tw(cap, 1.5, {CFrame = CFrame.new(pos + Vector3.new(0, 105, 0))})
		Debris:AddItem(cap, 1.6)

		-- טבעות הדף על הקרקע
		for i, col in ipairs({FIRE, Color3.fromRGB(255, 240, 200), Color3.fromRGB(255, 90, 30)}) do
			local ring = newPart(cyl, Vector3.new(0.7, 8, 8), flat + Vector3.new(0, 0.5, 0), col, 0.15, true)
			tw(ring, 0.55 + i * 0.2, {Size = Vector3.new(0.7, 260 - i * 45, 260 - i * 45), Transparency = 1})
			Debris:AddItem(ring, 1.1)
		end

		-- מכתש שרוף
		local scorch = newPart(cyl, Vector3.new(0.15, 6, 6), flat + Vector3.new(0, 0.12, 0), Color3.fromRGB(15, 12, 10), 0.15, false)
		tw(scorch, 0.3, {Size = Vector3.new(0.15, 48, 48)})
		task.delay(3.5, function() if scorch.Parent then tw(scorch, 2.5, {Transparency = 1}) end end)
		Debris:AddItem(scorch, 6.2)
		local ember = newPart(cyl, Vector3.new(0.2, 6, 6), flat + Vector3.new(0, 0.16, 0), FIRE, 0.25, true)
		tw(ember, 0.35, {Size = Vector3.new(0.2, 34, 34)})
		task.delay(0.5, function() if ember.Parent then tw(ember, 2.5, {Transparency = 1}) end end)
		Debris:AddItem(ember, 3.2)

		-- אור + ניצוצות + עשן
		local core = newPart(ball, Vector3.new(1, 1, 1), CFrame.new(pos + Vector3.new(0, 3, 0)), FIRE, 1, true)
		Debris:AddItem(core, 4)
		local light = Instance.new("PointLight", core)
		light.Color, light.Brightness, light.Range = FIRE, 35, 120
		tw(light, 1.8, {Brightness = 0})

		local sparks = Instance.new("ParticleEmitter", core)
		sparks.Color, sparks.LightEmission, sparks.Rate = ColorSequence.new(GOLD, FIRE), 1, 0
		sparks.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6), NumberSequenceKeypoint.new(1, 0)})
		sparks.Lifetime, sparks.Speed, sparks.SpreadAngle, sparks.Drag = NumberRange.new(0.9, 1.8), NumberRange.new(70, 170), Vector2.new(180, 180), 2
		sparks:Emit(220)

		local smoke = Instance.new("ParticleEmitter", core)
		smoke.Texture = "rbxasset://textures/particles/smoke_main.dds"
		smoke.Color, smoke.Rate = ColorSequence.new(Color3.fromRGB(65, 55, 50)), 0
		smoke.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 10), NumberSequenceKeypoint.new(1, 36)})
		smoke.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1)})
		smoke.Lifetime, smoke.Speed, smoke.SpreadAngle, smoke.Drag = NumberRange.new(2.2, 3.8), NumberRange.new(20, 55), Vector2.new(180, 180), 3
		smoke:Emit(80)

		-- סלעים בוערים שעפים
		for _ = 1, 26 do
			local sz = math.random(10, 45) / 10
			local rock = Instance.new("Part", workspace)
			rock.Size, rock.Material, rock.Color = Vector3.new(sz, sz, sz), Enum.Material.Slate, Color3.fromRGB(math.random(40, 70), math.random(35, 55), math.random(30, 45))
			rock.CanTouch, rock.CanQuery = false, false
			rock.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6)
			local ang = math.random() * math.pi * 2
			rock.AssemblyLinearVelocity = Vector3.new(math.cos(ang) * math.random(30, 90), math.random(60, 130), math.sin(ang) * math.random(30, 90))
			rock.AssemblyAngularVelocity = Vector3.new(math.random(-12, 12), math.random(-12, 12), math.random(-12, 12))
			local fr = Instance.new("Fire", rock)
			fr.Size, fr.Heat, fr.Color, fr.SecondaryColor = 4, 4, FIRE, Color3.fromRGB(255, 220, 120)
			task.delay(2.6, function() if rock.Parent then tw(rock, 1, {Transparency = 1}) end end)
			Debris:AddItem(rock, 3.8)
		end

		-- דחיפת חפצים לא מעוגנים (לא כולל הדמות שלך)
		for _, obj in ipairs(workspace:GetPartBoundsInRadius(pos, 90)) do
			if not obj.Anchored and not obj:IsDescendantOf(ownChar) then
				local dir = obj.Position - pos
				if dir.Magnitude > 0.1 then
					obj.AssemblyLinearVelocity = dir.Unit * 140 + Vector3.new(0, 75, 0)
				end
			end
		end

		-- הבזק מסך ורעידת מצלמה חזקה ועוד אחת קטנה אחרי
		screenFlash(Color3.fromRGB(255, 215, 150), 0.2, 0.9)
		camShake(hum, 3.4, 48)
		task.delay(1.0, function() camShake(hum, 1.0, 20) end)
	end

	meteorDrop = function(r, c, h)
		if busyFlag then return end
		busyFlag = true

		local prm = RaycastParams.new()
		prm.FilterDescendantsInstances, prm.FilterType = {c}, Enum.RaycastFilterType.Exclude

		-- סימון מקום הנחיתה על הקרקע (טבעת שמתכווצת)
		local fx = {}
		local below = workspace:Raycast(r.Position, Vector3.new(0, -2000, 0), prm)
		if below then
			local g = below.Position
			local zone = newPart(Enum.PartType.Cylinder, Vector3.new(0.2, 14, 14), CFrame.new(g + Vector3.new(0, 0.2, 0)) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 40, 30), 0.55, true)
			local ring = newPart(Enum.PartType.Cylinder, Vector3.new(0.3, 46, 46), CFrame.new(g + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 0, math.rad(90)), FIRE, 0.15, true)
			tw(ring, 1.1, {Size = Vector3.new(0.3, 14, 14)}, Enum.EasingStyle.Linear)
			table.insert(fx, zone) table.insert(fx, ring)
		end

		-- שיגור למעלה
		r.CFrame = r.CFrame + Vector3.new(0, 140, 0)
		r.AssemblyLinearVelocity = Vector3.zero

		-- הילת מטאור בוערת סביב הדמות
		local hl = Instance.new("Highlight", c)
		hl.Name, hl.FillColor, hl.OutlineColor, hl.FillTransparency, hl.OutlineTransparency = "DevMeteorFx", FIRE, GOLD, 0.35, 0
		table.insert(fx, hl)

		local flames = Instance.new("ParticleEmitter", r)
		flames.Color, flames.LightEmission, flames.Rate = ColorSequence.new(GOLD, Color3.fromRGB(255, 60, 20)), 1, 220
		flames.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(1, 0)})
		flames.Lifetime, flames.Speed, flames.SpreadAngle = NumberRange.new(0.4, 0.7), NumberRange.new(4, 12), Vector2.new(25, 25)
		flames.EmissionDirection = Enum.NormalId.Top
		table.insert(fx, flames)

		local glow = Instance.new("PointLight", r)
		glow.Color, glow.Brightness, glow.Range = FIRE, 8, 35
		table.insert(fx, glow)

		local a0, a1 = Instance.new("Attachment", r), Instance.new("Attachment", r)
		a0.Position, a1.Position = Vector3.new(0, 2.5, 0), Vector3.new(0, -2.5, 0)
		local trail = Instance.new("Trail", r)
		trail.Attachment0, trail.Attachment1, trail.Lifetime, trail.LightEmission = a0, a1, 0.7, 1
		trail.Color = ColorSequence.new(GOLD, Color3.fromRGB(255, 50, 20))
		trail.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1)})
		table.insert(fx, a0) table.insert(fx, a1) table.insert(fx, trail)

		local oldFov = cam.FieldOfView
		tw(cam, 0.5, {FieldOfView = 95})

		task.spawn(function()
			local landedAt
			local ok = pcall(function()
				camShake(h, 0.6, 8)
				task.wait(0.15)
				r.AssemblyLinearVelocity = Vector3.new(0, -180, 0)
				local t0 = tick()
				while tick() - t0 < 5 and r.Parent do
					RunService.Heartbeat:Wait()
					local down = workspace:Raycast(r.Position, Vector3.new(0, -6, 0), prm)
					if down then landedAt = down.Position break end
					if r.AssemblyLinearVelocity.Y > -150 then
						r.AssemblyLinearVelocity = Vector3.new(0, -180, 0)
					end
					h.CameraOffset = Vector3.new((math.random() - 0.5) * 0.5, (math.random() - 0.5) * 0.5, 0)
				end
				h.CameraOffset = Vector3.zero
				if landedAt then
					r.AssemblyLinearVelocity = Vector3.new(0, -30, 0)
					impact(landedAt, c)
				end
			end)
			for _, o in ipairs(fx) do pcall(function() o:Destroy() end) end
			pcall(tw, cam, 0.8, {FieldOfView = oldFov})
			busyFlag = false
		end)
	end
end

orbitActive, magnetActive, flipping = false, false, false
slideVel = Vector3.zero

UIS.InputBegan:Connect(function(inp, gp)
	if gp or busy then return end
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")
	local hd = c and c:FindFirstChild("Head")
	if not r or not h then return end

	if inp.KeyCode == Enum.KeyCode.LeftControl then
		r.AssemblyLinearVelocity = Vector3.zero
		slideVel = Vector3.zero

	elseif S.TP and inp.UserInputType == Enum.UserInputType.MouseButton1 then
		local mp = UIS:GetMouseLocation()
		local ray = cam:ViewportPointToRay(mp.X, mp.Y)
		local prm = RaycastParams.new() prm.FilterDescendantsInstances, prm.FilterType = {c}, Enum.RaycastFilterType.Exclude
		local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, prm)
		if res then r.CFrame = CFrame.new(res.Position + Vector3.new(0, 3.5, 0)) end

	elseif S.Magnet and inp.KeyCode == Enum.KeyCode.M then
		magnetActive = not magnetActive

	elseif S.AirFreeze and inp.KeyCode == Enum.KeyCode.Z then
		r.Anchored = not r.Anchored

	elseif S.Slam and inp.KeyCode == Enum.KeyCode.B then
		r.AssemblyLinearVelocity = Vector3.new(0, 85, 0)
		task.delay(0.25, function()
			if r then r.AssemblyLinearVelocity = Vector3.new(0, -170, 0) end
		end)
		task.delay(0.55, function()
			if not r then return end
			local wave = Instance.new("Part", workspace)
			wave.Shape, wave.Size, wave.Anchored, wave.CanCollide = Enum.PartType.Ball, Vector3.new(2,2,2), true, false
			wave.Material, wave.Color, wave.Transparency, wave.Position = Enum.Material.Neon, THEME, 0.25, r.Position - Vector3.new(0, 2.5, 0)
			TweenService:Create(wave, TweenInfo.new(0.45), {Size = Vector3.new(45, 6, 45), Transparency = 1}):Play()
			Debris:AddItem(wave, 0.5)
		end)

	elseif S.Rocket and inp.KeyCode == Enum.KeyCode.T then
		r.AssemblyLinearVelocity = (cam.CFrame.LookVector * 140) + Vector3.new(0, 100, 0)

	elseif S.Dash and inp.KeyCode == Enum.KeyCode.Q then
		local ghost = Instance.new("Part", workspace)
		ghost.Size, ghost.Anchored, ghost.CanCollide = Vector3.new(2, 4.5, 1), true, false
		ghost.Material, ghost.Color, ghost.Transparency, ghost.CFrame = Enum.Material.Neon, THEME, 0.5, r.CFrame
		TweenService:Create(ghost, TweenInfo.new(0.35), {Transparency = 1}):Play()
		Debris:AddItem(ghost, 0.4)
		r.CFrame = r.CFrame * CFrame.new(0, 0, -28)

	elseif S.Laser and inp.KeyCode == Enum.KeyCode.R and hd then
		local target = mouse.Hit.Position
		local dist = (target - hd.Position).Magnitude
		local beam = Instance.new("Part", workspace)
		beam.Size = Vector3.new(0.35, 0.35, dist)
		beam.Anchored, beam.CanCollide, beam.Material = true, false, Enum.Material.Neon
		beam.Color = Color3.fromRGB(90, 200, 255)
		beam.CFrame = CFrame.lookAt(hd.Position, target) * CFrame.new(0, 0, -dist / 2)
		TweenService:Create(beam, TweenInfo.new(0.25), {Transparency = 1, Size = Vector3.new(0.05, 0.05, dist)}):Play()
		Debris:AddItem(beam, 0.3)

	elseif S.Clone and inp.KeyCode == Enum.KeyCode.C then
		c.Archivable = true
		local decoy = c:Clone()
		for _, p in ipairs(decoy:GetDescendants()) do
			if p:IsA("BasePart") then
				p.Anchored, p.CanCollide, p.Material = true, false, Enum.Material.ForceField
				p.Color = THEME
			elseif p:IsA("Script") or p:IsA("LocalScript") then p:Destroy() end
		end
		decoy.Parent = workspace
		Debris:AddItem(decoy, 5)

	elseif S.Flip and inp.KeyCode == Enum.KeyCode.V and not flipping then
		flipping = true
		h.PlatformStand = true
		r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, 55, r.AssemblyLinearVelocity.Z)
		task.spawn(function()
			for i = 1, 18 do
				if r then r.CFrame = r.CFrame * CFrame.Angles(math.rad(-20), 0, 0) end
				task.wait(0.02)
			end
			if h and not S.Fly then h.PlatformStand = false end
			flipping = false
		end)

	elseif S.Meteor and inp.KeyCode == Enum.KeyCode.X then
		meteorDrop(r, c, h)

	elseif S.Blast and inp.KeyCode == Enum.KeyCode.N then
		blueBlast(r.Position, c)

	elseif S.Lightning and inp.KeyCode == Enum.KeyCode.L then
		lightningStrike(mouse.Hit.Position, c)

	elseif S.BlackHole and inp.KeyCode == Enum.KeyCode.H then
		if holeObj then destroyHole() else spawnHole(mouse.Hit.Position + Vector3.new(0, 8, 0)) end

	elseif S.Radar and inp.KeyCode == Enum.KeyCode.K then
		radarScan(r)

	elseif S.Orbit and inp.KeyCode == Enum.KeyCode.G then
		orbitActive = not orbitActive
	end
end)

RunService.RenderStepped:Connect(function()
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	if shield and r then shield.CFrame = r.CFrame end
	if airFloor and r then airFloor.CFrame = CFrame.new(r.Position.X, r.Position.Y - 3.25, r.Position.Z) end

	local col = Color3.fromHSV((tick() * 0.25) % 1, 0.9, 1)
	if S.RGB then
		st.Color, title.TextColor3 = col, col
	end
	if S.Trail and r and r:FindFirstChild("DevTrail") then
		r.DevTrail.Color = ColorSequence.new(col)
	end

	if S.Orbit and orbitActive and r then
		local nearest, dist = nil, 80
		for _, m in ipairs(workspace:GetDescendants()) do
			if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") and m ~= c then
				local tr = m:FindFirstChild("HumanoidRootPart")
				if tr and (tr.Position - r.Position).Magnitude < dist then
					nearest, dist = tr, (tr.Position - r.Position).Magnitude
				end
			end
		end
		if nearest then
			local ang = tick() * 14
			r.CFrame = CFrame.new(nearest.Position + Vector3.new(math.cos(ang)*6, 1, math.sin(ang)*6), nearest.Position)
		end
	end
end)

RunService.Heartbeat:Connect(function()
	local c = plr.Character if not c then return end
	local r = c:FindFirstChild("HumanoidRootPart")
	local h = c:FindFirstChildOfClass("Humanoid")

	if S.Magnet and magnetActive and r then
		for _, obj in ipairs(workspace:GetPartBoundsInRadius(r.Position, 35)) do
			if not obj.Anchored and not obj:IsDescendantOf(c) then
				local targetPos = r.Position + Vector3.new(math.cos(tick()*5)*8, 3, math.sin(tick()*5)*8)
				obj.AssemblyLinearVelocity = (targetPos - obj.Position) * 8
			end
		end
	end

	if S.Ice and r and h then
		if h.MoveDirection.Magnitude > 0 then
			slideVel = slideVel:Lerp(h.MoveDirection * 65, 0.08)
		else
			slideVel = slideVel:Lerp(Vector3.zero, 0.02)
		end
		if slideVel.Magnitude > 1 then
			r.AssemblyLinearVelocity = Vector3.new(slideVel.X, r.AssemblyLinearVelocity.Y, slideVel.Z)
		end
	else
		slideVel = Vector3.zero
	end

	if S.Bhop and r and h and UIS:IsKeyDown(Enum.KeyCode.Space) then
		if h.FloorMaterial ~= Enum.Material.Air then
			h:ChangeState(Enum.HumanoidStateType.Jumping)
			if h.MoveDirection.Magnitude > 0 then
				r.AssemblyLinearVelocity = Vector3.new(h.MoveDirection.X * 60, 52, h.MoveDirection.Z * 60)
			end
		end
	end

	if S.UpsideDown and h then
		h.HipHeight = 2.5
		local lower = c:FindFirstChild("LowerTorso")
		local root15 = lower and lower:FindFirstChild("Root")
		if root15 then
			root15.Transform = CFrame.new(0, 1.5, 0) * CFrame.Angles(0, 0, math.rad(180))
		end
	end

	if S.Glitch and r and h and h.MoveDirection.Magnitude > 0 then
		r.CFrame = r.CFrame * CFrame.new(math.random(-2, 2), 0, math.random(-1, 1))
	end

	if S.Spider and r and h then
		local prm = RaycastParams.new() prm.FilterDescendantsInstances, prm.FilterType = {c}, Enum.RaycastFilterType.Exclude
		local hitWall = workspace:Raycast(r.Position, r.CFrame.LookVector * 2.5, prm)
		if hitWall and UIS:IsKeyDown(Enum.KeyCode.W) then
			r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, 38, r.AssemblyLinearVelocity.Z)
		end
	end

	if S.Fly and bg and bv then
		local mv = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then mv += cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then mv -= cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then mv -= cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then mv += cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then mv += Vector3.new(0, 1, 0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then mv -= Vector3.new(0, 1, 0) end
		if flyPlain then
			bg.CFrame, bv.Velocity = cam.CFrame, mv.Magnitude > 0 and (mv.Unit * cfg.fly) or Vector3.zero
		else
		local moving = mv.Magnitude > 0
		flyTilt = flyTilt + ((moving and 1 or 0) - flyTilt) * 0.12

		-- עומד זקוף כשלא זזים, ושוכב קדימה בתנוחת סופרמן כשטסים
		local flat = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
		flat = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(0, 0, -1)
		local dirV = moving and mv.Unit or flat
		local upv = math.abs(dirV.Y) > 0.99 and -flat or Vector3.yAxis
		local upright = CFrame.lookAt(Vector3.zero, flat)
		local pitched = CFrame.lookAt(Vector3.zero, dirV, upv) * CFrame.Angles(math.rad(-80), 0, 0)
		bg.CFrame = upright:Lerp(pitched, flyTilt)

		-- ריחוף עדין באוויר כשעומדים במקום
		bv.Velocity = moving and (mv.Unit * cfg.fly) or Vector3.new(0, math.sin(tick() * 2) * 2, 0)

		updateWings(tick(), moving)
		if flyFx and flyFx.wind then flyFx.wind.Rate = moving and 70 or 0 end
		end
	end

	if not busy and h then
		if S.Spd then h.WalkSpeed = cfg.speed end
		if S.Jmp then h.UseJumpPower, h.JumpPower = true, cfg.jump end
		if S.God then h.Health = h.MaxHealth end
	end
end)

-- לולאות של הפיצ'רים החדשים
RunService.RenderStepped:Connect(function(dt)
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local hd = c and c:FindFirstChild("Head")

	if rainFrame.Visible then
		local vh = gui.AbsoluteSize.Y
		for _, col in ipairs(rainCols) do
			col.y += col.spd * dt
			if col.y > vh then col.y, col.spd = -400, math.random(150, 420) end
			col.lbl.Position = UDim2.new(col.x, 0, 0, col.y)
			col.t += dt
			if col.t > 0.08 then
				col.t = 0
				local s = {}
				for k = 1, 25 do s[k] = rglyph() end
				col.lbl.Text = table.concat(s, "\n")
			end
		end
	end

	if S.DataOrbit and r then
		local t = tick()
		for i, cb in ipairs(cubes) do
			local a = t * 2.5 + i * (math.pi * 2 / #cubes)
			local pos = r.Position + Vector3.new(math.cos(a) * 4.5, math.sin(t * 2 + i) * 1.2 + 0.5, math.sin(a) * 4.5)
			cb.CFrame = CFrame.new(pos) * CFrame.Angles(t, t * 1.3, 0)
		end
	end

	if haloObj and haloObj.Parent and hd then
		haloObj.CFrame = hd.CFrame * CFrame.new(0, 1.4, 0) * CFrame.Angles(math.sin(tick() * 2) * 0.15, tick() * 3, math.rad(90))
	end

	if holeObj and holePos and holeObj.ring and holeObj.ring.Parent then
		holeObj.ring.CFrame = CFrame.new(holePos) * CFrame.Angles(math.sin(tick()) * 0.3, tick() * 5, math.rad(90))
	end
end)

RunService.Heartbeat:Connect(function(dt)
	local c = plr.Character
	local r = c and c:FindFirstChild("HumanoidRootPart")
	local h = c and c:FindFirstChildOfClass("Humanoid")

	if holeObj and holePos then
		for _, obj in ipairs(workspace:GetPartBoundsInRadius(holePos, 70)) do
			if not obj.Anchored and not (c and obj:IsDescendantOf(c)) then
				local dir = holePos - obj.Position
				if dir.Magnitude > 0.5 then
					local swirl = Vector3.new(-dir.Z, 0, dir.X)
					swirl = swirl.Magnitude > 0.1 and swirl.Unit * 30 or Vector3.zero
					obj.AssemblyLinearVelocity = dir.Unit * 75 + swirl
				end
			end
		end
	end

	if S.Steps and r and h and h.MoveDirection.Magnitude > 0 and h.FloorMaterial ~= Enum.Material.Air and tick() - lastStep > 0.1 then
		lastStep = tick()
		local pad = Instance.new("Part", workspace)
		pad.Size, pad.Anchored, pad.CanCollide, pad.CanQuery = Vector3.new(2.4, 0.2, 2.4), true, false, false
		pad.Material, pad.Color, pad.Transparency = Enum.Material.Neon, THEME, 0.2
		pad.Position = r.Position - Vector3.new(0, h.HipHeight + r.Size.Y / 2 - 0.1, 0)
		TweenService:Create(pad, TweenInfo.new(0.8), {Transparency = 1, Size = Vector3.new(0.3, 0.2, 0.3)}):Play()
		Debris:AddItem(pad, 0.85)
	end

end)

RunService.Stepped:Connect(function()
	if S.Noc and plr.Character then
		for _, p in ipairs(plr.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
	end
end)

-- show the first page, and shrink automatically on small screens
refreshPages()
task.defer(function()
	local v = cam.ViewportSize
	if v.X > 1 and v.Y > 1 then
		local fit = math.min(1, (v.X - 30) / 660, (v.Y - 30) / 430)
		UI.setScale(fit)
		for _, u in ipairs(UI.others) do u.Scale = math.max(fit, 0.5) end
	end
end)
-- לחיצה על E מדליקה / מכבה את Fly 1
-- לחיצה על E מדליקה / מכבה את Fly 1
do
	local UserInput = game:GetService("UserInputService")
	local eFlyDisabled = false

	UserInput.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed or eFlyDisabled then return end
		if input.KeyCode ~= Enum.KeyCode.E then return end
		if toggles["FREECAM"] and toggles["FREECAM"].get() then return end

		local fly = toggles["FLY_1"]
		if fly then fly.set(not fly.get()) end
	end)

	game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function()
		if toggles["FLY_1"] then toggles["FLY_1"].set(false) end
	end)

	-- כשהכפתור דלוק, E לא מפעיל תעופה ואפשר להשתמש בו במשחק
	btn("Disable E Fly", "NO_E_FLY", function(on)
		eFlyDisabled = on
		if on and toggles["FLY_1"] then toggles["FLY_1"].set(false) end
	end)
	refreshPages()
end
-- לחיצה על F מפעילה / עוצרת אנימציה ושיר
do
	local UserInput = game:GetService("UserInputService")
	local SoundService = game:GetService("SoundService")
	local player = game:GetService("Players").LocalPlayer

	local ANIM_ID = "rbxassetid://70835615703355"
	local SOUND_ID ="rbxassetid://97102028311727" -- להחליף את ה-0 במזהה השמע של השיר

	local active = false
	local track = nil
	local sound = Instance.new("Sound")
	sound.Name = "RandyDance"
	sound.SoundId = SOUND_ID
	sound.Volume = 1
	sound.Looped = true
	sound.Parent = SoundService

	local function loadTrack()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum then return nil end
		local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)

		local anim = Instance.new("Animation")
		anim.AnimationId = ANIM_ID

		-- אם המספר הוא של Emote מהחנות, מוציאים ממנו את האנימציה עצמה
		pcall(function()
			local obj = game:GetObjects(ANIM_ID)[1]
			if obj and obj:IsA("Animation") then anim.AnimationId = obj.AnimationId end
		end)

		local ok, result = pcall(function() return animator:LoadAnimation(anim) end)
		if not ok then
			warn("האנימציה לא נטענה: " .. tostring(result))
			return nil
		end
		result.Priority = Enum.AnimationPriority.Action4
		result.Looped = true
		return result
	end

	local function stop()
		active = false
		sound:Stop()
		if track then track:Stop() end
	end

	UserInput.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed or input.KeyCode ~= Enum.KeyCode.F then return end

		if active then
			stop()
			return
		end

		active = true
		sound:Play()
		track = track or loadTrack()
		if track then track:Play() end
	end)

	player.CharacterAdded:Connect(function()
		stop()
		track = nil
	end)
end
-- ===== חלון להרצת אנימציה ושיר לפי ID =====
do
	local player = game:GetService("Players").LocalPlayer
	local SoundService = game:GetService("SoundService")
	local track = nil
	local runId = 0

	-- השמע נוצר פעם אחת מראש, כמו בקוד של F
	local sound = Instance.new("Sound")
	sound.Name = "CustomSong"
	sound.SoundId = "rbxassetid://118833491223725"
	sound.Volume, sound.Looped = 1, true
	sound.Parent = SoundService

	local win = Instance.new("Frame", gui)
	win.Size, win.Position, win.AnchorPoint = UDim2.new(0, 280, 0, 200), UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5)
	win.Visible, win.Active, win.Draggable = false, true, true

	local function make(class, x, y, w, h, text)
		local o = Instance.new(class, win)
		o.Position, o.Size = UDim2.new(0, x, 0, y), UDim2.new(0, w, 0, h)
		o.Text, o.TextSize = text, 14
		return o
	end

	make("TextLabel", 0, 0, 250, 30, "Animation + Music")
	local closeBtn = make("TextButton", 250, 0, 30, 30, "X")
	local animBox = make("TextBox", 10, 40, 260, 30, "70835615703355")
	animBox.PlaceholderText, animBox.ClearTextOnFocus = "Animation ID", false
	local soundBox = make("TextBox", 10, 78, 260, 30, "97102028311727")
	soundBox.PlaceholderText, soundBox.ClearTextOnFocus = "Song ID", false
	local playBtn = make("TextButton", 10, 118, 125, 34, "Play")
	local stopBtn = make("TextButton", 145, 118, 125, 34, "Stop")
	local status = make("TextLabel", 10, 160, 260, 30, "")
	status.TextWrapped, status.TextSize = true, 12

	UI.skin(win)
	UI.addScale(win)

	local function stop()
		runId += 1
		sound:Stop()
		if track then track:Stop() track = nil end
	end

	local function play()
		stop()
		local myRun = runId
		local animNum = animBox.Text:match("%d+")
		local soundNum = soundBox.Text:match("%d+")

		-- קודם השיר, כדי שלא יחכה לטעינת האנימציה
		if soundNum then
			local id = "rbxassetid://" .. soundNum
			if sound.SoundId ~= id then sound.SoundId = id end
			sound:Play()
		end
		status.Text = "Playing"

		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not animNum or not hum then return end
		local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
		local anim = Instance.new("Animation")
		anim.AnimationId = "rbxassetid://" .. animNum
		pcall(function()
			local obj = game:GetObjects("rbxassetid://" .. animNum)[1]
			if obj and obj:IsA("Animation") then anim.AnimationId = obj.AnimationId end
		end)
		if myRun ~= runId then return end
		local ok, result = pcall(function() return animator:LoadAnimation(anim) end)
		if not ok then status.Text = "Animation failed (press F9)" return end
		track = result
		track.Priority, track.Looped = Enum.AnimationPriority.Action4, true
		track:Play()
	end

	playBtn.MouseButton1Click:Connect(play)
	stopBtn.MouseButton1Click:Connect(function() stop() status.Text = "Stopped" end)
	closeBtn.MouseButton1Click:Connect(function() toggles["CUSTOM_ANIM"].set(false) end)
	player.CharacterAdded:Connect(function() stop() status.Text = "" end)

	btn("Custom Anim + Music", "CUSTOM_ANIM", function(on)
		win.Visible = on
		if not on then stop() status.Text = "" end
	end)
	refreshPages()
end
-- ===== Sans Mode =====
do
	local player = game:GetService("Players").LocalPlayer
	local enabled, lastDodge, textId = false, 0, 0
	local healthConn, clickConn = nil, nil

	local music = Instance.new("Sound")
	music.Name = "SansMusic"
	music.SoundId = "rbxassetid://126935255549249" -- Megalovania (רמיקס)
	music.Volume, music.Looped = 1, true
	music.Parent = game:GetService("SoundService")

	-- תיבת טקסט בסגנון Undertale
	local box = Instance.new("TextLabel", gui)
	box.Size, box.Position, box.AnchorPoint = UDim2.new(0, 460, 0, 70), UDim2.new(0.5, 0, 0, 90), Vector2.new(0.5, 0)
	box.BackgroundColor3, box.TextColor3 = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
	box.Font, box.TextSize, box.Text, box.Visible = Enum.Font.Arcade, 22, "", false
	box.TextWrapped = true
	local border = Instance.new("UIStroke", box)
	border.Color, border.Thickness = Color3.new(1, 1, 1), 4
	border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local function say()
		textId += 1
		local my = textId
		local line = "* you're gonna have a bad time."
		box.Visible = true
		task.spawn(function()
			for i = 1, #line do
				if my ~= textId then return end
				box.Text = line:sub(1, i)
				task.wait(0.05)
			end
			task.wait(3)
			if my == textId then box.Visible = false end
		end)
	end

	local function dodge()
		if not enabled or tick() - lastDodge < 0.15 then return end
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		lastDodge = tick()

		local side = math.random(2) == 1 and 1 or -1
		local distance = 3.5 + math.random() * 11.5 -- בין 3.5 ל-15
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = {char}

		-- אם יש קיר בצד הזה, קופצים לצד השני
		local dir = root.CFrame.RightVector * side
		if workspace:Raycast(root.Position, dir * distance, params) then
			dir = -dir
			local hit = workspace:Raycast(root.Position, dir * distance, params)
			if hit then distance = math.max(hit.Distance - 2, 0) end
		end
		root.CFrame += dir * distance
	end

	local function watch(char)
		if healthConn then healthConn:Disconnect() end
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end
		local last = hum.Health
		healthConn = hum.HealthChanged:Connect(function(health)
			if health < last then dodge() end
			last = health
		end)
	end

	player.CharacterAdded:Connect(function(char)
		if enabled then watch(char) end
	end)

	btn("Sans Mode", "SANS_MODE", function(on)
		enabled = on
		if clickConn then clickConn:Disconnect() clickConn = nil end
		if on then
			music:Play()
			say()
			if player.Character then task.spawn(watch, player.Character) end
			-- לחיצה שלך על הדמות, לבדיקה
			local mouse = player:GetMouse()
			clickConn = mouse.Button1Down:Connect(function()
				local target = mouse.Target
				if target and player.Character and target:IsDescendantOf(player.Character) then dodge() end
			end)
		else
			music:Stop()
			textId += 1
			box.Visible = false
			if healthConn then healthConn:Disconnect() healthConn = nil end
		end
	end)
	refreshPages()
end
-- ===== Auto Heal: ריפוי כשהחיים מתחת ל-20 =====
do
	local player = game:GetService("Players").LocalPlayer
	local conn = nil
	local lastUse = 0
	local NAMES = {"med", "heal", "bandage", "potion", "health", "kit"}

	local function findHealTool()
		for _, place in ipairs({player.Character, player:FindFirstChild("Backpack")}) do
			for _, tool in ipairs(place:GetChildren()) do
				if tool:IsA("Tool") then
					local name = tool.Name:lower()
					for _, word in ipairs(NAMES) do
						if name:find(word, 1, true) then return tool end
					end
				end
			end
		end
	end

	btn("Auto Heal", "AUTO_HEAL", function(on)
		if conn then conn:Disconnect() conn = nil end
		if not on then return end

		conn = game:GetService("RunService").Heartbeat:Connect(function()
			local char = player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if not hum or hum.Health <= 0 or hum.Health >= 20 then return end
			if tick() - lastUse < 1.5 then return end
			lastUse = tick()

			local tool = findHealTool()
			if tool then
				-- משתמש בערכת ריפוי מהתיק
				hum:EquipTool(tool)
				task.delay(0.2, function()
					if tool.Parent == char then tool:Activate() end
				end)
			else
				hum.Health = hum.MaxHealth
			end
		end)
	end)
	refreshPages()
end

-- ===== כפתור "אנימציות": חלון עם כפתור לכל זוג אנימציה + שיר מתוך DANCES (בראש הסקריפט) =====
do
	local player = game:GetService("Players").LocalPlayer
	local SoundService = game:GetService("SoundService")
	local buttons, sounds, tracks = {}, {}, {}
	local current, runId = nil, 0

	local win = Instance.new("Frame", gui)
	win.Size, win.Position, win.AnchorPoint = UDim2.new(0, 300, 0, 320), UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5)
	win.Visible, win.Active, win.Draggable = false, true, true

	local function make(class, x, y, w, h, text)
		local o = Instance.new(class, win)
		o.Position, o.Size = UDim2.new(0, x, 0, y), UDim2.new(0, w, 0, h)
		o.Text, o.TextSize = text, 14
		return o
	end
	make("TextLabel", 0, 0, 270, 30, "Animations")
	local closeBtn = make("TextButton", 270, 0, 30, 30, "X")
	local status = make("TextLabel", 10, 250, 280, 24, "")
	status.TextSize = 12
	local stopBtn = make("TextButton", 10, 280, 280, 30, "Stop")

	local scroll = Instance.new("ScrollingFrame", win)
	scroll.Size, scroll.Position = UDim2.new(0, 280, 0, 204), UDim2.new(0, 10, 0, 40)
	scroll.BackgroundTransparency, scroll.BorderSizePixel, scroll.ScrollBarThickness = 1, 0, 6
	scroll.CanvasSize, scroll.AutomaticCanvasSize = UDim2.new(0, 0, 0, 0), Enum.AutomaticSize.Y
	local pad = Instance.new("UIPadding", scroll)
	pad.PaddingLeft, pad.PaddingTop = UDim.new(0, 2), UDim.new(0, 2)
	local layout = Instance.new("UIListLayout", scroll)
	layout.Padding, layout.SortOrder = UDim.new(0, 6), Enum.SortOrder.LayoutOrder

	-- מחזיר את המספר מתוך ה-ID, או nil אם המקום ריק
	local function cleanId(v)
		local id = v ~= nil and tostring(v):match("%d+")
		if not id or id == "0" then return nil end
		return id
	end

	local function stop()
		runId += 1
		if current then
			if sounds[current] then sounds[current]:Stop() end
			if tracks[current] then tracks[current]:Stop() end
			UI.paint(buttons[current], false)
			current = nil
		end
		status.Text = ""
	end

	local function play(i, animId, name)
		stop()
		local myRun = runId
		current = i
		UI.paint(buttons[i], true)
		status.Text = "Playing: " .. name

		-- קודם השיר, כדי שלא יחכה לטעינת האנימציה
		local sound = sounds[i]
		if sound then sound.TimePosition = 0 sound:Play() end

		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if animId and hum then
			if not tracks[i] then
				local anim = Instance.new("Animation")
				anim.AnimationId = "rbxassetid://" .. animId
				-- אם המספר הוא של Emote מהחנות, מוציאים ממנו את האנימציה עצמה
				pcall(function()
					local obj = game:GetObjects("rbxassetid://" .. animId)[1]
					if obj and obj:IsA("Animation") then anim.AnimationId = obj.AnimationId end
				end)
				if myRun ~= runId then return end -- בזמן הטעינה נלחץ כפתור אחר
				local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
				local ok, result = pcall(function() return animator:LoadAnimation(anim) end)
				if ok and result then
					result.Priority, result.Looped = Enum.AnimationPriority.Action4, true
					tracks[i] = result
				end
			end
			if tracks[i] then tracks[i]:Play() end
		end

		-- אחרי כמה שניות בודקים מה לא נטען, כדי לדעת איזה ID להחליף
		task.delay(6, function()
			if myRun ~= runId then return end
			local badAnim = animId and hum and (not tracks[i] or tracks[i].Length == 0)
			local badSong = sound and not sound.IsLoaded
			if badAnim and badSong then status.Text = "Animation and song failed to load"
			elseif badAnim then status.Text = "Animation failed to load"
			elseif badSong then status.Text = "Song failed to load" end
		end)
	end

	local anims, songs, names = DANCES.animation_ids or {}, DANCES.song_ids or {}, DANCES.names or {}
	for i = 1, math.max(#anims, #songs) do
		local animId, songId = cleanId(anims[i]), cleanId(songs[i])
		if animId or songId then
			local name = (names[i] and names[i] ~= "") and names[i] or ("Dance " .. i)
			if songId then
				local s = Instance.new("Sound")
				s.Name, s.SoundId, s.Volume, s.Looped = "DanceSong" .. i, "rbxassetid://" .. songId, 1, true
				s.Parent = SoundService
				sounds[i] = s
			end
			local b = Instance.new("TextButton", scroll)
			b.Size, b.LayoutOrder, b.Text, b.TextSize = UDim2.new(1, -12, 0, 34), i, name, 16
			buttons[i] = b
			b.MouseButton1Click:Connect(function()
				if current == i then stop() else play(i, animId, name) end -- לחיצה שנייה עוצרת
			end)
		end
	end
	UI.skin(win)
	UI.addScale(win)

	stopBtn.MouseButton1Click:Connect(stop)
	closeBtn.MouseButton1Click:Connect(function() toggles["ANIMATIONS"].set(false) end)
	player.CharacterAdded:Connect(function()
		stop()
		tracks = {} -- הדמות החדשה צריכה טעינה מחדש
	end)

	btn("Animations", "ANIMATIONS", function(on)
		win.Visible = on
		if not on then stop() end
	end)
	BTNREG.obj["ANIMATIONS"].LayoutOrder = -100 -- ראשון ברשימה
	alias.animations = "ANIMATIONS" -- גם מהטרמינל: animations on / off
	refreshPages()
end

-- ===== כפתור "רובים": חלון בחירת רובה, אנימציית ירי ואפקטים =====
-- הנזק מחושב בשרת: צריך את OmertlvGuns_Server.lua ב-ServerScriptService. בלעדיו יש רק אפקטים.
do
	local BLACK, DARK, STEEL = Color3.fromRGB(28, 28, 31), Color3.fromRGB(42, 42, 46), Color3.fromRGB(82, 82, 88)
	local WOOD, GREEN = Color3.fromRGB(125, 68, 32), Color3.fromRGB(72, 86, 52)

	-- b = קופסה: {רוחב, גובה, אורך, x, y, z, זווית, צבע} | c = גליל: {קוטר, אורך, x, y, z, צבע, סימון}. הקנה פונה ל- Z-
	local GUNS = {
		{id = "ak47", name = "AK-47", auto = true, rate = 10, kick = .14, spread = 1.2, muzzle = Vector3.new(0, .36, -3.65),
			b = {
				{.22, .40, 1.50, 0, .35, -.35, 0, DARK}, {.20, .14, 1.25, 0, .60, -.30, 0, STEEL}, {.18, .62, .26, 0, -.10, .22, -18, WOOD},
				{.20, .32, 1.30, 0, .20, 1.00, 8, WOOD}, {.22, .50, .08, 0, .10, 1.66, 8, DARK}, {.26, .26, .95, 0, .32, -1.55, 0, WOOD},
				{.20, .18, .80, 0, .54, -1.50, 0, WOOD}, {.12, .30, .14, 0, .46, -2.55, 0, DARK}, {.05, .32, .08, 0, .54, -3.20, 0, DARK},
				{.10, .10, .20, 0, .71, -.95, 0, DARK}, {.16, .44, .40, 0, .02, -.72, 8, STEEL}, {.16, .42, .39, 0, -.32, -.82, 20, STEEL},
				{.16, .42, .38, 0, -.65, -1.00, 34, STEEL}, {.06, .04, .40, 0, -.02, -.20, 0, DARK}, {.04, .16, .04, 0, .07, -.15, 0, DARK},
			},
			c = {{.10, 1.60, 0, .36, -2.70, DARK}, {.10, .70, 0, .55, -2.20, DARK}, {.14, .22, 0, .36, -3.50, STEEL}}},

		{id = "m16", name = "M16", auto = true, rate = 13, kick = .09, spread = .8, muzzle = Vector3.new(0, .38, -3.60),
			b = {
				{.20, .42, 1.30, 0, .33, -.30, 0, DARK}, {.10, .08, 1.00, 0, .84, -.30, 0, BLACK}, {.10, .26, .12, 0, .67, -.72, 0, BLACK},
				{.10, .26, .12, 0, .67, .12, 0, BLACK}, {.17, .60, .25, 0, -.12, .20, -16, BLACK}, {.18, .34, 1.25, 0, .32, .97, 4, BLACK},
				{.20, .56, .10, 0, .20, 1.62, 0, BLACK}, {.30, .34, 1.30, 0, .37, -1.60, 0, BLACK}, {.32, .05, 1.20, 0, .37, -1.60, 0, STEEL},
				{.08, .42, .14, 0, .60, -2.36, -12, DARK}, {.15, .55, .36, 0, -.10, -.62, 5, STEEL}, {.15, .36, .36, 0, -.48, -.69, 14, STEEL},
				{.06, .04, .36, 0, -.02, -.18, 0, DARK}, {.04, .16, .04, 0, .07, -.12, 0, DARK},
			},
			c = {{.10, 1.30, 0, .38, -2.80, DARK}, {.15, .24, 0, .38, -3.48, STEEL}}},

		{id = "minigun", name = "Minigun", auto = true, rate = 22, kick = .05, spread = 3, spinUp = .6, axis = .2, muzzle = Vector3.new(0, .2, -3.75),
			b = {
				{.60, .60, 1.00, 0, .20, -.55, 0, DARK}, {.12, .10, .90, 0, .78, -.60, 0, BLACK}, {.10, .28, .10, 0, .62, -.98, 0, BLACK},
				{.10, .28, .10, 0, .62, -.22, 0, BLACK}, {.16, .60, .24, 0, -.12, .16, -10, BLACK}, {.48, .62, .70, -.54, -.10, -.55, 0, GREEN},
			},
			c = {
				{.72, .50, 0, .2, -1.25, STEEL}, {.30, 2.4, 0, .2, -2.4, BLACK}, {.62, .10, 0, .2, -1.95, DARK, "spin"}, {.62, .10, 0, .2, -3.35, DARK, "spin"},
				{.13, 2.3, .22, .2, -2.55, STEEL, "spin"}, {.13, 2.3, .11, .39, -2.55, STEEL, "spin"}, {.13, 2.3, -.11, .39, -2.55, STEEL, "spin"},
				{.13, 2.3, -.22, .2, -2.55, STEEL, "spin"}, {.13, 2.3, -.11, .01, -2.55, STEEL, "spin"}, {.13, 2.3, .11, .01, -2.55, STEEL, "spin"},
			}},

		{id = "rpg", name = "RPG", rate = .6, kick = .5, spread = 0, rocket = true, muzzle = Vector3.new(0, .5, -2.2),
			b = {
				{.17, .60, .24, 0, .06, .10, -12, WOOD}, {.15, .50, .20, 0, .12, .85, -8, WOOD}, {.06, .34, .08, 0, .78, -1.10, 0, BLACK},
				{.06, .30, .08, 0, .76, -.20, 0, BLACK}, {.06, .04, .30, 0, .17, -.20, 0, BLACK},
			},
			c = {
				{.26, 3.4, 0, .5, -.10, GREEN}, {.38, 1.1, 0, .5, .35, WOOD}, {.34, .20, 0, .5, 1.55, BLACK}, {.54, .30, 0, .5, 1.75, BLACK},
				{.18, .50, 0, .5, -2.00, STEEL, "rocket"}, {.46, .55, 0, .5, -2.45, GREEN, "rocket"}, {.32, .30, 0, .5, -2.85, GREEN, "rocket"},
				{.16, .28, 0, .5, -3.12, STEEL, "rocket"},
			}},

		{id = "sniper", name = "Sniper", rate = .8, kick = .45, spread = 0, zoom = 22, muzzle = Vector3.new(0, .4, -4.6),
			b = {
				{.20, .30, 1.40, 0, .38, -.35, 0, DARK}, {.24, .24, 1.50, 0, .20, -1.30, 0, GREEN}, {.18, .60, .26, 0, -.08, .20, -18, GREEN},
				{.20, .36, 1.35, 0, .22, .98, 5, GREEN}, {.18, .12, .70, 0, .47, 1.00, 0, GREEN}, {.22, .52, .10, 0, .14, 1.68, 5, BLACK},
				{.16, .36, .42, 0, .00, -.65, 0, BLACK}, {.10, .20, .12, 0, .62, -.65, 0, BLACK}, {.10, .20, .12, 0, .62, -.05, 0, BLACK},
				{.05, .05, 1.0, .09, .04, -1.95, 0, STEEL}, {.05, .05, 1.0, -.09, .04, -1.95, 0, STEEL}, {.26, .06, .06, .18, .42, .10, 0, STEEL},
				{.06, .04, .36, 0, -.02, -.18, 0, DARK},
			},
			c = {
				{.11, 2.7, 0, .4, -3.00, DARK}, {.20, .32, 0, .4, -4.42, BLACK}, {.18, 1.2, 0, .8, -.35, BLACK},
				{.30, .30, 0, .8, -1.05, BLACK}, {.26, .24, 0, .8, .32, BLACK},
			}},
	}
	local ROCKET_SPEED = 160 -- חייב להיות זהה לערך בקובץ השרת

	local tool, gun, body, recoilWeld, muzzle, shotSound = nil, nil, nil, nil, nil, nil
	local spinning, rockets, buttons = {}, {}, {}
	local holding, lastShot, recoil, spin, spinSpeed, zoomed, oldFov = false, 0, 0, 0, 0, false, nil

	local win = Instance.new("Frame", gui)
	win.Size, win.Position, win.AnchorPoint = UDim2.new(0, 260, 0, 306), UDim2.new(0.5, 0, 0.5, 0), Vector2.new(0.5, 0.5)
	win.Visible, win.Active, win.Draggable = false, true, true
	local function make(class, x, y, w, h, text, size)
		local o = Instance.new(class, win)
		o.Position, o.Size = UDim2.new(0, x, 0, y), UDim2.new(0, w, 0, h)
		o.Text, o.TextSize = text, size
		return o
	end
	make("TextLabel", 0, 0, 230, 30, "Guns", 16)
	local closeBtn = make("TextButton", 230, 0, 30, 30, "X", 14)
	local noneBtn = make("TextButton", 10, 230, 240, 32, "No gun", 16)
	local status = make("TextLabel", 10, 268, 240, 30, "", 12)
	status.TextWrapped = true

	local function fxPart(shape, size, cf, color, transp)
		local p = Instance.new("Part")
		p.Shape, p.Size, p.Anchored = shape, size, true
		p.CanCollide, p.CanQuery, p.CanTouch, p.CastShadow = false, false, false, false
		p.Material, p.Color, p.Transparency, p.CFrame = Enum.Material.Neon, color, transp, cf
		p.Parent = workspace
		return p
	end
	local function fade(o, t, props)
		TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
		Debris:AddItem(o, t + .05)
	end

	local function setZoom(on)
		if on == zoomed then return end
		zoomed = on
		if on then
			oldFov = cam.FieldOfView
			cam.FieldOfView = gun.zoom
		else
			cam.FieldOfView = oldFov or 70
		end
	end

	local function removeGun()
		holding = false
		setZoom(false)
		if tool then tool:Destroy() end
		tool, gun, body, recoilWeld, muzzle, shotSound = nil, nil, nil, nil, nil, nil
		spinning, rockets, recoil, spinSpeed = {}, {}, 0, 0
		for _, b in pairs(buttons) do UI.paint(b, false) end
	end

	-- לאן מכוונים: קרן מהמצלמה דרך העכבר, ואז קרן מהראש של הדמות לשם
	local function aimPoint(char, head, spread)
		local params = RaycastParams.new()
		params.FilterType, params.FilterDescendantsInstances = Enum.RaycastFilterType.Exclude, {char}
		local m = UIS:GetMouseLocation()
		local ray = cam:ViewportPointToRay(m.X, m.Y)
		local far = workspace:Raycast(ray.Origin, ray.Direction * 1500, params)
		local aim = far and far.Position or ray.Origin + ray.Direction * 1500
		local a = math.rad(spread)
		local look = CFrame.lookAt(head.Position, aim) * CFrame.Angles((math.random() - .5) * a, (math.random() - .5) * a, 0)
		local hit = workspace:Raycast(head.Position, look.LookVector * 1500, params)
		return hit and hit.Position or head.Position + look.LookVector * 1500, hit
	end

	local function explode(pos)
		local ball = Enum.PartType.Ball
		fade(fxPart(ball, Vector3.new(4, 4, 4), CFrame.new(pos), Color3.fromRGB(255, 245, 210), 0), .25, {Size = Vector3.new(18, 18, 18), Transparency = 1})
		local fire = fxPart(ball, Vector3.new(3, 3, 3), CFrame.new(pos), Color3.fromRGB(255, 120, 20), .05)
		local pe = Instance.new("ParticleEmitter", fire)
		pe.Texture, pe.Rate = "rbxasset://textures/particles/smoke_main.dds", 0
		pe.Color = ColorSequence.new(Color3.fromRGB(70, 62, 58))
		pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 4), NumberSequenceKeypoint.new(1, 12)})
		pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, .3), NumberSequenceKeypoint.new(1, 1)})
		pe.Lifetime, pe.Speed, pe.SpreadAngle = NumberRange.new(1, 1.8), NumberRange.new(8, 22), Vector2.new(180, 180)
		pe:Emit(30)
		local light = Instance.new("PointLight", fire)
		light.Color, light.Brightness, light.Range = Color3.fromRGB(255, 140, 40), 15, 45
		TweenService:Create(light, TweenInfo.new(.6), {Brightness = 0}):Play()
		TweenService:Create(fire, TweenInfo.new(.6), {Size = Vector3.new(26, 26, 26), Transparency = 1}):Play()
		Debris:AddItem(fire, 2)
		local ring = fxPart(Enum.PartType.Cylinder, Vector3.new(.3, 4, 4), CFrame.new(pos) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(255, 200, 120), .2)
		fade(ring, .5, {Size = Vector3.new(.3, 44, 44), Transparency = 1})
	end

	local function flyRocket(from, to)
		local dist = (to - from).Magnitude
		if dist < 1 then explode(to) return end
		local dir = CFrame.lookAt(from, to)
		local r = fxPart(Enum.PartType.Block, Vector3.new(.4, .4, 1.4), dir, GREEN, 0)
		local pe = Instance.new("ParticleEmitter", r)
		pe.Texture, pe.Rate = "rbxasset://textures/particles/smoke_main.dds", 90
		pe.Color, pe.EmissionDirection = ColorSequence.new(Color3.fromRGB(210, 210, 210)), Enum.NormalId.Back
		pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, .8), NumberSequenceKeypoint.new(1, 2.6)})
		pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, .3), NumberSequenceKeypoint.new(1, 1)})
		pe.Lifetime, pe.Speed = NumberRange.new(.5, .9), NumberRange.new(2, 6)
		local light = Instance.new("PointLight", r)
		light.Color, light.Brightness, light.Range = Color3.fromRGB(255, 150, 50), 6, 16
		local t = dist / ROCKET_SPEED
		TweenService:Create(r, TweenInfo.new(t, Enum.EasingStyle.Linear), {CFrame = dir + (to - from)}):Play()
		task.delay(t, function() r:Destroy() explode(to) end)
	end

	local function shoot()
		local char = plr.Character
		local head = char and char:FindFirstChild("Head")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not gun or not head or not hum or hum.Health <= 0 then return end
		if tick() - lastShot < .9 / gun.rate then return end
		lastShot = tick()

		local target, hit = aimPoint(char, head, gun.spread)
		local from = muzzle.WorldPosition
		recoil = math.min(recoil + gun.kick, .7)
		if shotSound then shotSound:Play() end

		-- הבזק בקצה הקנה
		local flash = fxPart(Enum.PartType.Ball, Vector3.new(.5, .5, .5), CFrame.new(from), Color3.fromRGB(255, 210, 100), .1)
		local light = Instance.new("PointLight", flash)
		light.Color, light.Brightness, light.Range = Color3.fromRGB(255, 190, 90), 6, 14
		fade(flash, .07, {Size = Vector3.new(1.3, 1.3, 1.3), Transparency = 1})

		if gun.rocket then
			local mine = rockets
			for _, p in ipairs(mine) do p.Transparency = 1 end
			task.delay(1 / gun.rate - .2, function() for _, p in ipairs(mine) do p.Transparency = 0 end end) -- רקטה חדשה
			flyRocket(from, target)
		else
			-- קו הכדור
			local dist = (target - from).Magnitude
			if dist > 1 then
				local w = gun.id == "sniper" and .14 or .07
				local line = fxPart(Enum.PartType.Block, Vector3.new(w, w, dist), CFrame.lookAt(from, target) * CFrame.new(0, 0, -dist / 2), Color3.fromRGB(255, 220, 130), .3)
				fade(line, gun.id == "sniper" and .3 or .08, {Transparency = 1})
			end
			-- ניצוץ בפגיעה
			if hit then
				fade(fxPart(Enum.PartType.Ball, Vector3.new(.3, .3, .3), CFrame.new(target), Color3.fromRGB(255, 200, 90), 0), .15, {Size = Vector3.new(1.4, 1.4, 1.4), Transparency = 1})
			end
			-- תרמיל שנפלט הצידה
			local shell = fxPart(Enum.PartType.Block, Vector3.new(.08, .08, .22), body.CFrame * CFrame.new(.25, .5, -.4), Color3.fromRGB(215, 170, 70), 0)
			shell.Material, shell.Anchored = Enum.Material.Metal, false
			shell.AssemblyLinearVelocity = body.CFrame.RightVector * math.random(8, 13) + Vector3.new(0, math.random(10, 16), 0)
			Debris:AddItem(shell, 1)
		end

		-- נזק: רק אם קובץ השרת מותקן. השרת מחשב הכל לבד, מכאן נשלח רק איזה רובה ולאן
		local remote = RS:FindFirstChild("OmertlvGunRemote")
		if remote then remote:FireServer(gun.id, target) end
	end

	local function giveGun(g)
		removeGun()
		local char = plr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local bp = plr:FindFirstChildOfClass("Backpack")
		if not hum or not bp then status.Text = "Character not loaded yet" return end

		local t = Instance.new("Tool")
		t.Name, t.CanBeDropped = g.name, false
		local function piece(name, size, color)
			local p = Instance.new("Part")
			p.Name, p.Size, p.Color, p.Material = name, size, color, color == WOOD and Enum.Material.Wood or Enum.Material.Metal
			p.CanCollide, p.CanQuery, p.CanTouch, p.Massless = false, false, false, true
			return p
		end
		local function weld(a, b, c0)
			local w = Instance.new("Weld")
			w.Part0, w.Part1, w.C0 = a, b, c0
			w.Parent = b
			return w
		end
		local handle = piece("Handle", Vector3.new(.2, .5, .25), DARK)
		handle.Transparency, handle.Parent = 1, t
		body = piece("Body", Vector3.new(.1, .1, .1), DARK)
		body.Transparency = 1
		recoilWeld = weld(handle, body, CFrame.new())
		body.Parent = t
		for _, d in ipairs(g.b) do
			local p = piece("Piece", Vector3.new(d[1], d[2], d[3]), d[8])
			weld(body, p, CFrame.new(d[4], d[5], d[6]) * CFrame.Angles(math.rad(d[7]), 0, 0))
			p.Parent = t
		end
		for _, d in ipairs(g.c) do
			local p = piece("Piece", Vector3.new(d[2], d[1], d[1]), d[6])
			p.Shape = Enum.PartType.Cylinder
			local w = weld(body, p, CFrame.new(d[3], d[4], d[5]) * CFrame.Angles(0, math.rad(90), 0))
			if d[7] == "spin" then
				table.insert(spinning, {w = w, off = CFrame.new(d[3], d[4] - g.axis, d[5]) * CFrame.Angles(0, math.rad(90), 0)})
			elseif d[7] == "rocket" then
				table.insert(rockets, p)
			end
			p.Parent = t
		end
		muzzle = Instance.new("Attachment", body)
		muzzle.Position = g.muzzle
		local soundId = tostring(GUN_SOUNDS[g.id] or ""):match("%d+")
		if soundId then
			shotSound = Instance.new("Sound", body)
			shotSound.SoundId, shotSound.Volume = "rbxassetid://" .. soundId, .6
		end

		tool, gun = t, g
		t.Activated:Connect(function()
			if holding then return end
			if not g.auto then shoot() return end
			holding = true
			if g.spinUp then task.wait(g.spinUp) end
			while holding and tool == t do -- ריסוס כל עוד מחזיקים
				shoot()
				task.wait(1 / g.rate)
			end
			if tool == t then holding = false end
		end)
		t.Deactivated:Connect(function() holding = false end)
		t.Unequipped:Connect(function()
			holding = false
			setZoom(false)
		end)
		t.Parent = bp
		hum:EquipTool(t)
		UI.paint(buttons[g.id], true)
		status.Text = RS:FindFirstChild("OmertlvGunRemote") and "Damage: ON" or "Damage: OFF (server file not installed)"
		if g.zoom then status.Text = status.Text .. " | right-click = zoom" end
	end

	for i, g in ipairs(GUNS) do
		local b = make("TextButton", 10, 38 + (i - 1) * 38, 240, 32, g.name, 16)
		buttons[g.id] = b
		b.MouseButton1Click:Connect(function()
			if gun == g then removeGun() status.Text = "" else giveGun(g) end
		end)
	end
	UI.skin(win)
	UI.addScale(win)

	-- רתיעה וסיבוב קני המיניגאן
	RunService.RenderStepped:Connect(function(dt)
		if not tool or not recoilWeld then return end
		recoil = recoil * math.exp(-12 * dt)
		recoilWeld.C0 = CFrame.new(0, 0, recoil) * CFrame.Angles(recoil * .35, 0, 0)
		if #spinning > 0 then
			spinSpeed += ((holding and 30 or 0) - spinSpeed) * math.min(dt * 5, 1)
			if spinSpeed > .05 then
				spin += spinSpeed * dt
				local base = CFrame.new(0, gun.axis, 0) * CFrame.Angles(0, 0, spin)
				for _, s in ipairs(spinning) do s.w.C0 = base * s.off end
			end
		end
	end)

	UIS.InputBegan:Connect(function(i, gp)
		if not gp and i.UserInputType == Enum.UserInputType.MouseButton2 and gun and gun.zoom and tool.Parent == plr.Character then setZoom(true) end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton2 then setZoom(false) end
	end)

	-- אחרי מוות מקבלים שוב את אותו רובה
	plr.CharacterAdded:Connect(function(char)
		local g = gun
		removeGun()
		if not g then return end
		char:WaitForChild("Humanoid", 5)
		plr:WaitForChild("Backpack", 5)
		task.wait(.3)
		if plr.Character == char and not gun then giveGun(g) end
	end)

	noneBtn.MouseButton1Click:Connect(function() removeGun() status.Text = "" end)
	closeBtn.MouseButton1Click:Connect(function() toggles["GUNS"].set(false) end)
	btn("Guns", "GUNS", function(on) win.Visible = on end) -- סגירת החלון משאירה את הרובה ביד
	table.insert(btnResets, function() removeGun() status.Text = "" end) -- RESET ALL מוריד גם את הרובה
	BTNREG.obj["GUNS"].LayoutOrder = -101
	alias.guns = "GUNS"
	refreshPages()
end

-- ===== Page 2: an arrow that opens a second page built from PAGE2_SCRIPT (top of this script) =====
do
	local arrow = Instance.new("TextButton", main)
	arrow.Size, arrow.Position = UDim2.new(0, 38, 0, 38), UDim2.new(1, -46, 0, 5)
	arrow.Text, arrow.TextSize = "▶", 24
	UI.skin(arrow)

	local page2 = Instance.new("Frame", main)
	page2.Size, page2.Position = UDim2.new(0, 452, 0, 306), UDim2.new(0, 14, 0, 50)
	page2.Visible = false
	UI.skin(page2)

	local holder = Instance.new("ScrollingFrame", page2)
	holder.Size, holder.BackgroundTransparency, holder.BorderSizePixel = UDim2.new(1, 0, 1, 0), 1, 0
	holder.ScrollBarThickness, holder.ScrollBarImageColor3 = 6, UI.black
	holder.CanvasSize, holder.AutomaticCanvasSize = UDim2.new(0, 0, 0, 0), Enum.AutomaticSize.Y

	local function info(text)
		local l = Instance.new("TextLabel", holder)
		l.Size, l.Position, l.BackgroundTransparency = UDim2.new(1, -12, 0, 90), UDim2.new(0, 4, 0, 4), 1
		l.Text, l.TextWrapped, l.TextSize = text, true, 14
		UI.skin(l)
	end

	-- moves a GUI the pasted script made into the second page
	local function absorb(obj)
		if obj:IsA("ScreenGui") then
			for _, child in ipairs(obj:GetChildren()) do
				if child:IsA("GuiObject") then child.Parent = holder end
			end
			obj:Destroy()
		elseif obj:IsA("GuiObject") then
			obj.Parent = holder
		end
	end

	local loaded = false
	local function loadPage2()
		if loaded then return end
		loaded = true
		local src = PAGE2_SCRIPT
		if type(src) ~= "string" or not src:match("%S") then
			info("Page 2 is empty. Paste a full GUI script into PAGE2_SCRIPT at the top of this script.")
			return
		end
		if not loadstring then
			info("loadstring is off here. Page 2 needs an executor to run a pasted script.")
			return
		end
		local fn, err = loadstring(src)
		if not fn then info("Page 2 script error: " .. tostring(err)) return end

		local pg = plr:WaitForChild("PlayerGui")
		local before = {}
		for _, g in ipairs(pg:GetChildren()) do before[g] = true end
		-- a GUI made later (after a WaitForChild / task.spawn in your script) is caught too, for 10s
		local conn
		conn = pg.ChildAdded:Connect(function(g)
			if g:IsA("ScreenGui") then task.defer(absorb, g) end
		end)
		task.delay(10, function() if conn then conn:Disconnect() end end)

		local env = setmetatable({PAGE = holder, page = holder, parent = holder}, {__index = getfenv and getfenv(0) or _G})
		if setfenv then setfenv(fn, env) end
		local ok, e = pcall(fn)
		if not ok then info("Page 2 script error: " .. tostring(e)) end

		-- a GUI made right away (most scripts): move it now
		for _, g in ipairs(pg:GetChildren()) do
			if not before[g] and g:IsA("ScreenGui") then absorb(g) end
		end
	end

	local onPage2 = false
	arrow.MouseButton1Click:Connect(function()
		onPage2 = not onPage2
		page2.Visible = onPage2
		arrow.Text = onPage2 and "◀" or "▶"
		if onPage2 then loadPage2() end
	end)
end
