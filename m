From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 04 Feb 2026 11:06:47 +0000
Message-ID: <478011.rc2763444938@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2763444938
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,485 @@
> [...]
> +          environment = env;
> +          script = ''
> +            set -euo pipefail
> +            umask u=rwx,g=,o=
> +
> +            ${pkg}/bin/inventree migrate
> +          '';
> +        };

I'd suggest making use of the [systemd credentials](https://systemd.io/CREDENTIALS/) feature instead of having the `inventree-setup` service.
The advantage of that is that systemd will manage the permissions and the lifetime of the secret files reliably. For example the service accessible secret files will be removed once the service stops.

```suggestion
        systemd.services.inventree-setup = {
          description = "Inventree setup";
          wantedBy = [ "inventree.target" ];
          partOf = [ "inventree.target" ];
          after = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
          requires = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
          before = [
            "inventree-static.service"
            "inventree-server.service"
            "inventree-qcluster.service"
          ];
          serviceConfig = {
            Type = "oneshot";
            User = cfg.user;
            Group = cfg.group;
            RemainAfterExit = true;
            PrivateTmp = true;
          } // lib.optionalAttrs (cfg.database.passwordFile != null) {
            LoadCredential = "db_password:${cfg.database.passwordFile}";
          };
          environment = env;
          script = ''
            set -euo pipefail
            umask u=rwx,g=,o=

            ${lib.optionalString (false) ''
              INVENTREE_DB_PASSWORD="$CREDENTIALS_DIRECTORY/db_password"
            ''} \
            exec ${pkg}/bin/inventree migrate
          '';
```
