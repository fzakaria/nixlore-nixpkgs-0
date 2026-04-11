From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Sat, 11 Apr 2026 15:37:36 +0000
Message-ID: <498612.rc3068221242@nixpkgs.nixlore.dev>
In-Reply-To: <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev> <498612.patch.c7dfcad894b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3068221242
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
> @@ -39,20 +46,35 @@ stdenv.mkDerivation {
>        "C_INCLUDE_PATH=${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
>      ];
>  
> +  buildTargets = [ "modules" ];
>    installTargets = [ "modules_install" ];
>    enableParallelBuilding = true;
>  
> +  disallowedReferences = [ kernel.dev ];

You could consider using `allowedReferences = [];` since this driver doesn't have any runtime dependencies.
