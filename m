From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sat, 20 Sep 2025 16:25:46 +0000
Message-ID: <440950.rc2365703567@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.40c739d90b78@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.40c739d90b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2365703567
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
> @@ -5,37 +5,44 @@
> [...]
> +    pipewire
> +    sound-theme-freedesktop
>    ];
>  
> +  preFixup = ''
> +    libcosmicAppWrapperArgs+=(--suffix XDG_DATA_DIRS : "${sound-theme-freedesktop}/share")
> +  '';
> +

Given that upstream has now removed the hardcore path dependency for the sound file and looks it up in `$XDG_DATA_DIRS`, I'm a bit torn between this current approach of wrapping it with `libcosmicAppHook` and between removing the `preFixup` phase entirely from the package definition and setting the `xdg.sounds.enable` NixOS option to `true` in the COSMIC DE's module.
