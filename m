From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 16:54:59 +0000
Message-ID: <475922.rc2665594590@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2664076316@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2664076316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2665594590
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,7 +2531,81 @@ with haskellLib;
> [...]
> +  }) super.reanimate-svg;
> +
> +  # 2025-12-30: modernize to GHC 9.10.3
> +  reanimate = overrideCabal (drv: {
> +    # patch doesn't work on removing files
> +    prePatch = drv.prePatch or "" + ''
> +      rm -f examples/decompose.hs
> +    '';

It turns out that this file is in Hackage, thus I need to remove it, but is [not in the relevant 1.1.6.0 commit in GitHub](https://github.com/reanimate/reanimate/commit/f58a00e56a0209ee97763a1dc0b5e523435fd62e). Even back to 1.1.5.0 [there is nothing](https://github.com/reanimate/reanimate/tree/8375edaaf5eac0a52317818b9fae58fc002a7122/examples). 

To answer your question, though, I wrote that comment assuming it would not be possible because I could not rename files via patch. The large `prePatch` command in `reanimate-svg` was due to files not transferring between `good` and `bad` in my patch. I confimed this via a local `nix-build --no-out-link -A haskellPackages.reanimate-svg -K` and browsing the unmoved files in the failed build directory. 

Perhaps it is possible to remove a file via patch, but since `decompose.hs` does not exist in GH, I wouldn't know if removing files via patch works or not.
