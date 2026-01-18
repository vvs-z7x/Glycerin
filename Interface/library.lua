local Glycerin = {}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local function tween(instance, properties, duration)
    duration = duration or 0.2
    TweenService:Create(instance, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties):Play()
end

function Glycerin:CreateWindow(config)
    config = config or {}
    local title = config.Title or "GLYCERIN"
    local size = config.Size or UDim2.new(0, 520, 0, 380)
    
    local Window = {}
    Window.Tabs = {}
    Window.CurrentTab = nil
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "GlycerinUI"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = PlayerGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = size
    MainFrame.Position = UDim2.new(0.5, -size.X.Offset/2, 0.5, -size.Y.Offset/2)
    MainFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame
    
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(45, 45, 48)
    UIStroke.Thickness = 1
    UIStroke.Parent = MainFrame
    
    local TitleBar = Instance.new("Frame")
    TitleBar.Size = UDim2.new(1, 0, 0, 45)
    TitleBar.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    TitleBar.BorderSizePixel = 0
    TitleBar.Parent = MainFrame
    
    local TitleCorner = Instance.new("UICorner")
    TitleCorner.CornerRadius = UDim.new(0, 8)
    TitleCorner.Parent = TitleBar
    
    local TitleFix = Instance.new("Frame")
    TitleFix.Size = UDim2.new(1, 0, 0, 8)
    TitleFix.Position = UDim2.new(0, 0, 1, -8)
    TitleFix.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    TitleFix.BorderSizePixel = 0
    TitleFix.Parent = TitleBar
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(1, -20, 1, 0)
    TitleLabel.Position = UDim2.new(0, 20, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Color3.fromRGB(180, 180, 185)
    TitleLabel.TextSize = 13
    TitleLabel.Font = Enum.Font.GothamMedium
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = TitleBar
    
    local CloseButton = Instance.new("TextButton")
    CloseButton.Size = UDim2.new(0, 32, 0, 32)
    CloseButton.Position = UDim2.new(1, -38, 0, 6.5)
    CloseButton.BackgroundColor3 = Color3.fromRGB(38, 38, 40)
    CloseButton.Text = "×"
    CloseButton.TextColor3 = Color3.fromRGB(180, 180, 185)
    CloseButton.TextSize = 18
    CloseButton.Font = Enum.Font.GothamBold
    CloseButton.BorderSizePixel = 0
    CloseButton.AutoButtonColor = false
    CloseButton.Parent = TitleBar
    
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 4)
    CloseCorner.Parent = CloseButton
    
    CloseButton.MouseEnter:Connect(function()
        tween(CloseButton, {BackgroundColor3 = Color3.fromRGB(255, 60, 60)})
    end)
    
    CloseButton.MouseLeave:Connect(function()
        tween(CloseButton, {BackgroundColor3 = Color3.fromRGB(38, 38, 40)})
    end)
    
    CloseButton.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)
    
    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 140, 1, -45)
    Sidebar.Position = UDim2.new(0, 0, 0, 45)
    Sidebar.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = MainFrame
    
    local SidebarCorner = Instance.new("UICorner")
    SidebarCorner.CornerRadius = UDim.new(0, 8)
    SidebarCorner.Parent = Sidebar
    
    local SidebarFix = Instance.new("Frame")
    SidebarFix.Size = UDim2.new(0, 8, 1, 0)
    SidebarFix.Position = UDim2.new(1, -8, 0, 0)
    SidebarFix.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    SidebarFix.BorderSizePixel = 0
    SidebarFix.Parent = Sidebar
    
    local SidebarFix2 = Instance.new("Frame")
    SidebarFix2.Size = UDim2.new(1, 0, 0, 8)
    SidebarFix2.Position = UDim2.new(0, 0, 0, 0)
    SidebarFix2.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
    SidebarFix2.BorderSizePixel = 0
    SidebarFix2.Parent = Sidebar
    
    local TabList = Instance.new("UIListLayout")
    TabList.Padding = UDim.new(0, 4)
    TabList.SortOrder = Enum.SortOrder.LayoutOrder
    TabList.Parent = Sidebar
    
    local TabPadding = Instance.new("UIPadding")
    TabPadding.PaddingTop = UDim.new(0, 8)
    TabPadding.PaddingLeft = UDim.new(0, 8)
    TabPadding.PaddingRight = UDim.new(0, 8)
    TabPadding.Parent = Sidebar
    
    local ContentFrame = Instance.new("Frame")
    ContentFrame.Size = UDim2.new(1, -150, 1, -55)
    ContentFrame.Position = UDim2.new(0, 145, 0, 50)
    ContentFrame.BackgroundTransparency = 1
    ContentFrame.BorderSizePixel = 0
    ContentFrame.Parent = MainFrame
    
    local dragging, dragStart, startPos
    
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
        end
    end)
    
    TitleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    function Window:CreateTab(name)
        local Tab = {}
        Tab.Name = name
        Tab.Elements = {}
        
        local TabButton = Instance.new("TextButton")
        TabButton.Size = UDim2.new(1, 0, 0, 32)
        TabButton.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
        TabButton.Text = name
        TabButton.TextColor3 = Color3.fromRGB(140, 140, 145)
        TabButton.TextSize = 12
        TabButton.Font = Enum.Font.Gotham
        TabButton.BorderSizePixel = 0
        TabButton.AutoButtonColor = false
        TabButton.TextXAlignment = Enum.TextXAlignment.Left
        TabButton.Parent = Sidebar
        
        local TabCorner = Instance.new("UICorner")
        TabCorner.CornerRadius = UDim.new(0, 4)
        TabCorner.Parent = TabButton
        
        local TabPadding = Instance.new("UIPadding")
        TabPadding.PaddingLeft = UDim.new(0, 12)
        TabPadding.Parent = TabButton
        
        local TabIndicator = Instance.new("Frame")
        TabIndicator.Size = UDim2.new(0, 2, 0, 16)
        TabIndicator.Position = UDim2.new(0, 4, 0.5, -8)
        TabIndicator.BackgroundColor3 = Color3.fromRGB(60, 60, 62)
        TabIndicator.BorderSizePixel = 0
        TabIndicator.Parent = TabButton
        
        local IndicatorCorner = Instance.new("UICorner")
        IndicatorCorner.CornerRadius = UDim.new(1, 0)
        IndicatorCorner.Parent = TabIndicator
        
        local TabContainer = Instance.new("ScrollingFrame")
        TabContainer.Size = UDim2.new(1, 0, 1, 0)
        TabContainer.BackgroundTransparency = 1
        TabContainer.BorderSizePixel = 0
        TabContainer.ScrollBarThickness = 4
        TabContainer.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 62)
        TabContainer.Visible = false
        TabContainer.Parent = ContentFrame
        
        local TabLayout = Instance.new("UIListLayout")
        TabLayout.Padding = UDim.new(0, 8)
        TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
        TabLayout.Parent = TabContainer
        
        local TabPad = Instance.new("UIPadding")
        TabPad.PaddingTop = UDim.new(0, 4)
        TabPad.PaddingRight = UDim.new(0, 8)
        TabPad.Parent = TabContainer
        
        TabButton.MouseButton1Click:Connect(function()
            if Window.CurrentTab then
                Window.CurrentTab.Container.Visible = false
                tween(Window.CurrentTab.Button, {BackgroundColor3 = Color3.fromRGB(28, 28, 30)})
                tween(Window.CurrentTab.Button.TextLabel, {TextColor3 = Color3.fromRGB(140, 140, 145)})
                tween(Window.CurrentTab.Indicator, {BackgroundColor3 = Color3.fromRGB(60, 60, 62)})
            end
            
            TabContainer.Visible = true
            tween(TabButton, {BackgroundColor3 = Color3.fromRGB(38, 38, 40)})
            tween(TabButton, {TextColor3 = Color3.fromRGB(220, 220, 225)})
            tween(TabIndicator, {BackgroundColor3 = Color3.fromRGB(100, 210, 255)})
            
            Window.CurrentTab = {
                Container = TabContainer,
                Button = TabButton,
                Indicator = TabIndicator
            }
        end)
        
        TabButton.MouseEnter:Connect(function()
            if Window.CurrentTab and Window.CurrentTab.Button ~= TabButton then
                tween(TabButton, {BackgroundColor3 = Color3.fromRGB(33, 33, 35)})
            end
        end)
        
        TabButton.MouseLeave:Connect(function()
            if Window.CurrentTab and Window.CurrentTab.Button ~= TabButton then
                tween(TabButton, {BackgroundColor3 = Color3.fromRGB(28, 28, 30)})
            end
        end)
        
        if not Window.CurrentTab then
            TabButton.MouseButton1Click:Fire()
        end
        
        function Tab:CreateToggle(config)
            config = config or {}
            local name = config.Name or "Toggle"
            local default = config.Default or false
            local callback = config.Callback or function() end
            
            local Toggle = Instance.new("TextButton")
            Toggle.Size = UDim2.new(1, 0, 0, 36)
            Toggle.BackgroundColor3 = default and Color3.fromRGB(58, 58, 60) or Color3.fromRGB(38, 38, 40)
            Toggle.Text = name
            Toggle.TextColor3 = default and Color3.fromRGB(220, 220, 225) or Color3.fromRGB(140, 140, 145)
            Toggle.TextSize = 12
            Toggle.Font = Enum.Font.Gotham
            Toggle.BorderSizePixel = 0
            Toggle.AutoButtonColor = false
            Toggle.TextXAlignment = Enum.TextXAlignment.Left
            Toggle.Parent = TabContainer
            
            local ToggleCorner = Instance.new("UICorner")
            ToggleCorner.CornerRadius = UDim.new(0, 4)
            ToggleCorner.Parent = Toggle
            
            local TogglePadding = Instance.new("UIPadding")
            TogglePadding.PaddingLeft = UDim.new(0, 16)
            TogglePadding.Parent = Toggle
            
            local Indicator = Instance.new("Frame")
            Indicator.Size = UDim2.new(0, 3, 0, 20)
            Indicator.Position = UDim2.new(0, 6, 0.5, -10)
            Indicator.BackgroundColor3 = default and Color3.fromRGB(100, 210, 255) or Color3.fromRGB(60, 60, 62)
            Indicator.BorderSizePixel = 0
            Indicator.Parent = Toggle
            
            local IndicatorCorner = Instance.new("UICorner")
            IndicatorCorner.CornerRadius = UDim.new(1, 0)
            IndicatorCorner.Parent = Indicator
            
            local state = default
            
            Toggle.MouseButton1Click:Connect(function()
                state = not state
                tween(Toggle, {BackgroundColor3 = state and Color3.fromRGB(58, 58, 60) or Color3.fromRGB(38, 38, 40)}, 0.15)
                tween(Toggle, {TextColor3 = state and Color3.fromRGB(220, 220, 225) or Color3.fromRGB(140, 140, 145)}, 0.15)
                tween(Indicator, {BackgroundColor3 = state and Color3.fromRGB(100, 210, 255) or Color3.fromRGB(60, 60, 62)}, 0.15)
                callback(state)
            end)
            
            TabLayout:ApplyLayout()
            TabContainer.CanvasSize = UDim2.new(0, 0, 0, TabLayout.AbsoluteContentSize.Y + 8)
            
            return {
                SetValue = function(value)
                    state = value
                    tween(Toggle, {BackgroundColor3 = state and Color3.fromRGB(58, 58, 60) or Color3.fromRGB(38, 38, 40)}, 0.15)
                    tween(Toggle, {TextColor3 = state and Color3.fromRGB(220, 220, 225) or Color3.fromRGB(140, 140, 145)}, 0.15)
                    tween(Indicator, {BackgroundColor3 = state and Color3.fromRGB(100, 210, 255) or Color3.fromRGB(60, 60, 62)}, 0.15)
                    callback(state)
                end
            }
        end
        
        function Tab:CreateButton(config)
            config = config or {}
            local name = config.Name or "Button"
            local callback = config.Callback or function() end
            
            local Button = Instance.new("TextButton")
            Button.Size = UDim2.new(1, 0, 0, 36)
            Button.BackgroundColor3 = Color3.fromRGB(38, 38, 40)
            Button.Text = name
            Button.TextColor3 = Color3.fromRGB(180, 180, 185)
            Button.TextSize = 12
            Button.Font = Enum.Font.Gotham
            Button.BorderSizePixel = 0
            Button.AutoButtonColor = false
            Button.Parent = TabContainer
            
            local ButtonCorner = Instance.new("UICorner")
            ButtonCorner.CornerRadius = UDim.new(0, 4)
            ButtonCorner.Parent = Button
            
            Button.MouseEnter:Connect(function()
                tween(Button, {BackgroundColor3 = Color3.fromRGB(48, 48, 50)}, 0.15)
            end)
            
            Button.MouseLeave:Connect(function()
                tween(Button, {BackgroundColor3 = Color3.fromRGB(38, 38, 40)}, 0.15)
            end)
            
            Button.MouseButton1Click:Connect(function()
                tween(Button, {BackgroundColor3 = Color3.fromRGB(58, 58, 60)}, 0.1)
                task.wait(0.1)
                tween(Button, {BackgroundColor3 = Color3.fromRGB(48, 48, 50)}, 0.1)
                callback()
            end)
            
            TabLayout:ApplyLayout()
            TabContainer.CanvasSize = UDim2.new(0, 0, 0, TabLayout.AbsoluteContentSize.Y + 8)
        end
        
        function Tab:CreateLabel(config)
            config = config or {}
            local text = config.Text or "Label"
            
            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(1, 0, 0, 28)
            Label.BackgroundTransparency = 1
            Label.Text = text
            Label.TextColor3 = Color3.fromRGB(140, 140, 145)
            Label.TextSize = 11
            Label.Font = Enum.Font.Gotham
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.Parent = TabContainer
            
            local LabelPadding = Instance.new("UIPadding")
            LabelPadding.PaddingLeft = UDim.new(0, 4)
            LabelPadding.Parent = Label
            
            TabLayout:ApplyLayout()
            TabContainer.CanvasSize = UDim2.new(0, 0, 0, TabLayout.AbsoluteContentSize.Y + 8)
            
            return {
                SetText = function(newText)
                    Label.Text = newText
                end
            }
        end
        
        table.insert(Window.Tabs, Tab)
        return Tab
    end
    
    return Window
end

return Glycerin
