From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.steam: xpadneo needs SDL_JOYSTICK_HIDAPI=0
Date: Tue, 23 Dec 2025 16:12:55 +0000
Message-ID: <473420.c3687184983@nixpkgs.nixlore.dev>
In-Reply-To: <473420@nixpkgs.nixlore.dev>
References: <473420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473420#issuecomment-3687184983
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reporting to xpadneo. Their bug report form suggested I try [gamepad-tool](https://generalarcade.com/gamepadtool/) which also has problems. The output there is:
```
SDL2 Gamepad Tool v1.2 by General Arcade (compiled with SDL version 2.0.7, DLL version 2.32.58)
Website: http://generealarcade.com/gamepadtool/

Searching gamepads...
Found 1 gamepad(s):
"Xbox 360 Controller", 050018dc5e0400008e02000000006800 (mapping available)
Environment variable "SDL_GAMECONTROLLERCONFIG" is not defined
Checking if new mappings available from github: https://github.com/gabomdq/SDL_GameControllerDB
```
When I `export SDL_JOYSTICK_HIDAPI=0` it starts working, and the output changes slightly:
```
SDL2 Gamepad Tool v1.2 by General Arcade (compiled with SDL version 2.0.7, DLL version 2.32.58)
Website: http://generealarcade.com/gamepadtool/

Searching gamepads...
Found 1 gamepad(s):
"Xbox 360 Controller", 050018dc5e0400008e02000030110000 (mapping available)
Environment variable "SDL_GAMECONTROLLERCONFIG" is not defined
Checking if new mappings available from github: https://github.com/gabomdq/SDL_GameControllerDB
```

This suggests it's between xpadneo and SDL2.
