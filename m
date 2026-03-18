From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/keycloak: support Unix sockets for MySQL and MariaDB
Date: Wed, 18 Mar 2026 20:54:50 +0000
Message-ID: <501144.patch.8289b43bd55f@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/8289b43bd55f01b38be6b3224ed0323377bbc2de
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An absolute `database.host` now connects through a Unix socket for MySQL and MariaDB too, using the MariaDB driver's `localSocket` and, for MySQL, junixsocket's socket factory from the new `junixsocket-mysql` plugin. The junixsocket plugins needed for PostgreSQL and MySQL are added automatically instead of having to be listed in `plugins`.

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/web-apps/keycloak.md   | 25 ++--------
 nixos/modules/services/web-apps/keycloak.nix  | 46 +++++++++++++------
 3 files changed, 37 insertions(+), 36 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d626c7d7b85d..024bf873670e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -418,6 +418,8 @@
 
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
 
+- `services.keycloak` can now connect to MySQL and MariaDB over a Unix socket, like PostgreSQL, by setting [](#opt-services.keycloak.database.host) to the socket file. The `junixsocket` plugins are now added automatically whenever `host` is a socket path, so manually added ones can be removed from [](#opt-services.keycloak.plugins).
+
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
 
 - `services.nar-serve.domain` now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
index 7f517858cba9..d2f15f380945 100644
--- a/nixos/modules/services/web-apps/keycloak.md
+++ b/nixos/modules/services/web-apps/keycloak.md
@@ -41,7 +41,7 @@ External database access can also be configured by setting
 appropriate. Note that you need to manually create the database
 and allow the configured database user full access to it.
 
-[](#opt-services.keycloak.database.passwordFile)
+When connecting over TCP, [](#opt-services.keycloak.database.passwordFile)
 must be set to the path to a file containing the password used
 to log in to the database. If [](#opt-services.keycloak.database.host)
 and [](#opt-services.keycloak.database.createLocally)
@@ -56,27 +56,10 @@ paths are copied into the world readable Nix store.
 
 ## Unix socket authentication {#module-services-keycloak-unix-socket}
 
-For PostgreSQL, Keycloak can connect via Unix socket using peer
-authentication, avoiding the need for a database password.
+Keycloak can connect via Unix socket, avoiding the need for a database password.
 
-To use Unix sockets, set [](#opt-services.keycloak.database.host)
-to the PostgreSQL socket directory (e.g., `/run/postgresql`) and
-add the required junixsocket plugins:
-```nix
-{
-  services.keycloak = {
-    database.host = "/run/postgresql";
-    plugins = with pkgs.keycloak.plugins; [
-      junixsocket-common
-      junixsocket-native-common
-    ];
-  };
-}
-```
-
-::: {.note}
-Unix socket authentication is only supported for PostgreSQL.
-:::
+To use Unix sockets with an external database, set [](#opt-services.keycloak.database.host)
+to the socket directory for PostgreSQL (e.g., `/run/postgresql`) or the socket file for MySQL and MariaDB (e.g., `/run/mysqld/mysqld.sock`). The required junixsocket plugins are added automatically.
 
 ## Hostname {#module-services-keycloak-hostname}
 
diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 1be7f974c687..72f63219fca1 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -166,12 +166,14 @@ in
           type = str;
           default = "localhost";
           description = ''
-            Hostname of the database to connect to.
-
-            For PostgreSQL, this can also be a path to a Unix socket
-            directory (e.g., `/run/postgresql`) to use peer authentication.
-            This requires adding `junixsocket-common` and `junixsocket-native-common`
-            to [](#opt-services.keycloak.plugins).
+            Hostname of the database to connect to, or the path of a Unix
+            socket to connect through using socket authentication.
+
+            For PostgreSQL, a socket path is the directory containing the
+            socket (e.g. `/run/postgresql`). For MySQL and MariaDB, it is the
+            socket file itself (e.g. `/run/mysqld/mysqld.sock`). The
+            `junixsocket` plugins needed for PostgreSQL and MySQL socket
+            connections are added automatically.
           '';
         };
 
@@ -265,8 +267,8 @@ in
           description = ''
             The path to a file containing the database password.
 
-            Not required when using Unix socket authentication (peer auth)
-            by setting `host` to a socket path like `/run/postgresql`.
+            Not required if [](#opt-services.keycloak.database.host) is a Unix
+            socket path.
           '';
         };
       };
@@ -446,6 +448,7 @@ in
           "mysql"
           "mariadb"
         ];
+      isUnixSocket = hasPrefix "/" cfg.database.host;
 
       mySqlCaKeystore = pkgs.runCommand "mysql-ca-keystore" { } ''
         ${pkgs.jre}/bin/keytool -importcert -trustcacerts -alias MySQLCACert -file ${cfg.database.caCert} -keystore $out -storepass notsosecretpassword -noprompt
@@ -518,7 +521,16 @@ in
           ++ (with cfg.package.plugins; [
             quarkus-systemd-notify
             quarkus-systemd-notify-deployment
-          ]);
+          ])
+          # the MariaDB driver supports Unix sockets natively
+          ++ optionals (isUnixSocket && cfg.database.type != "mariadb") (
+            with cfg.package.plugins;
+            [
+              junixsocket-common
+              junixsocket-native-common
+            ]
+            ++ optionals (cfg.database.type == "mysql") [ junixsocket-mysql ]
+          );
       };
     in
     mkIf cfg.enable {
@@ -564,10 +576,10 @@ in
           '';
         }
         {
-          assertion = cfg.database.passwordFile != null || hasPrefix "/" cfg.database.host;
+          assertion = !isUnixSocket -> cfg.database.passwordFile != null;
           message = ''
-            services.keycloak.database.passwordFile must be set unless using
-            Unix socket authentication (host starting with /).
+            services.keycloak.database.passwordFile must be set when connecting over TCP
+            (services.keycloak.database.host not starting with /).
           '';
         }
       ];
@@ -603,9 +615,13 @@ in
           dbName = if databaseActuallyCreateLocally then "keycloak" else cfg.database.name;
           dbProps = if cfg.database.type == "postgresql" then postgresParams else mariadbParams;
 
-          # Unix socket connection requires junixsocket library and special JDBC URL
-          isUnixSocket = hasPrefix "/" cfg.database.host;
-          unixSocketUrl = "jdbc:postgresql://localhost/${dbName}?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=${cfg.database.host}/.s.PGSQL.${toString cfg.database.port}&sslMode=disable";
+          unixSocketUrl =
+            {
+              postgresql = "jdbc:postgresql://localhost/${dbName}?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=${cfg.database.host}/.s.PGSQL.${toString cfg.database.port}&sslMode=disable";
+              mariadb = "jdbc:mariadb://address=(localSocket=${cfg.database.host})/${dbName}";
+              mysql = "jdbc:mysql://localhost/${dbName}?socketFactory=org.newsclub.net.mysql.AFUNIXDatabaseSocketFactoryCJ&junixsocket.file=${cfg.database.host}&sslMode=DISABLED";
+            }
+            .${cfg.database.type};
         in
         mkMerge [
           {
