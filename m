From: "mexisme" <mexisme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 21 Feb 2026 18:07:47 +0000
Message-ID: <489947.c3939184596@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3939184596
X-GitHub-Login: mexisme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like 580.126.18 has been released, with the release highlight "Fixed kernel module build issue with Linux kernel v6.19."
> 
> https://www.nvidia.com/en-gb/drivers/details/264101/
> 
> I'm trying it, now...

It's built and working for me with NixOS 25.11, kernel 6.19.3, and open Nvidia drivers, using:

```nix
hardware.nvidia.package = 
  config.boot.kernelPackages.nvidiaPackages.mkDriver {
    version = "580.126.18";
    sha256_64bit = "sha256-p3gbLhwtZcZYCRTHbnntRU0ClF34RxHAMwcKCSqatJ0="; 
    sha256_aarch64 = "sha256-pruxWQlLurymRL7PbR24NA6dNowwwX35p6j9mBIDcNs=";
    openSha256 = "sha256-1Q2wuDdZ6KiA/2L3IDN4WXF8t63V/4+JfrFeADI1Cjg=";
    settingsSha256 = "sha256-QMx4rUPEGp/8Mc+Bd8UmIet/Qr0GY8bnT/oDN8GAoEI=";
    persistencedSha256 = fakeSha256;
  };
```
