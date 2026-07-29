From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 23:47:14 +0000
Message-ID: <491344.rc3678809899@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3678809899
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +        "mods"
> +        "modding"
> +        "nexus"
> +        "games"
> +      ];
> +    })
> +    (makeDesktopItem {
> +      name = "vortex-nxm";

I noticed when running `nix-build -A vortex && result/bin/vortex`, that Vortex installs its own nxm-handler desktop entry:
```desktop
# ~/.local/share/applications/com.nexusmods.vortex.desktop
[Desktop Entry]
Type=Application
Version=1.5
Name=Vortex
GenericName=Mod Manager
Comment=Mod Manager for your games
Categories=Game
Terminal=false
NoDisplay=true
# StartupWMClass=Vortex
# Icon=com.nexusmods.vortex
Exec=/nix/store/m7fs6yakq6dv7x5nm18zb54a0fb7gjyx-electron-39.2.3/bin/electron /home/matt/code/Vortex --download %u
MimeType=x-scheme-handler/nxm;x-scheme-handler/nxm
```
https://github.com/user-attachments/assets/bdfceb20-f96e-43e9-8257-a4c13e85ed83

https://github.com/user-attachments/assets/98660798-3646-48fb-8113-8e3288023269

Perhaps there's a build flag we need to pass to disable this? For example, NexusMods.App had a `INSTALLATION_METHOD_PACKAGE_MANAGER` flag that controlled this and disabled its auto-self-update. Otherwise, we probably need to patch the relevant source code until such a flag is added upstream.

Settings does seem to know that it's a third-party distro, though:
https://github.com/user-attachments/assets/c207ec8c-32b5-48d1-9d7b-867db9d6a411
