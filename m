From: "alextzulu" <alextzulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Thu, 23 Apr 2026 05:33:11 +0000
Message-ID: <498612.rc3128544148@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104917966@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104917966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3128544148
X-GitHub-Login: alextzulu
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

> legacy_390 won't even build on master

I noticed here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix
that 390 and 470 don't even have the latest aur patches, so of course they won't build.

For 390 it's "broken = kernel.kernelAtLeast "6.18"" but on the AUR:
https://aur.archlinux.org/packages/nvidia-390xx-dkms
there is a patch for 6.18 and 6.19.
