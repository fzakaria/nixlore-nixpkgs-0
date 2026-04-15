From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Wed, 15 Apr 2026 17:24:20 +0000
Message-ID: <509346.rc3088216328@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3088216328
X-GitHub-Login: pyrox0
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

Also I'm slightly skeptical of the security of this script, it would probably be better to use `systemd-run` like what nextcloud's `nextcloud-occ` wrapper does(see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/nextcloud.nix#L124)
