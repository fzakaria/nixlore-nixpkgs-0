From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:27:57 +0000
Message-ID: <544112.rc4160137228@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160137228
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +        NODE_ENV = "production";
> +      }
> +      // optionalAttrs cfg.database.createLocally {
> +        DATABASE_URL = "mysql://scholarsome@localhost/scholarsome?socket=/run/mysqld/mysqld.sock";
> +      }
> +      // optionalAttrs cfg.redis.createLocally {
> +        REDIS_HOST = config.services.redis.servers.scholarsome.bind;
> +        REDIS_PORT = toString cfg.redis.port;

Would be great if this could use the redis unix socket instead, but I guess that's not supported by the application
