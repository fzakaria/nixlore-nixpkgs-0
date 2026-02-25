From: "MatthieuGomes" <MatthieuGomes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Wed, 25 Feb 2026 14:46:53 +0000
Message-ID: <489947.c3959755547@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3959755547
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It looks like 580.126.18 has been released, with the release highlight "Fixed kernel module build issue with Linux kernel v6.19."
> > https://www.nvidia.com/en-gb/drivers/details/264101/
> > I'm trying it, now...
> 
> It's built and working for me with NixOS 25.11, kernel 6.19.3, and open Nvidia drivers, using:
> 
> hardware.nvidia.package = 
>   config.boot.kernelPackages.nvidiaPackages.mkDriver {
>     version = "580.126.18";
>     sha256_64bit = "sha256-p3gbLhwtZcZYCRTHbnntRU0ClF34RxHAMwcKCSqatJ0="; 
>     sha256_aarch64 = "sha256-pruxWQlLurymRL7PbR24NA6dNowwwX35p6j9mBIDcNs=";
>     openSha256 = "sha256-1Q2wuDdZ6KiA/2L3IDN4WXF8t63V/4+JfrFeADI1Cjg=";
>     settingsSha256 = "sha256-QMx4rUPEGp/8Mc+Bd8UmIet/Qr0GY8bnT/oDN8GAoEI=";
>     persistencedSha256 = fakeSha256;
>   };

Hi ! I tried this solution, but for some reason I had the same issue previously mentionned here :

> > Just tested this with the patch, for me it works for both the open and the closed version
> > hardware.nvidia = {
> > modesetting.enable = true;
> > powerManagement.enable = true;
> > package =
> > let
> > base = config.boot.kernelPackages.nvidiaPackages.mkDriver {
> > version = "590.48.01";
> > sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
> > openSha256 = "sha256-hECHfguzwduEfPo5pCDjWE/MjtRDhINVr4b1awFdP44=";
> > settingsSha256 = "sha256-4SfCWp3swUp+x+4cuIZ7SA5H7/NoizqgPJ6S9fm90fA=";
> > persistencedSha256 = "";
> > };
> > cachyos-nvidia-patch = pkgs.fetchpatch {
> > url = "https://raw.githubusercontent.com/CachyOS/CachyOS-PKGBUILDS/master/nvidia/nvidia-utils/kernel-6.19.patch";
> > sha256 = "sha256-YuJjSUXE6jYSuZySYGnWSNG5sfVei7vvxDcHx3K+IN4=";
> > };
> > ```
> >         # Patch the appropriate driver based on config.hardware.nvidia.open
> >         driverAttr = if config.hardware.nvidia.open then "open" else "bin";
> >     in
> >     base
> >     // {
> >         ${driverAttr} = base.${driverAttr}.overrideAttrs (oldAttrs: {
> >             patches = (oldAttrs.patches or [ ]) ++ [ cachyos-nvidia-patch ];
> >         });
> >     };
> > 
> > open = true;
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > };
> > Ty cmspam for the patch
> 
> Personnaly, when applying it, I'm unable to open apps like chromium, or vesktop : the app opens, but the GUI doesn't display and I'm having errors in my journalctl :
> 
> ```
> NixOs plasmashell[2410]: error creating screencast "Could not find window id {1cef4f60-7177-4508-85f8-744b294f764c}"
> ```
> 
> Any idea why ?

I dont know to what extent it is related to this build faillure, but if you have any idea, that would be appreciated
