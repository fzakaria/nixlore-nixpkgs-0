From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fleet: init module
Date: Sun, 11 Jan 2026 09:40:09 +0000
Message-ID: <478440.rc2679386351@nixpkgs.nixlore.dev>
In-Reply-To: <478440.rc2679021162@nixpkgs.nixlore.dev>
References: <478440@nixpkgs.nixlore.dev> <478440.rc2679021162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478440#discussion_r2679386351
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fleet.nix b/nixos/modules/services/misc/fleet.nix
> @@ -0,0 +1,239 @@
> [...]
> +    services.fleet.settings = {
> +      mysql = lib.mkIf cfg.createDatabaseLocally {
> +        protocol = "unix";
> +        address = "/run/mysqld/mysqld.sock";
> +      };
> +
> +      redis = lib.mkIf cfg.createRedisLocally {
> +        address = "localhost:${toString config.services.redis.servers.fleet.port}";

Not as of currently, made an issue upstream for it a few days ago. https://github.com/fleetdm/fleet/issues/37980
