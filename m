From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Fri, 10 Apr 2026 10:02:59 +0000
Message-ID: <498612.rc3063541287@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3063541287
X-GitHub-Login: niklaskorz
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

These seem to be removed entirely and not reintroduced elsewhere.

At least for `NV_BUILD_SUPPORTS_HMM` I can indeed not find any evidence it is needed anymore, the open kernel modules suggest [this is now opt-out instead of opt-in](https://github.com/NVIDIA/open-gpu-kernel-modules/blob/db0c4e65c8e34c678d745ddb1317f53f90d1072b/kernel-open/nvidia-uvm/uvm_hmm.c#L28-L49).

`IGNORE_PREEMPT_RT_PRESENCE=1` however still seems to be required to make the drivers work with RT kernel configs (although the fact this needs this env var at all suggests that is not an officially supported use case). That and the error message that is triggered when this is not set: "The NVIDIA driver does not support real-time kernels."
That probably means we shouldn't encourage OOTB usage of these drivers with realtime kernels at least, in which case leaving this out appears fine to me.
