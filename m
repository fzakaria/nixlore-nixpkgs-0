From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] securo: init at 0.23.0, nixos/securo: init module, nixos/tests/securo: init tests
Date: Sun, 25 Oct 2026 22:43:45 +0000
Message-ID: <533641.rc4372796462@nixpkgs.nixlore.dev>
In-Reply-To: <533641.rc4372088327@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev> <533641.rc4372088327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641#discussion_r4372796462
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/securo.nix b/nixos/modules/services/web-apps/securo.nix
> @@ -0,0 +1,552 @@
> [...]
> +      "postgresql+asyncpg://${cfg.database.user}@${cfg.database.host}:${toString cfg.database.port}/${cfg.database.name}";
> +
> +  redisUrl = "redis://${cfg.redis.host}:${toString cfg.redis.port}/${toString cfg.redis.database}";
> +
> +  commonEnv = {
> +    DEBUG = lib.boolToString cfg.debug;
> +    FRONTEND_URL = cfg.frontend.url;
> +    STORAGE_LOCAL_PATH = "${cfg.dataDir}/attachments";

Good point! Since I haven’t set those up yet, I haven’t configured them.

All updated! :D
