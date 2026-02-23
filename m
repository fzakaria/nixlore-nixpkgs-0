From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Mon, 23 Feb 2026 00:49:03 +0000
Message-ID: <450453.rc2838726531@nixpkgs.nixlore.dev>
In-Reply-To: <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev> <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#discussion_r2838726531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -345,17 +327,60 @@ in
>          after = [
>            "searx-init.service"
>            "network.target"
> -        ];
> +        ]
> +        ++ (lib.optional cfg.redisCreateLocally "redis-searx.service");

```suggestion
        ++ lib.optional cfg.redisCreateLocally "redis-searx.service";
```
or 

```suggestion
        ++ lib.optionals cfg.redisCreateLocally [ "redis-searx.service" ];
```
