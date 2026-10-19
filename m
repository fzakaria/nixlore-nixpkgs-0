From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Mon, 19 Oct 2026 11:05:32 +0000
Message-ID: <519313.rc4313072905@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc4307175773@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc4307175773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4313072905
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -127,8 +128,8 @@ stdenv.mkDerivation {
>            hash = "sha256-wKuO5CUTUuwYvsP46Pz+6fI0yxLNpZv8qlbL0TFkEFE=";
>          });
>  
> -  postPatch = lib.optionalString nvidia_x11.useProfiles ''
> -    sed -i 's,/usr/share/nvidia/,${nvidia_x11.bin}/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c
> +  postPatch = lib.optionalString useProfiles ''
> +    sed -i 's,/usr/share/nvidia/,/run/current-system/sw/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c

Done. The lookup walks `g_get_system_data_dirs()` for the file name instead of naming a path, so the package no longer mentions NixOS and has no store dependency on the driver. `environment.pathsToLink` still brings the share directory into the profile, which is how it reaches `XDG_DATA_DIRS`. The patch is written so it can go upstream.
