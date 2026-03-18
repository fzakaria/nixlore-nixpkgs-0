From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/keycloak: provision local databases with ensureDatabases/ensureUsers
Date: Wed, 18 Mar 2026 20:54:53 +0000
Message-ID: <501144.patch.ce44858bcf10@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/ce44858bcf1084661fca75a3eced5ac775d7c9f8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With no password to set, the init scripts are replaced by `ensureDatabases` and `ensureUsers`, as in most modules. `keycloakPostgreSQLInit` is removed, and `keycloakMySQLInit` is reduced to the user migration and renamed `keycloakMySQLAuthMigration`.

New MySQL and MariaDB databases are created with the server's default character set (utf8mb4), which Keycloak recommends, instead of `utf8`.

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/web-apps/keycloak.nix | 64 ++++++++------------
 nixos/tests/keycloak.nix                     |  2 +-
 2 files changed, 27 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index ee53ae7ac35e..e49d1f158b5d 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -675,29 +675,33 @@ in
           })
         ];
 
-      systemd.services.keycloakPostgreSQLInit = mkIf createLocalPostgreSQL {
-        after = [ "postgresql.target" ];
-        before = [ "keycloak.service" ];
-        bindsTo = [ "postgresql.target" ];
-        path = [ config.services.postgresql.package ];
-        environment.PGPORT = toString config.services.postgresql.settings.port;
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = "postgres";
-          Group = "postgres";
-        };
-        script = ''
-          set -o errexit -o pipefail -o nounset -o errtrace
-          shopt -s inherit_errexit
+      services.postgresql = mkIf createLocalPostgreSQL {
+        enable = mkDefault true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.username;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
 
-          psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='keycloak'" | grep -q 1 || psql -tAc 'CREATE ROLE keycloak WITH LOGIN CREATEDB'
-          psql -tAc "SELECT 1 FROM pg_database WHERE datname = 'keycloak'" | grep -q 1 || psql -tAc 'CREATE DATABASE "keycloak" OWNER "keycloak"'
-        '';
-        enableStrictShellChecks = true;
+      services.mysql = mkIf createLocalMySQL {
+        enable = mkDefault true;
+        package = mkDefault (if cfg.database.type == "mariadb" then pkgs.mariadb else pkgs.mysql84);
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.username;
+            ensurePermissions."${cfg.database.name}.*" = "ALL PRIVILEGES";
+          }
+        ];
       };
 
-      systemd.services.keycloakMySQLInit =
+      # Older versions of this module created the keycloak user with password authentication,
+      # which ensureUsers leaves as is, so switch it to socket authentication once.
+      # This uses the same plugin check and ALTER USER as mysql.nix does for root@localhost.
+      systemd.services.keycloakMySQLAuthMigration =
         let
           account = "'${cfg.database.username}'@'localhost'";
           socketPlugin = if cfg.database.type == "mariadb" then "unix_socket" else "auth_socket";
@@ -719,11 +723,6 @@ in
             set -o errexit -o pipefail -o nounset -o errtrace
             shopt -s inherit_errexit
 
-            ( echo "CREATE USER IF NOT EXISTS ${account} IDENTIFIED ${identifiedBySocket};"
-              echo "CREATE DATABASE IF NOT EXISTS keycloak CHARACTER SET utf8 COLLATE utf8_unicode_ci;"
-              echo "GRANT ALL PRIVILEGES ON keycloak.* TO ${account};"
-            ) | mysql -N
-
             plugin="$(mysql -N -e "SELECT plugin FROM mysql.user WHERE user = '${cfg.database.username}' AND host = 'localhost'")"
             if [[ "$plugin" != ${socketPlugin} ]]; then
               echo "Switching ${account} from $plugin to ${socketPlugin} authentication"
@@ -755,13 +754,10 @@ in
         let
           databaseServices =
             if createLocalPostgreSQL then
-              [
-                "keycloakPostgreSQLInit.service"
-                "postgresql.target"
-              ]
+              [ "postgresql.target" ]
             else if createLocalMySQL then
               [
-                "keycloakMySQLInit.service"
+                "keycloakMySQLAuthMigration.service"
                 "mysql.service"
               ]
             else
@@ -834,14 +830,6 @@ in
           '';
           enableStrictShellChecks = true;
         };
-
-      services.postgresql.enable = mkDefault createLocalPostgreSQL;
-      services.mysql.enable = mkDefault createLocalMySQL;
-      services.mysql.package =
-        let
-          dbPkg = if cfg.database.type == "mariadb" then pkgs.mariadb else pkgs.mysql84;
-        in
-        mkIf createLocalMySQL (mkDefault dbPkg);
     };
 
   meta.doc = ./keycloak.md;
diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 6854e1ed103e..01fc0e46e11c 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -227,7 +227,7 @@ let
             keycloak.succeed(
                 "systemctl stop keycloak.service",
                 "mysql -N -e \"ALTER USER 'keycloak'@'localhost' IDENTIFIED BY 'legacy'\"",
-                "systemctl restart keycloakMySQLInit.service",
+                "systemctl restart keycloakMySQLAuthMigration.service",
                 "systemctl start keycloak.service",
             )
             keycloak.wait_for_unit("keycloak.service")
