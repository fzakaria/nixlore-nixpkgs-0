From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 25 Jun 2026 09:36:21 +0000
Message-ID: <522410.rc3473349389@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.cdb61286b353@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.cdb61286b353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3473349389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wealthfolio.nix b/nixos/modules/services/web-apps/wealthfolio.nix
> @@ -0,0 +1,184 @@
> [...]
> +      };
> +
> +      serviceConfig = {
> +        LoadCredential =
> +          lib.optional (cfg.secretKeyFile != null) "secret_key:${cfg.secretKeyFile}"
> +          ++ lib.optional (cfg.authPasswordHashFile != null) "auth_hash:${cfg.authPasswordHashFile}";
> +
> +        ExecStart = pkgs.writeShellScript "wealthfolio-start" ''

Please use script one option level up instead
