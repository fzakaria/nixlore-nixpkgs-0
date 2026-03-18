From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 09:27:40 +0000
Message-ID: <500782.rc2952059154@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2950241659@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2950241659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2952059154
X-GitHub-Login: nicdumz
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

yes, see https://github.com/NixOS/nixpkgs/issues/372423 . This was recently changed on unstable and seems incorrect . We can change behind a gate, but probably shouldnt otherwise.
