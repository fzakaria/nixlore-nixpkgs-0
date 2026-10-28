From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 17:11:18 +0000
Message-ID: <565635.rc4403718542@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4403718542
X-GitHub-Login: RossSmyth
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

I'm not confident this is correct
https://github.com/golang/go/blob/99291162c37ecb701486cf3e93b33d30f1655908/misc/ios/README#L10
