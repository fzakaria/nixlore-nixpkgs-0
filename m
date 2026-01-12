From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryuldn: init at 0-unstable-2025-11-10
Date: Mon, 12 Jan 2026 14:26:30 +0000
Message-ID: <458646.rc2682508232@nixpkgs.nixlore.dev>
In-Reply-To: <458646.patch.79fbc86d6cc2@nixpkgs.nixlore.dev>
References: <458646@nixpkgs.nixlore.dev> <458646.patch.79fbc86d6cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458646#discussion_r2682508232
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ryuldn.nix b/nixos/modules/services/networking/ryuldn.nix
> @@ -0,0 +1,139 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = [ cfg.settings.port ];
> +
> +    services.redis.servers.ryuldn = {
> +      enable = cfg.redis.enable;
> +      port = 0;
> +      save = [ ];
> +      settings.loadmodule = [ "${pkgs.redisjson}/lib/librejson.so" ];

Does ldn need the RedisJSON plugin still?

https://redis.io/docs/latest/develop/data-types/json/

> Starting with Redis 8, the JSON data structure is integral to Redis. You don't need to install this module separately.
>
> We no longer release standalone versions of RedisJSON.
>
> See https://github.com/redis/redis

https://github.com/RedisJSON/RedisJSON
