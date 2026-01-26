From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Mon, 26 Jan 2026 12:55:31 +0000
Message-ID: <475922.rc2727506760@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2727506760
X-GitHub-Login: maralorn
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

Why do you need to remove it? Because otherwise the patch doesn’t apply? Maybe better to modify the patch then?
