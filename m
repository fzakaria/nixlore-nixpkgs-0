From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 00:41:05 +0000
Message-ID: <500782.rc2950241659@nixpkgs.nixlore.dev>
In-Reply-To: <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.patch.9554143746e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2950241659
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -5,37 +5,45 @@
> [...]
> -      description = "The port which the Jellyseerr web UI should listen to.";
> +      description = "The port which the Seerr web UI should listen to.";
>      };
>  
>      configDir = lib.mkOption {
>        type = lib.types.path;
> -      default = "/var/lib/jellyseerr/config";
> +      default = if useNewConfigLocation then "/var/lib/seerr/config" else "/var/lib/jellyseerr";

This removes the `config` from the old value. Is that intentional?
