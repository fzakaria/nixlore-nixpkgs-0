From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 18:36:03 +0000
Message-ID: <565635.rc4404592884@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4403718542@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4403718542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4404592884
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -108,8 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>      export PATH=$(pwd)/bin:$PATH
>  
>      ${lib.optionalString isCross ''
> -      # Independent from host/target, CC should produce code for the building system.
> -      # We only set it when cross-compiling.
> +      # "Command line to run to compile C code for GOHOSTARCH."
>        export CC=${buildPackages.stdenv.cc}/bin/cc

I think that that line refers to the fact that CC_FOR_TARGET falls back to CC, as described in `make.bash`:
```
# CC: Command line to run to compile C code for GOHOSTARCH.
# Default is "gcc". Also supported: "clang".
#
# CC_FOR_TARGET: Command line to run to compile C code for GOARCH.
# This is used by cgo. Default is CC.
```
The iOS-specific docs also haven't been touched in six years, it wouldn't shock me at all if they've bitrotten, I can't imagine it's a common platform for the toolchain...
