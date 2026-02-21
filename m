From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Sat, 21 Feb 2026 22:06:10 +0000
Message-ID: <491160.rc2836718243@nixpkgs.nixlore.dev>
In-Reply-To: <491160.patch.05aa64cb7c6d@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.patch.05aa64cb7c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2836718243
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra_2019/engine.nix b/pkgs/games/openra_2019/engine.nix
> @@ -61,9 +64,7 @@ stdenv.mkDerivation (
>        )}
>      '';
>  
> -    inherit (engine) pos;
> -    meta = {
> -      inherit (engine) description homepage;
> -    };
> +    meta = packageAttrs.meta // engine.meta;

Does this work? `packageAttrs.meta` could be undefined.
