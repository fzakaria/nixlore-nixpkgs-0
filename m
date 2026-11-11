From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Wed, 11 Nov 2026 07:55:41 +0000
Message-ID: <583440.rc4535342321@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4535342321
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,229 @@
> [...]
> +        assertion = cfg.redis.createLocally -> cfg.settings.REDIS_HOST == "localhost";
> +        message = "services.ghostfolio.settings.REDIS_HOST must be localhost when services.ghostfolio.redis.createLocally is enabled";
> +      }
> +      {
> +        assertion = cfg.environmentFiles != [ ] || cfg.settings ? JWT_SECRET_KEY;
> +        message = ''
> +          services.ghostfolio requires JWT_SECRET_KEY to be set.
> +          Either provide it via services.ghostfolio.environmentFiles or services.ghostfolio.settings.

It's better not to recommend setting `JWT_SECRET_KEY` directly in the `settings`, as doing so would expose it in the world-readable `/nix/store`.
