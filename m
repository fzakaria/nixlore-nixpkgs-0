From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:11:16 +0000
Message-ID: <456521.rc3805869579@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.b4ae554d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3805869579
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pterodactyl-panel.nix b/nixos/modules/services/web-apps/pterodactyl-panel.nix
> @@ -0,0 +1,748 @@
> [...]
> +        assertion = cfg.mail.password == null || cfg.mail.passwordFile == null;
> +        message = "cannot set both services.pterodactyl.panel.mail.password and services.pterodactyl.panel.mail.passwordFile";
> +      }
> +    ];
> +
> +    services.mysql = lib.optionalAttrs cfg.database.createLocally {
> +      enable = true;
> +      package = pkgs.mariadb;

Not sure we should force set this. Just `lib.mkDefault` should be enough no?
