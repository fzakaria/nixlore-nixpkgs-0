From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: add HIP RT support; improve HIP support; rocmPackages.hiprt: fix wrong lib paths
Date: Wed, 10 Sep 2025 06:34:22 +0000
Message-ID: <441511.rc2335701019@nixpkgs.nixlore.dev>
In-Reply-To: <441511.patch.9e2ef7a8e93d@nixpkgs.nixlore.dev>
References: <441511@nixpkgs.nixlore.dev> <441511.patch.9e2ef7a8e93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441511#discussion_r2335701019
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprt/default.nix b/pkgs/development/rocm-modules/6/hiprt/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      g++ contrib/easy-encryption/cl.cpp -o contrib/easy-encryption/bin/linux/ee64 #replacing prebuilt binary
> +    substituteInPlace contrib/Orochi/contrib/hipew/src/hipew.cpp --replace-fail '"/opt/rocm/hip/lib/' '"${clr}/lib'
> +    substituteInPlace hiprt/hiprt_libpath.h --replace-fail '"/opt/rocm/hip/lib/' '"${clr}/lib/'

ah! I just realized I've added the HIP library path in the nix shell that I used for running the hiprt examples. That why I didn't notice the missing libraries back then.
Thanks for fixing it 👍
