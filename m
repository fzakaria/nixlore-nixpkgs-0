From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 08:19:39 +0000
Message-ID: <475922.rc2664071717@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2664071717
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,7 +2531,81 @@ with haskellLib;
> [...]
> +      ; do
> +        mv test/bad/$f test/good/$f
> +      done
> +    '';
> +    patches = (drv.patches or [ ]) ++ [
> +      (pkgs.fetchpatch {
> +        name = "modernize-to-ghc-9.10.3-and-regress-tests-wrt-librsvg";
> +        url = "https://github.com/reanimate/reanimate-svg/pull/49.patch";

This references an unmerged PR, which by itself is [against the contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#fetching-patches). It is still frequently done in haskell-modules, but you will need to reference a URL with a commit hash and not the PR number, the latter is not acceptable due to instability.
