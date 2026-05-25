From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Mon, 25 May 2026 13:22:40 +0000
Message-ID: <512046.rc3298383977@nixpkgs.nixlore.dev>
In-Reply-To: <512046.rc3296905544@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.rc3296905544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3298383977
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/funkwhale/default.nix b/nixos/tests/web-apps/funkwhale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +          };
> +        };
> +
> +        services.typesense = {
> +          enable = true;
> +          settings.server.api-address = "localhost";
> +          apiKeyFile = pkgs.writeText "surely-not-in-store" "publicly-secret-key";
> +        };

> It is optional from what I can see.

If so, the module should only wait for the service if it's enabled:

```nix
            after = [
              "typesense.service"
            ]
            ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" ]
            ++ lib.optionals cfg.createRedisLocally [ "redis-funkwhale.service" ];
```
