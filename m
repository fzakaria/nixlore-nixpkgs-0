From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Thu, 01 Oct 2026 20:10:50 +0000
Message-ID: <544112.rc4159976675@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r4159976675
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,281 @@
> [...]
> +          You may use either of:
> +            - `services.scholarsome.environmentFile`
> +              (prefer this one to avoid writing secrets to the Nix store)
> +            - `services.scholarsome.settings`
> +        '';
> +      }
> +      {
> +        assertion = !cfg.redis.createLocally -> cfg.redis.port == redisDefaultPort;

IMO `the redis.port` option should simply *always* do the right thing and set the corresponding environment variable for the service. If `redis.createLocally` is *also* true, then it is additionally used for the locally created redis instance. This way you wouldn't need this assertion at all.
