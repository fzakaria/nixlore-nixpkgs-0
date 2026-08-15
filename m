From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 15 Aug 2026 02:42:49 +0000
Message-ID: <524420.rc3788288707@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3788288707
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,322 @@
> [...]
> +        ensureDatabases = [ mergedConfig.DB_DATABASE ];
> +
> +        # Pelican does not support socket auth
> +        initialScript = pkgs.writeText "pelican-mysql-init" ''
> +          CREATE USER IF NOT EXISTS '${mergedConfig.DB_USERNAME}'@'127.0.0.1' IDENTIFIED BY "";
> +          GRANT ALL PRIVILEGES ON `${mergedConfig.DB_DATABASE}`.* TO '${mergedConfig.DB_USERNAME}'@'127.0.0.1';
> +          FLUSH PRIVILEGES;
> +        '';

```suggestion
        ensureUsers = [
          {
            name = mergedConfig.DB_USERNAME;
            ensurePermissions."${mergedConfig.DB_DATABASE}.*" = "ALL PRIVILEGES";
          }
        ];
```
