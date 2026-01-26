From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Mon, 26 Jan 2026 14:36:02 +0000
Message-ID: <475922.rc2727855016@nixpkgs.nixlore.dev>
In-Reply-To: <475922.rc2727506760@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.rc2727506760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2727855016
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2529,9 +2529,93 @@ with haskellLib;
> [...]
> +      pkgs.librsvg
> +      pkgs.pango
> +    ];
> +  }) super.reanimate-svg;
> +
> +  # 2026-01-06: modernize to GHC 9.10.3
> +  reanimate = overrideCabal (drv: {
> +    # file in Hackage but not on github, need to remove here

> better to modify the patch

That specific file is [not on GitHub](https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2665594590), but still in Hackage where Nix pulls the source code from, so I can't remove it in a patch converted from a GitHub PR. Unless you would prefer I manually add such a patch to `patches`, or git init `reanimate` from said tarball and patch from there?
