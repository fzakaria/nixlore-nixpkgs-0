From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/windmill: Fix database setup config
Date: Fri, 12 Sep 2025 13:09:21 +0000
Message-ID: <442367.patch.d37a03eb5aeb@nixpkgs.nixlore.dev>
In-Reply-To: <442367@nixpkgs.nixlore.dev>
References: <442367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442367/commits/d37a03eb5aebba58bd0ccb11f6f4a62133f9c45d
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Postgresql db-init procedure changed with a separate unit for initialisation.
This commit makes the windmill configuration conformant again.
---
 nixos/modules/services/web-apps/windmill.nix | 108 +++++++++++++------
 1 file changed, 73 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/services/web-apps/windmill.nix b/nixos/modules/services/web-apps/windmill.nix
index 80d246a9c6b2..66b38a99a060 100644
--- a/nixos/modules/services/web-apps/windmill.nix
+++ b/nixos/modules/services/web-apps/windmill.nix
@@ -91,6 +91,16 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> cfg.database.name == cfg.database.user;
+        message = ''
+          Automatically provisioning the windmill database requires both database name and database user to be equal. '${cfg.database.name}' != '${cfg.database.user}'
+          To fix this problem, assign the same value to both options services.windmill.database.{name,user}.
+        '';
+      }
+    ];
+
     services.postgresql = lib.optionalAttrs (cfg.database.createLocally) {
       enable = lib.mkDefault true;
 
@@ -101,7 +111,6 @@ in
           ensureDBOwnership = true;
         }
       ];
-
     };
 
     systemd.services =
@@ -112,7 +121,6 @@ in
           # using the same user to simplify db connection
           User = cfg.database.user;
           ExecStart = "${pkgs.windmill}/bin/windmill";
-
           Restart = "always";
         }
         // lib.optionalAttrs useUrlPath {
@@ -129,41 +137,71 @@ in
           };
       in
       {
+        windmill-initdb = lib.mkIf cfg.database.createLocally {
+          description = "Windmill database setup";
+          requires = [ "postgresql.target" ];
+          after = [ "postgresql.target" ];
+          requiredBy =
+            [ ]
+            ++ (lib.optionals config.systemd.services.windmill-server.enable [ "windmill-server.service" ])
+            ++ (lib.optionals config.systemd.services.windmill-worker.enable [ "windmill-worker.service" ])
+            ++ (lib.optionals config.systemd.services.windmill-worker-native.enable [
+              "windmill-worker-native.service"
+            ]);
+          before =
+            [ ]
+            ++ (lib.optionals config.systemd.services.windmill-server.enable [ "windmill-server.service" ])
+            ++ (lib.optionals config.systemd.services.windmill-worker.enable [ "windmill-worker.service" ])
+            ++ (lib.optionals config.systemd.services.windmill-worker-native.enable [
+              "windmill-worker-native.service"
+            ]);
 
-        # coming from https://github.com/windmill-labs/windmill/blob/main/init-db-as-superuser.sql
-        # modified to not grant privileges on all tables
-        # create role windmill_user and windmill_admin only if they don't exist
-        postgresql.postStart = lib.mkIf cfg.database.createLocally ''
-          psql -tA <<"EOF"
-          DO $$
-          BEGIN
-              IF NOT EXISTS (
-                  SELECT FROM pg_catalog.pg_roles
-                  WHERE rolname = 'windmill_user'
-              ) THEN
-                  CREATE ROLE windmill_user;
-                  GRANT ALL PRIVILEGES ON DATABASE ${cfg.database.name} TO windmill_user;
-              ELSE
-                RAISE NOTICE 'Role "windmill_user" already exists. Skipping.';
-              END IF;
-              IF NOT EXISTS (
-                  SELECT FROM pg_catalog.pg_roles
-                  WHERE rolname = 'windmill_admin'
-              ) THEN
-                CREATE ROLE windmill_admin WITH BYPASSRLS;
-                GRANT windmill_user TO windmill_admin;
-              ELSE
-                RAISE NOTICE 'Role "windmill_admin" already exists. Skipping.';
-              END IF;
-              GRANT windmill_admin TO windmill;
-          END
-          $$;
-          EOF
-        '';
+          path = [ config.services.postgresql.package ];
+          # coming from https://github.com/windmill-labs/windmill/blob/main/init-db-as-superuser.sql
+          # modified to not grant privileges on all tables
+          # create role windmill_user and windmill_admin only if they don't exist
+          script = ''
+            psql -tA <<"EOF"
+              DO $$
+              BEGIN
+                  IF NOT EXISTS (
+                      SELECT FROM pg_catalog.pg_roles
+                      WHERE rolname = 'windmill_user'
+                  ) THEN
+                      CREATE ROLE windmill_user;
+                      GRANT ALL PRIVILEGES ON DATABASE ${cfg.database.name} TO windmill_user;
+                  ELSE
+                    RAISE NOTICE 'Role "windmill_user" already exists. Skipping.';
+                  END IF;
+                  IF NOT EXISTS (
+                      SELECT FROM pg_catalog.pg_roles
+                      WHERE rolname = 'windmill_admin'
+                  ) THEN
+                    CREATE ROLE windmill_admin WITH BYPASSRLS;
+                    GRANT windmill_user TO windmill_admin;
+                  ELSE
+                    RAISE NOTICE 'Role "windmill_admin" already exists. Skipping.';
+                  END IF;
+                  GRANT windmill_admin TO ${cfg.database.user};
+              END
+              $$;
+            EOF
+          '';
+
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            # Superuser because of required permission CREATE ROLE
+            User = "postgres";
+
+            ProtectSystem = "strict";
+            ProtectHome = "read-only";
+          };
+        };
 
         windmill-server = {
           description = "Windmill server";
-          after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+          after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
 
           serviceConfig = serviceConfig // {
@@ -181,7 +219,7 @@ in
 
         windmill-worker = {
           description = "Windmill worker";
-          after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+          after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
 
           serviceConfig = serviceConfig // {
@@ -200,7 +238,7 @@ in
 
         windmill-worker-native = {
           description = "Windmill worker native";
-          after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+          after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
 
           serviceConfig = serviceConfig // {
