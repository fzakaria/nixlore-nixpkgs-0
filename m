From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Thu, 08 Oct 2026 03:37:07 +0000
Message-ID: <549682.rc4214321710@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4115808598@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4115808598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4214321710
X-GitHub-Login: kraftnix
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

i changed the database option to allow using external hosts/ports and specifically choose to create the database locally (default true)
