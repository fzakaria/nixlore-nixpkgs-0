From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recurseIntoAttrsWith: init
Date: Fri, 23 Jan 2026 23:55:05 +0000
Message-ID: <482817.rc2723214839@nixpkgs.nixlore.dev>
In-Reply-To: <482817.patch.9f1ea8601a3d@nixpkgs.nixlore.dev>
References: <482817@nixpkgs.nixlore.dev> <482817.patch.9f1ea8601a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482817#discussion_r2723214839
X-GitHub-Login: qweered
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

Cant we at least eval them or is there some kind of issue?
