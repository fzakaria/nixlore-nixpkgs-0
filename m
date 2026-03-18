From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/keycloak: use socket authentication for locally created databases
Date: Wed, 18 Mar 2026 20:54:52 +0000
Message-ID: <501144.patch.67340df57aed@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/67340df57aedd4a205cc885a8e14c0e35cfefb3e
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`createLocally` was silently ignored when `database.host` was changed, so `host = "/run/postgresql"` never created the database (#479508). It also always created the user with a password and connected over TCP, which required `database.passwordFile` (#479948).

Keycloak now connects to the local database through its socket without a password, and `database.host` defaults to the socket path. Existing MySQL and MariaDB users are switched to socket authentication the same way `mysql.nix` does for `root@localhost`. The `standard_conforming_strings` assertion only protected the password quoting and is removed.

`createLocally` now requires `host` to be a socket path and `name` and `username` to be `keycloak`, instead of ignoring them.

The test's escaped password moves to new `-tcp` variants that use an external database over TCP, and the MySQL and MariaDB tests check the user migration.

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/web-apps/keycloak.md   |  23 +--
 nixos/modules/services/web-apps/keycloak.nix  | 157 +++++++++---------
 nixos/tests/keycloak.nix                      | 141 ++++++++++++----
 4 files changed, 200 insertions(+), 123 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 024bf873670e..e50054f31a03 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -358,6 +358,8 @@
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
+- `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require `services.keycloak.database.createLocally = false`.
+
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
 - The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
index d2f15f380945..cd75e60a2434 100644
--- a/nixos/modules/services/web-apps/keycloak.md
+++ b/nixos/modules/services/web-apps/keycloak.md
@@ -24,15 +24,12 @@ instance.
 
 ## Database access {#module-services-keycloak-database}
 
-Keycloak can be used with either PostgreSQL, MariaDB or
-MySQL. Which one is used can be
-configured in [](#opt-services.keycloak.database.type). The selected
-database will automatically be enabled and a database and role
-created unless [](#opt-services.keycloak.database.host) is changed
-from its default of `localhost` or
-[](#opt-services.keycloak.database.createLocally) is set to `false`.
-
-External database access can also be configured by setting
+Keycloak can use PostgreSQL, MariaDB or MySQL, as set by [](#opt-services.keycloak.database.type).
+
+If [](#opt-services.keycloak.database.createLocally) is enabled (the default), the selected database is enabled and a `keycloak` database and user are created. Keycloak connects to it over its Unix socket without a password.
+
+External database access can be configured by setting
+[](#opt-services.keycloak.database.createLocally) to `false` and setting
 [](#opt-services.keycloak.database.host),
 [](#opt-services.keycloak.database.name),
 [](#opt-services.keycloak.database.username),
@@ -43,11 +40,7 @@ and allow the configured database user full access to it.
 
 When connecting over TCP, [](#opt-services.keycloak.database.passwordFile)
 must be set to the path to a file containing the password used
-to log in to the database. If [](#opt-services.keycloak.database.host)
-and [](#opt-services.keycloak.database.createLocally)
-are kept at their defaults, the database role
-`keycloak` with that password is provisioned
-on the local database instance.
+to log in to the database.
 
 ::: {.warning}
 The path should be provided as a string, not a Nix path, since Nix
@@ -131,6 +124,7 @@ should be set to. See the description of
 ## Example configuration {#module-services-keycloak-example-config}
 
 A basic configuration with some custom settings could look like this:
+
 ```nix
 {
   services.keycloak = {
@@ -141,7 +135,6 @@ A basic configuration with some custom settings could look like this:
     initialAdminPassword = "e6Wcm0RrtegMEHl"; # change on first login
     sslCertificate = "/run/keys/ssl_cert";
     sslCertificateKey = "/run/keys/ssl_key";
-    database.passwordFile = "/run/keys/db_password";
   };
 }
 ```
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 664a74abfa83..ee53ae7ac35e 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -164,7 +164,18 @@ in
 
         host = mkOption {
           type = str;
-          default = "localhost";
+          default =
+            if !cfg.database.createLocally then
+              "localhost"
+            else if cfg.database.type == "postgresql" then
+              "/run/postgresql"
+            else
+              "/run/mysqld/mysqld.sock";
+          defaultText = literalMD ''
+            `/run/postgresql` for PostgreSQL or `/run/mysqld/mysqld.sock` for
+            MySQL/MariaDB if [](#opt-services.keycloak.database.createLocally)
+            is enabled, otherwise `localhost`
+          '';
           description = ''
             Hostname of the database to connect to, or the path of a Unix
             socket to connect through using socket authentication.
@@ -174,6 +185,9 @@ in
             socket file itself (e.g. `/run/mysqld/mysqld.sock`). The
             `junixsocket` plugins needed for PostgreSQL and MySQL socket
             connections are added automatically.
+
+            Must be a socket path if
+            [](#opt-services.keycloak.database.createLocally) is enabled.
           '';
         };
 
@@ -235,10 +249,9 @@ in
           type = bool;
           default = true;
           description = ''
-            Whether a database should be automatically created on the
-            local host. Set this to false if you plan on provisioning a
-            local database yourself. This has no effect if
-            services.keycloak.database.host is customized.
+            Whether to create the database and user on the local host. Set
+            this to `false` if you use an external database or provision a
+            local one yourself.
           '';
         };
 
@@ -246,13 +259,8 @@ in
           type = str;
           default = "keycloak";
           description = ''
-            Database name to use when connecting to an external or
-            manually provisioned database; has no effect when a local
-            database is automatically provisioned.
-
-            To use this with a local database, set [](#opt-services.keycloak.database.createLocally) to
-            `false` and create the database and user
-            manually.
+            Name of the database to connect to. Must be `keycloak` if
+            [](#opt-services.keycloak.database.createLocally) is enabled.
           '';
         };
 
@@ -260,13 +268,8 @@ in
           type = str;
           default = "keycloak";
           description = ''
-            Username to use when connecting to an external or manually
-            provisioned database; has no effect when a local database is
-            automatically provisioned.
-
-            To use this with a local database, set [](#opt-services.keycloak.database.createLocally) to
-            `false` and create the database and user
-            manually.
+            Username to connect to the database with. Must be `keycloak` if
+            [](#opt-services.keycloak.database.createLocally) is enabled.
           '';
         };
 
@@ -449,12 +452,13 @@ in
 
   config =
     let
-      # We only want to create a database if we're actually going to
-      # connect to it.
-      databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == "localhost";
-      createLocalPostgreSQL = databaseActuallyCreateLocally && cfg.database.type == "postgresql";
+      # Database connection paths:
+      # - createLocally creates the database and user locally, host must be a socket path
+      # - createLocally = false with a socket path connects through the socket without a password
+      # - createLocally = false with a hostname connects over TCP using passwordFile
+      createLocalPostgreSQL = cfg.database.createLocally && cfg.database.type == "postgresql";
       createLocalMySQL =
-        databaseActuallyCreateLocally
+        cfg.database.createLocally
         && elem cfg.database.type [
           "mysql"
           "mariadb"
@@ -551,11 +555,6 @@ in
             (cfg.database.useSSL && cfg.database.type == "postgresql") -> (cfg.database.caCert != null);
           message = "A CA certificate must be specified (in 'services.keycloak.database.caCert') when PostgreSQL is used with SSL";
         }
-        {
-          assertion =
-            createLocalPostgreSQL -> config.services.postgresql.settings.standard_conforming_strings or true;
-          message = "Setting up a local PostgreSQL db for Keycloak requires `standard_conforming_strings` turned on to work reliably";
-        }
         {
           assertion = cfg.settings.hostname != null || !cfg.settings.hostname-strict or true;
           message = "Setting the Keycloak hostname is required, see `services.keycloak.settings.hostname`";
@@ -586,6 +585,24 @@ in
             for more information.
           '';
         }
+        {
+          assertion = cfg.database.createLocally -> isUnixSocket;
+          message = ''
+            services.keycloak.database.host must be a Unix socket path (starting with /)
+            when services.keycloak.database.createLocally is enabled. To connect over TCP,
+            set services.keycloak.database.createLocally = false.
+          '';
+        }
+        {
+          assertion =
+            cfg.database.createLocally
+            -> cfg.database.name == "keycloak" && cfg.database.username == "keycloak";
+          message = ''
+            services.keycloak.database.name and services.keycloak.database.username must be
+            "keycloak" when services.keycloak.database.createLocally is enabled. To use other
+            names, set services.keycloak.database.createLocally = false.
+          '';
+        }
         {
           assertion = !isUnixSocket -> cfg.database.passwordFile != null;
           message = ''
@@ -623,7 +640,7 @@ in
             ]
           );
 
-          dbName = if databaseActuallyCreateLocally then "keycloak" else cfg.database.name;
+          dbName = cfg.database.name;
           dbProps = if cfg.database.type == "postgresql" then postgresParams else mariadbParams;
 
           unixSocketUrl =
@@ -637,7 +654,7 @@ in
         mkMerge [
           {
             db = if cfg.database.type == "postgresql" then "postgres" else cfg.database.type;
-            db-username = if databaseActuallyCreateLocally then "keycloak" else cfg.database.username;
+            db-username = cfg.database.username;
             db-password = mkIf (cfg.database.passwordFile != null) {
               _secret = cfg.database.passwordFile;
             };
@@ -669,60 +686,52 @@ in
           RemainAfterExit = true;
           User = "postgres";
           Group = "postgres";
-          LoadCredential = [ "db_password:${cfg.database.passwordFile}" ];
         };
         script = ''
           set -o errexit -o pipefail -o nounset -o errtrace
           shopt -s inherit_errexit
 
-          create_role="$(mktemp)"
-          trap 'rm -f "$create_role"' EXIT
-
-          # Read the password from the credentials directory and
-          # escape any single quotes by adding additional single
-          # quotes after them, following the rules laid out here:
-          # https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS
-          db_password="$(<"$CREDENTIALS_DIRECTORY/db_password")"
-          db_password="''${db_password//\'/\'\'}"
-
-          echo "CREATE ROLE keycloak WITH LOGIN PASSWORD '$db_password' CREATEDB" > "$create_role"
-          psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='keycloak'" | grep -q 1 || psql -tA --file="$create_role"
+          psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='keycloak'" | grep -q 1 || psql -tAc 'CREATE ROLE keycloak WITH LOGIN CREATEDB'
           psql -tAc "SELECT 1 FROM pg_database WHERE datname = 'keycloak'" | grep -q 1 || psql -tAc 'CREATE DATABASE "keycloak" OWNER "keycloak"'
         '';
         enableStrictShellChecks = true;
       };
 
-      systemd.services.keycloakMySQLInit = mkIf createLocalMySQL {
-        after = [ "mysql.service" ];
-        before = [ "keycloak.service" ];
-        bindsTo = [ "mysql.service" ];
-        path = [ config.services.mysql.package ];
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = config.services.mysql.user;
-          Group = config.services.mysql.group;
-          LoadCredential = [ "db_password:${cfg.database.passwordFile}" ];
-        };
-        script = ''
-          set -o errexit -o pipefail -o nounset -o errtrace
-          shopt -s inherit_errexit
+      systemd.services.keycloakMySQLInit =
+        let
+          account = "'${cfg.database.username}'@'localhost'";
+          socketPlugin = if cfg.database.type == "mariadb" then "unix_socket" else "auth_socket";
+          identifiedBySocket =
+            if cfg.database.type == "mariadb" then "VIA unix_socket" else "WITH auth_socket";
+        in
+        mkIf createLocalMySQL {
+          after = [ "mysql.service" ];
+          before = [ "keycloak.service" ];
+          bindsTo = [ "mysql.service" ];
+          path = [ config.services.mysql.package ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = config.services.mysql.user;
+            Group = config.services.mysql.group;
+          };
+          script = ''
+            set -o errexit -o pipefail -o nounset -o errtrace
+            shopt -s inherit_errexit
 
-          # Read the password from the credentials directory and
-          # escape any single quotes by adding additional single
-          # quotes after them, following the rules laid out here:
-          # https://dev.mysql.com/doc/refman/8.0/en/string-literals.html
-          db_password="$(<"$CREDENTIALS_DIRECTORY/db_password")"
-          db_password="''${db_password//\'/\'\'}"
-
-          ( echo "SET sql_mode = 'NO_BACKSLASH_ESCAPES';"
-            echo "CREATE USER IF NOT EXISTS 'keycloak'@'localhost' IDENTIFIED BY '$db_password';"
-            echo "CREATE DATABASE IF NOT EXISTS keycloak CHARACTER SET utf8 COLLATE utf8_unicode_ci;"
-            echo "GRANT ALL PRIVILEGES ON keycloak.* TO 'keycloak'@'localhost';"
-          ) | mysql -N
-        '';
-        enableStrictShellChecks = true;
-      };
+            ( echo "CREATE USER IF NOT EXISTS ${account} IDENTIFIED ${identifiedBySocket};"
+              echo "CREATE DATABASE IF NOT EXISTS keycloak CHARACTER SET utf8 COLLATE utf8_unicode_ci;"
+              echo "GRANT ALL PRIVILEGES ON keycloak.* TO ${account};"
+            ) | mysql -N
+
+            plugin="$(mysql -N -e "SELECT plugin FROM mysql.user WHERE user = '${cfg.database.username}' AND host = 'localhost'")"
+            if [[ "$plugin" != ${socketPlugin} ]]; then
+              echo "Switching ${account} from $plugin to ${socketPlugin} authentication"
+              mysql -N -e "ALTER USER ${account} IDENTIFIED ${identifiedBySocket}"
+            fi
+          '';
+          enableStrictShellChecks = true;
+        };
 
       systemd.tmpfiles.settings."10-keycloak" =
         let
diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 8c5227dd443e..6854e1ed103e 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -7,12 +7,20 @@ let
   frontendUrl = "https://${certs.domain}";
 
   keycloakTest =
-    databaseType:
+    {
+      databaseType,
+      tcp ? false,
+    }:
     import ./make-test-python.nix (
       { pkgs, ... }:
       let
+        inherit (pkgs) lib;
         initialAdminPassword = "h4Iho\"JFn't2>iQIR9";
         adminPasswordFile = pkgs.writeText "admin-password" "${initialAdminPassword}";
+        isMySQL = databaseType != "postgresql";
+        dbName = "also_bogus";
+        dbUser = "bogus";
+        dbPassword = ''wzf6\"vO"Cb\nP>p#6;c&o?eu=q'THE'''H''''E'';
       in
       {
         name = "keycloak";
@@ -23,41 +31,72 @@ let
         nodes = {
           keycloak =
             { config, ... }:
-            {
-              virtualisation.memorySize = 2047;
+            lib.mkMerge [
+              {
+                virtualisation.memorySize = 2047;
 
-              security.pki.certificateFiles = [
-                certs.ca.cert
-              ];
+                security.pki.certificateFiles = [
+                  certs.ca.cert
+                ];
 
-              networking.extraHosts = ''
-                127.0.0.1 ${certs.domain}
-              '';
+                networking.extraHosts = ''
+                  127.0.0.1 ${certs.domain}
+                '';
 
-              services.keycloak = {
-                enable = true;
-                settings = {
-                  hostname = certs.domain;
-                  metrics-enabled = true;
-                };
-                inherit initialAdminPassword;
-                sslCertificate = "${certs.${certs.domain}.cert}";
-                sslCertificateKey = "${certs.${certs.domain}.key}";
-                database = {
-                  type = databaseType;
-                  username = "bogus";
-                  name = "also bogus";
-                  passwordFile = "${pkgs.writeText "dbPassword" ''wzf6\"vO"Cb\nP>p#6;c&o?eu=q'THE'''H''''E''}";
+                services.keycloak = {
+                  enable = true;
+                  settings = {
+                    hostname = certs.domain;
+                    metrics-enabled = true;
+                  };
+                  inherit initialAdminPassword;
+                  sslCertificate = "${certs.${certs.domain}.cert}";
+                  sslCertificateKey = "${certs.${certs.domain}.key}";
+                  database = {
+                    type = databaseType;
+                  }
+                  // lib.optionalAttrs tcp {
+                    createLocally = false;
+                    host = "localhost";
+                    name = dbName;
+                    username = dbUser;
+                    passwordFile = "${pkgs.writeText "dbPassword" dbPassword}";
+                  };
+                  plugins = with config.services.keycloak.package.plugins; [
+                    keycloak-discord
+                  ];
                 };
-                plugins = with config.services.keycloak.package.plugins; [
-                  keycloak-discord
+                environment.systemPackages = with pkgs; [
+                  htmlq
+                  jq
                 ];
-              };
-              environment.systemPackages = with pkgs; [
-                htmlq
-                jq
-              ];
-            };
+              }
+              (lib.mkIf tcp {
+                services.postgresql = lib.mkIf (!isMySQL) {
+                  enable = true;
+                  initialScript = pkgs.writeText "keycloak-db.sql" ''
+                    CREATE ROLE ${dbUser} WITH LOGIN PASSWORD ${"$kc$" + dbPassword + "$kc$"};
+                    CREATE DATABASE ${dbName} OWNER ${dbUser};
+                  '';
+                };
+                services.mysql = lib.mkIf isMySQL {
+                  enable = true;
+                  package = if databaseType == "mariadb" then pkgs.mariadb else pkgs.mysql84;
+                  initialScript = pkgs.writeText "keycloak-db.sql" ''
+                    SET sql_mode = 'NO_BACKSLASH_ESCAPES';
+                    CREATE DATABASE ${dbName};
+                    CREATE USER '${dbUser}'@'localhost' IDENTIFIED BY '${
+                      lib.replaceStrings [ "'" ] [ "''" ] dbPassword
+                    }';
+                    GRANT ALL PRIVILEGES ON ${dbName}.* TO '${dbUser}'@'localhost';
+                  '';
+                };
+                systemd.services.keycloak = {
+                  after = [ (if isMySQL then "mysql.service" else "postgresql.target") ];
+                  requires = [ (if isMySQL then "mysql.service" else "postgresql.target") ];
+                };
+              })
+            ];
         };
 
         testScript =
@@ -175,12 +214,46 @@ let
             keycloak.succeed(
                 "curl -sSf -H @auth_header '${frontendUrl}/realms/${realm.realm}/protocol/openid-connect/userinfo' | jq -f ${jqCheckUserinfo}"
             )
+          ''
+          + lib.optionalString tcp ''
+
+            keycloak.succeed("grep -qx 'db-url-host=localhost' /run/keycloak/conf/keycloak.conf")
+          ''
+          + lib.optionalString (isMySQL && !tcp) ''
+
+            ### Socket authentication migration ###
+
+            # Older module versions created a password-authenticated user
+            keycloak.succeed(
+                "systemctl stop keycloak.service",
+                "mysql -N -e \"ALTER USER 'keycloak'@'localhost' IDENTIFIED BY 'legacy'\"",
+                "systemctl restart keycloakMySQLInit.service",
+                "systemctl start keycloak.service",
+            )
+            keycloak.wait_for_unit("keycloak.service")
+            keycloak.wait_for_open_port(443)
+            keycloak.succeed(
+                "mysql -N -e \"SELECT plugin FROM mysql.user WHERE user = 'keycloak' AND host = 'localhost'\" | grep -Ex '(unix|auth)_socket'",
+                "curl -sSf '${frontendUrl}/realms/${realm.realm}'",
+            )
           '';
       }
     );
 in
 {
-  postgres = keycloakTest "postgresql";
-  mariadb = keycloakTest "mariadb";
-  mysql = keycloakTest "mysql";
+  postgres = keycloakTest { databaseType = "postgresql"; };
+  mariadb = keycloakTest { databaseType = "mariadb"; };
+  mysql = keycloakTest { databaseType = "mysql"; };
+  postgres-tcp = keycloakTest {
+    databaseType = "postgresql";
+    tcp = true;
+  };
+  mariadb-tcp = keycloakTest {
+    databaseType = "mariadb";
+    tcp = true;
+  };
+  mysql-tcp = keycloakTest {
+    databaseType = "mysql";
+    tcp = true;
+  };
 }
