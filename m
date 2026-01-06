From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 08:19:59 +0000
Message-ID: <475922.rc2664072513@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2664072513
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,7 +2531,81 @@ with haskellLib;
> [...]
> +      rm -f examples/decompose.hs
> +    '';
> +    patches = (drv.patches or [ ]) ++ [
> +      # https://github.com/reanimate/reanimate/pull/319
> +      # variant of PR https://github.com/reanimate/reanimate/pull/317
> +      (pkgs.fetchpatch {
> +        name = "modernize-to-ghc-9.10.3";
> +        url = "https://github.com/reanimate/reanimate/pull/319.patch";

Same as the other comment.
