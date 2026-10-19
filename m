From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:35:56 +0000
Message-ID: <573013.rc4319118723@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319118723
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +            "network.target"
> +          ]
> +          ++ lib.optional cfg.database.createLocally systemdCfg.postgresql.name
> +          ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;
> +
> +          wants =
> +            lib.optional cfg.database.createLocally systemdCfg.postgresql.name
> +            ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;

```suggestion
          ++ lib.optional cfg.database.createLocally "postgresql.target"
          ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;

          requires =
            lib.optional cfg.database.createLocally "postgresql.target"
            ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;
```

* `wants` -> `requires` to make this a hard requirement
* `ensureDatabases`/`ensureUsers` run in `postgresql-setup.service`, so this alone can cause a race, `postgresql.target` would cover both (this is what other modules e.g. immich do)
