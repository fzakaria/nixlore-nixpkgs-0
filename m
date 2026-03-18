From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 00:40:45 +0000
Message-ID: <500782.rc2950240857@nixpkgs.nixlore.dev>
In-Reply-To: <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2950240857
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -44,7 +52,7 @@ in
>        };
>        serviceConfig = {
>          Type = "exec";
> -        StateDirectory = "jellyseerr";
> +        StateDirectory = if useNewConfigLocation then "seerr" else "jellyseerr";

This is a bit odd. If the user manually updates `configDir` it won't be set. But maybe that is ok? It is the user's responsibility if they adjust `configDir`? But there will be no way to avoid the empty directory from being created. Maybe this slug should be the main option and `configDir` is computed based on this value?
