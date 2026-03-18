From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 10:40:26 +0000
Message-ID: <500782.rc2952463305@nixpkgs.nixlore.dev>
In-Reply-To: <500782.rc2950240857@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.rc2950240857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2952463305
X-GitHub-Login: paulmiro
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

The `ProtectSystem="strict"` actually makes it impossible to use any value other than the default for cfg.configDir.
I think we have 4 options here:

- remove the configDir option entirely and inline its default value
- change (and perhaps rename to avoid confusion) the option so that it takes the value for StateDirectory directly
- add cfg.configDir to ReadWritePaths
- set ProtectSystem="full"

I'm not really sure which one is the best
