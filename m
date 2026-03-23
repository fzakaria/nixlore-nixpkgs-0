From: "axis-esto" <axis-esto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Mon, 23 Mar 2026 23:08:14 +0000
Message-ID: <456521.rc2978116875@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r2978116875
X-GitHub-Login: axis-esto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,696 @@
> [...]
> +        if cfg.redis.createLocally then
> +          config.services.redis.servers.${cfg.redis.name}.unixSocket
> +        else
> +          null;
> +      REDIS_HOST = if cfg.redis.createLocally then null else cfg.redis.host;
> +      REDIS_PORT = if cfg.redis.createLocally then null else cfg.redis.port;
> +      REDIS_PASSWORD = if cfg.redis.passwordFile != null then "@REDIS_PASSWORD@" else cfg.redis.password;
> +

I would suggest you also add something like `RECAPTCHA_ENABLED = cfg.recaptcha.enable;` here, for people that dont want to use this google service.
I tried this locally, and it worked for me.
