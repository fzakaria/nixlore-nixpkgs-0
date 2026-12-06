From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/manyfold: init; manyfold: init at 0.153.4
Date: Sun, 06 Dec 2026 12:55:16 +0000
Message-ID: <587670.rc4816842667@nixpkgs.nixlore.dev>
In-Reply-To: <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev> <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670#discussion_r4816842667
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
> @@ -0,0 +1,123 @@
> [...]
> +        REDIS_URL = lib.mkDefault (
> +          if config.services.redis.servers.manyfold.port != 0 then
> +            "redis://127.0.0.1:${toString config.services.redis.servers.manyfold.port}/0"
> +          else
> +            "unix://${config.services.redis.servers.manyfold.unixSocket}"
> +        );
> +      }
> +      // cfg.settings;

nit: i've been burned many times by using `//` instead of `lib.recursiveUpdate`, consider swapping but feel free to ignore :)
