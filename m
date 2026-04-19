From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sun, 19 Apr 2026 20:50:00 +0000
Message-ID: <498612.rc3107490099@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104917966@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104917966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3107490099
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,10 +394,49 @@ in
> [...]
> -            extraPackages = [ nvidia_x11.out ];
> -            extraPackages32 = [ nvidia_x11.lib32 ];
> -          };
> +          hardware.graphics =
> +            let
> +              icd = [
> +                "egl-gbm"
> +                "egl-wayland"

It definitely is still enabled for mutter: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/mu/mutter/package.nix#L94 explicitly for nvidia 470.

I've still got a 680 somewhere, but it'll be a bit before I've got time to verify that driver.
