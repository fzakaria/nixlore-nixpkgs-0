From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:17:42 +0000
Message-ID: <544112.rc4160040132@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4160040132
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +        '';
> +      }
> +      {
> +        assertion = !cfg.redis.createLocally -> cfg.redis.port == redisDefaultPort;
> +        message = "When `createLocally` is disabled, please specify the port to your own Redis instance using `services.scholarsome.settings.REDIS_PORT` or `services.scholarsome.environmentFile` instead of `services.scholarsome.redis.port`.";
> +      }
> +      {
> +        assertion = !cfg.redis.createLocally -> cfg.redis.passwordFile == null;

same as above
