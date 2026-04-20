From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 20 Apr 2026 08:33:51 +0000
Message-ID: <498612.rc3109294473@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104917966@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104917966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3109294473
X-GitHub-Login: ShadowRZ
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

@Kiskae I have a Lenovo Legion Y7000P 2022 with NVIDIA GeForce RTX 3050 Ti Laptop, and I can use the BIOS to configure it to use NVIDIA card only
With this PR's code applied on top of Nixpkgs commit `f731538cdf1410a3c53d3a75a6a1142afc08e3af`, I couldn't get the GNOME Shell to run on the EGLStreams, it'll just run using software rendering (but apps can run on the NVIDIA card)

Without this PR's changes, while It seems that GNOME Shell was run on the NVIDIA card (per `nvidia-smi` output), I can't open any application as it will cause GNOME Shell to crash, Logs: https://fars.ee/TacI
