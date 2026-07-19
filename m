From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Sun, 19 Jul 2026 19:10:56 +0000
Message-ID: <514732.rc3611185772@nixpkgs.nixlore.dev>
In-Reply-To: <514732.rc3611176663@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.rc3611176663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3611185772
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -1,99 +1,85 @@
> [...]
>      mkdir -pv $out
> -    cp -rv bin lib $out
> -
> -    cd $out/bin
> -    for i in *; do
> -      sed -i "2iSMLNJ_HOME=$out/" $i
> -    done
> +    ./build.sh

The parallelizable part of `./build.sh` are the calls to `make` -- does `stdenv.mkDerivation` set `MAKEFLAGS=-j$NIX_BUILD_CORES` for us or does that need to be done manually?
