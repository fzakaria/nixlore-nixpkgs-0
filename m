From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 10:17:18 +0000
Message-ID: <500782.rc2952337403@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2950241659@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2950241659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2952337403
X-GitHub-Login: paulmiro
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

This issue is over a year old. I'd assume most users have moved their data to the `config` folder by now. I would advise against changing it back now.
I would however definitely change `/var/lib/seerr/config` to `/var/lib/seerr` here, as seerr will create its own `config` directory under this path anyway. The current path would have the actual data be stored in `/var/lib/seerr/config/config`.
