From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Thu, 06 Aug 2026 17:49:07 +0000
Message-ID: <514732.rc3730917188@nixpkgs.nixlore.dev>
In-Reply-To: <514732.rc3611176663@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.rc3611176663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3730917188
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

Unfortunately the Makefiles don't properly handle parallel builds: adding `-j$NIX_BUILD_CORES` breaks the build. This derivation isn't the long one though -- the LLVM build dominates the build time.
