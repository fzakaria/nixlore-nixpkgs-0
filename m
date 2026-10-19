From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:29:26 +0000
Message-ID: <573013.rc4319064284@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319064284
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +
> +            DATABASE_URL =
> +              if cfg.database.createLocally then
> +                "postgresql://${cfg.database.name}@localhost:${toString config.services.postgresql.settings.port}/${cfg.database.name}?host=/run/postgresql&connection_limit=5&pool_timeout=10"
> +              else
> +                "postgresql://${cfg.database.user}${
> +                  lib.optionalString (cfg.database.password != null) ":${cfg.database.password}"
> +                }@${cfg.database.host}:${toString cfg.database.port}/${cfg.database.name}";

```suggestion
                "postgresql://${cfg.database.user}@localhost:${toString config.services.postgresql.settings.port}/${cfg.database.name}?host=/run/postgresql&connection_limit=5&pool_timeout=10"
              else
                "postgresql://${cfg.database.user}@${cfg.database.host}:${toString cfg.database.port}/${cfg.database.name}";
```

* `database.user` has no effect when `createLocally` is on
* password goes away (see above)
