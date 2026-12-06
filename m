From: "bartlomiej-stefanski" <bartlomiej-stefanski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.checked-literals: add preCheck override to fix test suite
Date: Sun, 06 Dec 2026 20:25:00 +0000
Message-ID: <598303.rc4818671572@nixpkgs.nixlore.dev>
In-Reply-To: <598303.rc4818201980@nixpkgs.nixlore.dev>
References: <598303@nixpkgs.nixlore.dev> <598303.rc4818201980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598303#discussion_r4818671572
X-GitHub-Login: bartlomiej-stefanski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2503,6 +2503,15 @@ with haskellLib;
> [...]
> +  # loads CheckedLiterals as a plugin. Point GHC_PACKAGE_PATH at the
> +  # cabal inplace db so the just-built library is visible.
> +  checked-literals = overrideCabal (old: {
> +    preCheck = (old.preCheck or "") + ''
> +      export NIX_GHC_PACKAGE_PATH_FOR_TEST="$PWD/dist/package.conf.inplace:$packageConfDir:"
> +    '';
> +  }) super.checked-literals;
> +

I missed these overrides in `configuration-nix.nix` :/  
One of them is for `ghc-typelits-natnormalise`, which is also a 'clash-lang' repo so indeed this likely will not be temporary.

Moved override to `configuration-nix`.
