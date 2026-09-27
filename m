From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sun, 27 Sep 2026 14:59:23 +0000
Message-ID: <549682.rc4115808598@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4115808598
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,285 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    services.grimmory.environment = {
> +      BOOKLORE_PORT = mkDefault (toString cfg.port);
> +      DATABASE_URL = mkDefault "jdbc:mariadb://localhost:3306/${cfg.database.name}";

It might be possible to refer to `config.services.mysql.settings.mysqld.port` here, but this seems to not be done anywhere in `nixos/`.

(just an observation, not a request)
