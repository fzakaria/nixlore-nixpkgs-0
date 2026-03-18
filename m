From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 14:30:48 +0000
Message-ID: <500782.rc2953852730@nixpkgs.nixlore.dev>
In-Reply-To: <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2953852730
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -5,37 +5,46 @@
>    ...
>  }:
>  let
> -  cfg = config.services.jellyseerr;
> +  cfg = config.services.seerr;
> +  useNewConfigLocation = lib.versionAtLeast config.system.stateVersion "26.05";
> +  infix = if useNewConfigLocation then "seer" else "jellyseerr";

Nit: This name is super generic. How about something like `stateSlug` or `configSlug` or something like that? Although I guess "slug" is not great if we end up doing `jellyseerr/config` for old users.

I would also stick "default" in there since the user can still override `configDir` and this won't be relevant. (But I think still setting the unused value isn't a big deal).
