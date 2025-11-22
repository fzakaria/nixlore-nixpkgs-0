From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 22 Nov 2025 00:46:57 +0000
Message-ID: <439258.rc2551475956@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2550252022@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2550252022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2551475956
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -694,6 +696,22 @@ with haskellLib;
> [...]
> +      !(
> +        isx86
> +        || (isPower64 && isAbiElfv2)
> +        || isAarch64
> +        # https://gitlab.haskell.org/ghc/ghc/-/commit/1c479c01d909c5a234cc17b0b308a400c2e0a6f6
> +        || (lib.versionAtLeast self.ghc.version "9.12.1" && isRiscV64)
> +        # https://gitlab.haskell.org/ghc/ghc/-/commit/652cba7ee71d2ebd0af912fcc218bc0f27237738
> +        || (lib.versionAtLeast self.ghc.version "9.14.1" && isLoongArch64)

No clue, don't have either of these to test. I could try making an unregisterised ppc64 build and see if that passes the tests? But the `ghc`s currently don't expose their `enableRegisterised` to the outside, so that wouldn't be usable here anyway.

Can also drop the version checks and leave it to the platform maintainers to adjust this as necessary.
