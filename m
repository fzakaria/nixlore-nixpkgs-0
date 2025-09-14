From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 14 Sep 2025 19:55:31 +0000
Message-ID: <442066.rc2347543637@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2347543637
X-GitHub-Login: pbsds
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

I fear touching this may affect `meta.position`, `meta.maintainersPosition` or `meta.teamsPosition`. Could you check if that is the case?
