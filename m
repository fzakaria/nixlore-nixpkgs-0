From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 11 Apr 2026 15:18:03 +0000
Message-ID: <498612.rc3068200637@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.78f6ee7ba2ff@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.78f6ee7ba2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3068200637
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -95,20 +90,16 @@ installPhase() {
> [...]
>  
> -            if [[ -f "$i/share/egl/egl_external_platform.d/15_nvidia_gbm.json" ]]; then
> -              mkdir -p $i/lib/gbm
> -              ln -s $i/lib/libnvidia-allocator.so $i/lib/gbm/nvidia-drm_gbm.so
> -            fi
> +            # Wayland/GBM
> +            mkdir -p $i/lib/gbm
> +            ln -s $i/lib/libnvidia-allocator.so $i/lib/gbm/nvidia-drm_gbm.so

I believe this breaks the drivers before 495, since gbm wasn't supported at that point.
Checking for allocator doesn't work either, since that was added in 440.

Perhaps check for the presence of `nvidia_gbm.json` in the source directory?, even if that file isn't used in the build anymore
