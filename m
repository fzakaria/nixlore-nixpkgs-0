From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: enable more systemd sandboxing features for the services
Date: Sat, 21 Feb 2026 12:43:04 +0000
Message-ID: <488057.rc2836152286@nixpkgs.nixlore.dev>
In-Reply-To: <488057.rc2835938535@nixpkgs.nixlore.dev>
References: <488057@nixpkgs.nixlore.dev> <488057.rc2835938535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488057#discussion_r2836152286
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -436,6 +445,11 @@ in
>          SupplementaryGroups = mkIf (cfg.redis.enable && isRedisUnixSocket) [
>            config.services.redis.servers.immich.group
>          ];
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";

Yes I tried on `immich-machine-learning` service but it failed since it tried to access `/proc` for some reason (I don't remember why).
