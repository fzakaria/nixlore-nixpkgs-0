From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 18 Apr 2026 09:30:54 +0000
Message-ID: <498612.rc3104937927@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3104917966@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3104917966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3104937927
X-GitHub-Login: ccicnce113424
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

~~legacy_390 won't even build on master. I wonder if anyone is actually using this.~~
https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3128664494
```console
       Last 25 log lines:
       >   BTF [M] /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-modeset.ko
       > Skipping BTF generation for /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-modeset.ko due to unavailability of vmlinux
       >   BTF [M] /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-drm.ko
       > Skipping BTF generation for /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-drm.ko due to unavailability of vmlinux
       >   BTF [M] /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-uvm.ko
       > Skipping BTF generation for /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia-uvm.ko due to unavailability of vmlinux
       >   BTF [M] /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia.ko
       > Skipping BTF generation for /build/NVIDIA-Linux-x86_64-390.157/kernel/nvidia.ko due to unavailability of vmlinux
       > make[2]: Leaving directory '/nix/store/jsz39m2zla0akw5kkcfqj86ng10rcf4i-linux-6.12.81-dev/lib/modules/6.12.81/build'
       > make[1]: Leaving directory '/nix/store/jsz39m2zla0akw5kkcfqj86ng10rcf4i-linux-6.12.81-dev/lib/modules/6.12.81/source'
       > Running phase: installPhase
       > {
       >   "file_format_version": "1.0.0",
       >   "ICD": {
       >     "library_path": "/nix/store/vxs4dnapzghdr68q4ni4pdjir9d0pr9m-nvidia-x11-390.157-6.12.81/lib/libnvidia-egl-wayland.so.1"
       >   }
       > }
       > {
       >   "file_format_version": "1.0.0",
       >   "ICD": {
       >     "library_path": "/nix/store/vxs4dnapzghdr68q4ni4pdjir9d0pr9m-nvidia-x11-390.157-6.12.81/lib/libEGL_nvidia.so.0"
       >   }
       > }
       > install: missing file operand
       > Try 'install --help' for more information.
       For full logs, run:
         nix log /nix/store/7fdd3166b2yjclhwzxspwyqybvvy9c9h-nvidia-x11-390.157-6.12.81.drv
```
