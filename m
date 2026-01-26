From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recurseIntoAttrsWith: init
Date: Mon, 26 Jan 2026 17:33:03 +0000
Message-ID: <482817.rc2728564710@nixpkgs.nixlore.dev>
In-Reply-To: <482817.rc2723214839@nixpkgs.nixlore.dev>
References: <482817@nixpkgs.nixlore.dev> <482817.rc2723214839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2728564710
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10305,9 +10305,11 @@ with pkgs;
> [...]
>  
> -  # emacsPackages is exposed on search.nixos.org.
> -  # Also see pkgs/top-level/packages-config.nix
> -  emacsPackages = dontRecurseIntoAttrs emacs.pkgs;
> +  # We want emacsPackages to be visible in search but not be build on hydra
> +  emacsPackages = recurseIntoAttrsWith {
> +    hydra = false;
> +    eval = false;

I just kept them the way they were before, and did not yet do any changes to how they would be evaled.
