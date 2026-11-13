From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pelican-panel: add postgresql support
Date: Fri, 13 Nov 2026 09:48:15 +0000
Message-ID: <587585.patch.442c37935e1a@nixpkgs.nixlore.dev>
In-Reply-To: <587585@nixpkgs.nixlore.dev>
References: <587585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587585/commits/442c37935e1af84d9633ce2f3d1493e67a74d9d1
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   9 +
 nixos/modules/services/misc/pelican-panel.md  |  12 ++
 nixos/modules/services/misc/pelican-panel.nix | 170 +++++++++++-------
 3 files changed, 123 insertions(+), 68 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 43b151b88bbe..bd0de6396924 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1028,6 +1028,15 @@
   "module-pelican-panel-reverse-proxy": [
     "index.html#module-pelican-panel-reverse-proxy"
   ],
+  "module-pelican-panel-database": [
+    "index.html#module-pelican-panel-database"
+  ],
+  "module-pelican-panel-database-type": [
+    "index.html#module-pelican-panel-database-type"
+  ],
+  "module-pelican-panel-database-remote-database": [
+    "index.html#module-pelican-panel-database-remote-database"
+  ],
   "module-services-pict-rs": [
     "index.html#module-services-pict-rs"
   ],
diff --git a/nixos/modules/services/misc/pelican-panel.md b/nixos/modules/services/misc/pelican-panel.md
index e9cf714fa02b..d46d7cdb3f2b 100644
--- a/nixos/modules/services/misc/pelican-panel.md
+++ b/nixos/modules/services/misc/pelican-panel.md
@@ -107,3 +107,15 @@ in
   };
 }
 ```
+
+## Database {#module-pelican-panel-database}
+
+### Type {#module-pelican-panel-database-type}
+It is possible to choose between MariaDB and PostgreSQL as database backend.
+The default is MariaDB, but can be changed by setting [](#opt-services.pelican-panel.database.type) to `pgsql`.
+
+### Remote Database {#module-pelican-panel-database-remote-database}
+If you don't want to create the database locally, you can simply set [](#opt-services.pelican-panel.database.createLocally) to `false` and set the environments
+under [](#opt-services.pelican-panel.environment) accordingly.
+As there is no official documentation from the Pelican team, the database config definition may help, see [here](https://github.com/pelican/panel/blob/main/config/database.php).
+
diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 57805036516e..a5aa38fb64a7 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -20,7 +20,6 @@ let
     mkIf
     mkMerge
     optional
-    optionalString
     pipe
     isString
     match
@@ -39,9 +38,9 @@ let
 
     DB_DATABASE = "pelican";
     DB_USERNAME = "pelican";
-    DB_CONNECTION = "mariadb";
-    DB_HOST = "localhost";
-    DB_SOCKET = "/run/mysqld/mysqld.sock";
+    DB_CONNECTION = cfg.database.type;
+    DB_HOST = if (cfg.database.type == "pgsql") then "/var/run/postgresql" else "localhost";
+    DB_SOCKET = if (cfg.database.type == "mariadb") then "/run/mysqld/mysqld.sock" else "";
 
     REDIS_SCHEME = "unix";
     REDIS_PATH = config.services.redis.servers.pelican.unixSocket;
@@ -115,6 +114,26 @@ in
   options.services.pelican-panel = {
     enable = mkEnableOption "Pelican Panel";
 
+    database = {
+      type = mkOption {
+        type = types.enum [
+          "mariadb"
+          "pgsql"
+        ];
+        default = "mariadb";
+        description = "Database used by pelican panel.";
+      };
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          If set to `true` the database gets created locally.
+          If set to `false`, please set the environment variables according to your needs.
+          See more [here](https://github.com/pelican/panel/blob/main/config/database.php).
+        '';
+      };
+    };
+
     webserver = mkOption {
       type = types.enum [
         "caddy"
@@ -191,7 +210,7 @@ in
     };
 
     services = {
-      mysql = {
+      mysql = mkIf (cfg.database.type == "mariadb" && cfg.database.createLocally) {
         enable = true;
         package = pkgs.mariadb;
         ensureDatabases = [ mergedConfig.DB_DATABASE ];
@@ -203,6 +222,17 @@ in
         ];
       };
 
+      postgresql = mkIf (cfg.database.type == "pgsql" && cfg.database.createLocally) {
+        enable = true;
+        ensureDatabases = [ mergedConfig.DB_DATABASE ];
+        ensureUsers = [
+          {
+            name = mergedConfig.DB_USERNAME;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+
       redis.servers.pelican = {
         enable = true;
         group = "pelican";
@@ -253,80 +283,84 @@ in
       };
     };
 
-    systemd = {
-      services = {
-        phpfpm-pelican = {
-          after = [ "pelican-setup.service" ];
-          requires = [ "pelican-setup.service" ];
-        };
-
-        caddy = mkIf (cfg.webserver == "caddy") {
-          after = [ "pelican-setup.service" ];
-          requires = [ "pelican-setup.service" ];
-        };
+    systemd =
+      let
+        dbService = if (cfg.database.type == "mariadb") then "mysql.service" else "postgresql.service";
+      in
+      {
+        services = {
+          phpfpm-pelican = {
+            after = [ "pelican-setup.service" ];
+            requires = [ "pelican-setup.service" ];
+          };
 
-        pelican-setup = {
-          description = "Pelican Panel Setup";
-          wantedBy = [ "multi-user.target" ];
-          after = [
-            "mysql.service"
-            "redis-pelican.service"
-          ];
-          requires = [
-            "mysql.service"
-            "redis-pelican.service"
-          ];
-          before = [
-            "phpfpm-pelican.service"
-            "pelican-queue.service"
-          ]
-          ++ optional (cfg.webserver == "caddy") "caddy.service";
-
-          serviceConfig = {
-            Type = "oneshot";
-            RemainAfterExit = true;
-            ExecStart = setupScript;
+          caddy = mkIf (cfg.webserver == "caddy") {
+            after = [ "pelican-setup.service" ];
+            requires = [ "pelican-setup.service" ];
           };
-        };
 
-        pelican-queue = {
-          description = "Pelican Panel Queue Worker";
-          after = [ "pelican-setup.service" ];
-          requires = [ "pelican-setup.service" ];
-          wantedBy = [ "multi-user.target" ];
-
-          serviceConfig = {
-            User = "pelican";
-            Group = "pelican";
-            WorkingDirectory = "/var/lib/pelican/www";
-            ExecStart = "${php}/bin/php artisan queue:work --tries=3";
-            Restart = "on-failure";
-            RestartSec = "5s";
+          pelican-setup = {
+            description = "Pelican Panel Setup";
+            wantedBy = [ "multi-user.target" ];
+            after = [
+              "redis-pelican.service"
+            ]
+            ++ optional cfg.database.createLocally dbService;
+            requires = [
+              "redis-pelican.service"
+            ]
+            ++ optional cfg.database.createLocally dbService;
+            before = [
+              "phpfpm-pelican.service"
+              "pelican-queue.service"
+            ]
+            ++ optional (cfg.webserver == "caddy") "caddy.service";
+
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+              ExecStart = setupScript;
+            };
           };
-        };
 
-        pelican-scheduler = {
-          description = "Pelican Panel Scheduler";
-          after = [ "pelican-setup.service" ];
+          pelican-queue = {
+            description = "Pelican Panel Queue Worker";
+            after = [ "pelican-setup.service" ];
+            requires = [ "pelican-setup.service" ];
+            wantedBy = [ "multi-user.target" ];
+
+            serviceConfig = {
+              User = "pelican";
+              Group = "pelican";
+              WorkingDirectory = "/var/lib/pelican/www";
+              ExecStart = "${php}/bin/php artisan queue:work --tries=3";
+              Restart = "on-failure";
+              RestartSec = "5s";
+            };
+          };
 
-          serviceConfig = {
-            Type = "oneshot";
-            User = "pelican";
-            Group = "pelican";
-            WorkingDirectory = "/var/lib/pelican/www";
-            ExecStart = "${php}/bin/php artisan schedule:run";
+          pelican-scheduler = {
+            description = "Pelican Panel Scheduler";
+            after = [ "pelican-setup.service" ];
+
+            serviceConfig = {
+              Type = "oneshot";
+              User = "pelican";
+              Group = "pelican";
+              WorkingDirectory = "/var/lib/pelican/www";
+              ExecStart = "${php}/bin/php artisan schedule:run";
+            };
           };
         };
-      };
 
-      timers.pelican-scheduler = {
-        wantedBy = [ "timers.target" ];
-        timerConfig = {
-          OnCalendar = "*-*-* *:*:12";
-          Persistent = true;
+        timers.pelican-scheduler = {
+          wantedBy = [ "timers.target" ];
+          timerConfig = {
+            OnCalendar = "*-*-* *:*:12";
+            Persistent = true;
+          };
         };
       };
-    };
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
