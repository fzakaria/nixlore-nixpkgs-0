From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fleet: init module
Date: Sat, 10 Jan 2026 22:09:12 +0000
Message-ID: <478440.rc2679021162@nixpkgs.nixlore.dev>
In-Reply-To: <478440.patch.981a4a76d5bd@nixpkgs.nixlore.dev>
References: <478440@nixpkgs.nixlore.dev> <478440.patch.981a4a76d5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478440#discussion_r2679021162
X-GitHub-Login: SuperSandro2000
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

Can't we use a unix socket?
