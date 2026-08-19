From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 16:22:21 +0000
Message-ID: <456521.rc3814796775@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805857690@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805857690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3814796775
X-GitHub-Login: PadowYT2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,748 @@
> [...]
> +      ensureDatabases = [ cfg.database.name ];
> +      ensureUsers = [
> +        {
> +          name = cfg.database.user;
> +          ensurePermissions."${cfg.database.name}.*" = "ALL PRIVILEGES";
> +        }
> +      ];
> +    };

The `mariadb` provider has not been tested by the Pterodactyl team and doesn't work due to having strict `GROUP BY` rules, resulting in errors
