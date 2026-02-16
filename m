From: "megabyte6" <megabyte6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Mon, 16 Feb 2026 06:21:52 +0000
Message-ID: <489947.c3906668422@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3906668422
X-GitHub-Login: megabyte6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested this with the patch, for me it works for both the open and the closed version
> 
> hardware.nvidia = {
>     modesetting.enable = true;
>     powerManagement.enable = true;
>     package =
>         let
>             base = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>                 version = "590.48.01";
>                 sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
>                 openSha256 = "sha256-hECHfguzwduEfPo5pCDjWE/MjtRDhINVr4b1awFdP44=";
>                 settingsSha256 = "sha256-4SfCWp3swUp+x+4cuIZ7SA5H7/NoizqgPJ6S9fm90fA=";
>                 persistencedSha256 = "";
>             };
>             cachyos-nvidia-patch = pkgs.fetchpatch {
>                 url = "https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/master/nvidia/nvidia-utils/kernel-6.19.patch";
>                 sha256 = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
>             };
> 
>             # Patch the appropriate driver based on config.hardware.nvidia.open
>             driverAttr = if config.hardware.nvidia.open then "open" else "bin";
>         in
>         base
>         // {
>             ${driverAttr} = base.${driverAttr}.overrideAttrs (oldAttrs: {
>                 patches = (oldAttrs.patches or [ ]) ++ [ cachyos-nvidia-patch ];
>             });
>         };
> 
>     open = true;
> };
> Ty cmspam for the patch

@Mr-Stoneman thank you so much for this! I'm new to Nix, so I did not understand how to use a particular version of the package. This helped a ton!
