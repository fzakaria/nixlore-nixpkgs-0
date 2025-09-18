From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:40:47 +0000
Message-ID: <439258.rc2359665541@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359665541
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +    # This is done for the benefit of Hydra, so `packagePlatforms`
> +    # won't return any platforms that would cause an evaluation
> +    # failure for `pkgsMusl.haskell.compiler.ghc922Binary`, as
> +    # long as the evaluator runs on a platform that supports
> +    # `pkgsMusl`.
> +    platforms = builtins.attrNames ghcBinDists.${distSetName};
> +    teams = [ lib.teams.haskell ];
> +    broken = !(import ./common-have-ncg.nix { inherit lib stdenv version; });

This can be removed if we don't need LLVM (see above).
