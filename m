From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:01:30 +0000
Message-ID: <443130.rc2348774909@nixpkgs.nixlore.dev>
In-Reply-To: <443130.patch.fbb0e10e5289@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev> <443130.patch.fbb0e10e5289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#discussion_r2348774909
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2198,6 +2198,70 @@ with haskellLib;
> [...]
> +        (super.stack.overrideScope (
> +          self: super:
> +          let
> +            downgradeCabal =
> +              drv:
> +              lib.pipe drv [
> +                # Since Cabal and Cabal-syntax are in the global package db anyways,
> +                # we can't remove them the available packages, so we pass a constraint.

Reads odd, is this what you meant?

```suggestion
                # Since Cabal and Cabal-syntax are in the global package db anyways,
                # we can't remove the available packages, so we pass a constraint.
```
