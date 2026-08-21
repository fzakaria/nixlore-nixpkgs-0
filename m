From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Fri, 21 Aug 2026 14:55:12 +0000
Message-ID: <456521.rc3831246333@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805857690@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805857690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3831246333
X-GitHub-Login: 06kellyjac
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

ok, weird they have a whole separate provider block that doesn't work with the db it's intended for lol.
Can we make sure there's a comment explaining this
