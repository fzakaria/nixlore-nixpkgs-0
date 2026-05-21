From: "jelemux" <jelemux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Thu, 21 May 2026 13:12:45 +0000
Message-ID: <518150.c4508599389@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4508599389
X-GitHub-Login: jelemux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to get this working well under niri + Steam (non-gamescope).
> 
> My issues were: Firmware update blank screen + Right trackpad not controlling the mouse.
> 
> Config:
> 
> ```
> programs.steam.extest.enable = true;  # fixed the cursor issue - unsure if necessary for firmware update
> 
> # hidapi is required by Steam's controller firmware updater. Without it
> # Steam logs `ImportError: Unable to load ... libhidapi-hidraw.so` and
> # shows "Failed to update Steam Controller firmware" for the Steam Controller 2026.
> programs.steam.extraPackages = with pkgs; [ hidapi ];
> 
> # Installs Valve's udev rules (60-steam-input.rules etc.) so the
> # Steam Controller's hidraw nodes are accessible without root.
> hardware.steam-hardware.enable = true;
> ```
> 
> Here's my steam config if it helps: https://github.com/jakefwoods/devbox-public/blob/main/modules/gaming/steam.nix

FYI, I just tried this and it very likely bricked my steam controller. Maybe @SirAlienTheGreat's comment would have helped, idk. Or maybe I should have rebooted between applying the new configuration and updating. (Though I had set `hardware.steam-hardware.enable = true;` already and had rebooted since then.)

I tried updating the steam controller's puck. It said something like updating, please wait. So I waited until finally it said that the update failed. (I wish I screenshotted this, but I didn't.) Now the puck doesn't work anymore. So I unplugged it and plugged it in again. Still doesn't work.
Stupidly, I then tried the same update process with the controller itself, with the same result, my Steam controller now won't work anymore. If I plug it in via USB-C, it just glows red. If I turn it on without USB-C connected, it just blinks red.

EDIT: Fixed, managed to unbrick my devices, see https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4529889003
