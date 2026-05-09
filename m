From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Sat, 09 May 2026 03:21:53 +0000
Message-ID: <518150.c4411265842@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4411265842
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this working well under niri + Steam (non-gamescope). 

My issues were: Firmware update blank screen + Right trackpad not controlling the mouse.

Config:
```
programs.steam.extest.enable = true;  # fixed the cursor issue - unsure if necessary for firmware update

# hidapi is required by Steam's controller firmware updater. Without it
# Steam logs `ImportError: Unable to load ... libhidapi-hidraw.so` and
# shows "Failed to update Steam Controller firmware" for the Steam Controller 2026.
programs.steam.extraPackages = with pkgs; [ hidapi ];

# Installs Valve's udev rules (60-steam-input.rules etc.) so the
# Steam Controller's hidraw nodes are accessible without root.
hardware.steam-hardware.enable = true;
```

Here's my steam config if it helps: https://github.com/jakefwoods/devbox-public/blob/main/modules/gaming/steam.nix
