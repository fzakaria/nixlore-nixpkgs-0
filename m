From: "PadowYT2" <PadowYT2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 17:19:47 +0000
Message-ID: <456521.rc3806344775@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3805857690@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3805857690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806344775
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

The [default provider](https://github.com/pterodactyl/panel/blob/113ea43d0d48f48d567c9d91e4a7d5b5bb8876e3/config/database.php#L19) is `mysql` and it works fine with a MariaDB server, but sure for pushing to just change the provider. Will do some testing before changing
