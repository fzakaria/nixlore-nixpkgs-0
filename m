From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Sun, 01 Mar 2026 10:08:55 +0000
Message-ID: <495256.rc2868756526@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2868756526
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,143 @@
> [...]
> +      // {
> +        PORT = toString cfg.port;
> +        LISTEN_INADDR_ANY = if cfg.listenAnyAddr then "1" else "0";
> +      }
> +      // lib.optionalAttrs cfg.redis.enable {
> +        CACHE_TYPE = "redis";
> +        REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
> +      };

How about reordering into this so that users can always override options set by the module?

```suggestion
      environment = {
        NO_LOGFILES = "1";
        PORT = toString cfg.port;
        LISTEN_INADDR_ANY = if cfg.listenAnyAddr then "1" else "0";
      }
      // lib.optionalAttrs cfg.redis.enable {
        CACHE_TYPE = "redis";
        REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
      }
      // cfg.environment;
```
