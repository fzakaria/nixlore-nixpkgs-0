From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Mon, 15 Sep 2025 06:33:42 +0000
Message-ID: <442066.rc2348001728@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2347543637@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2347543637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2348001728
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -32,27 +36,35 @@ let
>        # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
>        { }
>      else
> -      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
> +      mapAttrs (name: _: import (baseDirectory + "/${shard}/${name}/package.nix")) (

That was the first thing I checked when I wrote that line :D. Yes, no change.
