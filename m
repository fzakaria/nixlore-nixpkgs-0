From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sun, 15 Feb 2026 18:45:36 +0000
Message-ID: <489947.c3904984277@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3904984277
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for your quick answer!
> 
> Hmm do I have to add it somewhere apart from the let before the patching?
> 
> ```
> # Graphics cards
>   hardware.nvidia = {
>     open = true;
>     nvidiaSettings = true;
>     # START Patch for kernel 6.19 2026-02-15
>     package =
>       let
>         base = config.boot.kernelPackages.nvidiaPackages.latest;
>         cachyos-nvidia-patch = pkgs.fetchpatch {
>           url = "https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/master/nvidia/nvidia-utils/kernel-6.19.patch";
>           sha256 = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
>         };
>         driverAttr = if config.hardware.nvidia.open then "open" else "bin";
>       in
>       base
>       // {
>         ${driverAttr} = base.${driverAttr}.overrideAttrs (oldAttrs: {
>           patches = (oldAttrs.patches or [ ]) ++ [ cachyos-nvidia-patch ];
>         });
>       };
>     # END Patch for kernel 6.19
>     powerManagement = {
>       enable = true;
>     };
>     modesetting.enable = true;
>     prime = {
>       sync.enable = true;
>       amdgpuBusId = "PCI:196:0:0";
>       nvidiaBusId = "PCI:197:0:0";
>     };
>   };
> 
>   services.xserver.videoDrivers = [
>     "nvidia"
>     "amdgpu"
>   ];
> ```

Try using the nvidia driver from nixpkgs-unstable for this patch to work.  I didn't notice this until I just checked, but for 25.11, latest is 580.119.02 while with unstable it's 590.48.01. The cachyos patch is for 590.48.01.
