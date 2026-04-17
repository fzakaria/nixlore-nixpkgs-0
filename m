From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 11:40:49 +0000
Message-ID: <509346.rc3099965342@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3088216328@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3088216328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3099965342
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      # that secrets never appear in the Nix store.
> +      loadSecrets = optionalString (usePostgres && cfg.database.passwordFile != null) ''
> +        export LD_DB_PASSWORD="$(<${cfg.database.passwordFile})"
> +      '';
> +
> +      # Manage wrapper script installed into the system PATH so administrators can
> +      # run Django management commands as the linkding service user.
> +      linkdingManageScript = pkgs.writeShellScriptBin "linkding-manage" ''

Fixed :heart: I've tested the `linkding-manage` system pacakge and it successfully inherits the environment and is able to connect to the DB
