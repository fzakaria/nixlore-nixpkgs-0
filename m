From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.checked-literals: add preCheck override to fix test suite
Date: Sun, 06 Dec 2026 18:39:46 +0000
Message-ID: <598303.rc4818201980@nixpkgs.nixlore.dev>
In-Reply-To: <598303@nixpkgs.nixlore.dev>
References: <598303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598303#discussion_r4818201980
X-GitHub-Login: wolfgangwalther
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

This change should be in `configuration-nix.nix` instead, since it's, to my understanding, not a temporary thing that will go away after a package update or so.

There are two other instances of very similar code in that file, too.
