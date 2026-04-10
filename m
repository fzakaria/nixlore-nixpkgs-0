From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 10:22:59 +0000
Message-ID: <498612.rc3063634385@nixpkgs.nixlore.dev>
In-Reply-To: <498612.rc3063541287@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.rc3063541287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3063634385
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -201,26 +194,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "NV_BUILD_SUPPORTS_HMM=1"
> -      "SYSSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
> -      "SYSOUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> -    ]
> -    ++ lib.optionals stdenv.cc.isClang [
> -      "C_INCLUDE_PATH=${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
> -    ]
> -  );

I reused the part of the build process for open-source modules to build the proprietary modules.
You should be able to find these flags in `kernel-modules.nix`.
