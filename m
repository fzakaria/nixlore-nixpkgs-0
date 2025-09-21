From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:10:04 +0000
Message-ID: <442066.rc2366270422@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366270422
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
>      else
>        mapAttrs mkAttrOverridable pkgs;
>  
> +  makeAlias =

Nit: We should call this `mkAlias` for consistency with `mkDerivation`, I think.

Also, I feel that “alias” may be a confusing word in general. `llvmPackages = llvmPackages_21;` is an “alias”, but it’s distinct from both the end‐user `aliases.nix` aliases we have for convenience (like `llvmPackages_latest`), temporary compatibility aliases, and from removed‐package `throw`s. I do not know what a better word would be; maybe having helper functions will reduce the need here.
