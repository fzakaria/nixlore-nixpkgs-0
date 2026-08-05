From: "kraftnix" <kraftnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] grimmory: run nix fmt
Date: Wed, 05 Aug 2026 21:44:57 +0000
Message-ID: <549682.patch.b39fb6700621@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682/commits/b39fb6700621b31c2d354462fa979a32e6fb4a48
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  2 +-
 nixos/modules/services/web-apps/grimmory.nix | 17 ++++--
 nixos/tests/grimmory.nix                     | 62 ++++++++++----------
 pkgs/by-name/gr/grimmory/package.nix         |  7 ++-
 4 files changed, 49 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9ae02dc0d955..ea9d0c593154 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1749,8 +1749,8 @@
   ./services/web-apps/goupile.nix
   ./services/web-apps/grav.nix
   ./services/web-apps/greenlight.nix
-  ./services/web-apps/grist.nix
   ./services/web-apps/grimmory.nix
+  ./services/web-apps/grist.nix
   ./services/web-apps/grocy.nix
   ./services/web-apps/guacamole-client.nix
   ./services/web-apps/guacamole-server.nix
diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index 6ff51d88683a..76846271277e 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -223,11 +223,15 @@ in
 
       environment = cfg.environment;
 
-      script = if cfg.database.passwordFile != null then ''
-        DATABASE_PASSWORD="$(cat ''${CREDENTIALS_DIRECTORY}/db-password)" ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}
-      '' else ''
-        ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}
-      '';
+      script =
+        if cfg.database.passwordFile != null then
+          ''
+            DATABASE_PASSWORD="$(cat ''${CREDENTIALS_DIRECTORY}/db-password)" ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}
+          ''
+        else
+          ''
+            ${lib.getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}
+          '';
 
       serviceConfig = {
         User = cfg.user;
@@ -264,7 +268,8 @@ in
         StateDirectory = mkIf (cfg.stateDir == "/var/lib/grimmory") "grimmory";
 
         # Make paths writable if not in the state directory
-        ReadWritePaths = []
+        ReadWritePaths =
+          [ ]
           ++ (optional (cfg.stateDir != "/var/lib/grimmory") cfg.stateDir)
           ++ (optional (!(lib.hasPrefix cfg.stateDir cfg.bookdropDir)) cfg.bookdropDir)
           ++ (optional (!(lib.hasPrefix cfg.stateDir cfg.booksDir)) cfg.booksDir);
diff --git a/nixos/tests/grimmory.nix b/nixos/tests/grimmory.nix
index f786c3c077cb..9c7a11038f2c 100644
--- a/nixos/tests/grimmory.nix
+++ b/nixos/tests/grimmory.nix
@@ -49,44 +49,44 @@
   testScript =
     { nodes, ... }:
     ''
-    with subtest("Testing basic Grimmory config"):
-      grimmory.wait_for_unit("mysql.service")
-      grimmory.wait_for_unit("grimmory.service")
-      grimmory.wait_for_open_port(6060)
+      with subtest("Testing basic Grimmory config"):
+        grimmory.wait_for_unit("mysql.service")
+        grimmory.wait_for_unit("grimmory.service")
+        grimmory.wait_for_open_port(6060)
 
-      with subtest("Check Frontend accessible"):
-        grimmory.succeed("curl --fail http://localhost:6060/login")
+        with subtest("Check Frontend accessible"):
+          grimmory.succeed("curl --fail http://localhost:6060/login")
 
-      with subtest("Check API accessible"):
-        grimmory.succeed("curl --fail http://localhost:6060/api/v1/healthcheck")
+        with subtest("Check API accessible"):
+          grimmory.succeed("curl --fail http://localhost:6060/api/v1/healthcheck")
 
-      with subtest("Create an admin user"):
-        grimmory.succeed('curl --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","password":"snakeoil-password","name":"Admin","email":"admin@localhost"}\' http://localhost:6060/api/v1/setup')
+        with subtest("Create an admin user"):
+          grimmory.succeed('curl --fail -X POST -H "Content-Type: application/json" --data \'{"username":"admin","password":"snakeoil-password","name":"Admin","email":"admin@localhost"}\' http://localhost:6060/api/v1/setup')
 
-    with subtest("Testing nginx Grimmory config"):
-      grimmory.succeed("${nodes.grimmory.system.build.toplevel}/specialisation/nginx/bin/switch-to-configuration test")
-      grimmory.wait_for_unit("nginx.service")
-      grimmory.wait_for_unit("mysql.service")
-      grimmory.wait_for_unit("grimmory.service")
-      grimmory.wait_for_open_port(8888)
+      with subtest("Testing nginx Grimmory config"):
+        grimmory.succeed("${nodes.grimmory.system.build.toplevel}/specialisation/nginx/bin/switch-to-configuration test")
+        grimmory.wait_for_unit("nginx.service")
+        grimmory.wait_for_unit("mysql.service")
+        grimmory.wait_for_unit("grimmory.service")
+        grimmory.wait_for_open_port(8888)
 
-      with subtest("Check Frontend accessible via nginx"):
-        grimmory.succeed("curl --fail http://localhost/login")
+        with subtest("Check Frontend accessible via nginx"):
+          grimmory.succeed("curl --fail http://localhost/login")
 
-      with subtest("Check API accessible via nginx"):
-        grimmory.succeed("curl --fail http://localhost/api/v1/healthcheck")
+        with subtest("Check API accessible via nginx"):
+          grimmory.succeed("curl --fail http://localhost/api/v1/healthcheck")
 
-    with subtest("Testing caddy Grimmory config"):
-      grimmory.succeed("${nodes.grimmory.system.build.toplevel}/specialisation/caddy/bin/switch-to-configuration test")
-      grimmory.wait_for_unit("caddy.service")
-      grimmory.wait_for_unit("mysql.service")
-      grimmory.wait_for_unit("grimmory.service")
-      grimmory.wait_for_open_port(6060)
+      with subtest("Testing caddy Grimmory config"):
+        grimmory.succeed("${nodes.grimmory.system.build.toplevel}/specialisation/caddy/bin/switch-to-configuration test")
+        grimmory.wait_for_unit("caddy.service")
+        grimmory.wait_for_unit("mysql.service")
+        grimmory.wait_for_unit("grimmory.service")
+        grimmory.wait_for_open_port(6060)
 
-      with subtest("Check Frontend accessible via caddy"):
-        grimmory.succeed("curl --fail -k https://localhost/login")
+        with subtest("Check Frontend accessible via caddy"):
+          grimmory.succeed("curl --fail -k https://localhost/login")
 
-      with subtest("Check API accessible via caddy"):
-        grimmory.succeed("curl --fail -k https://localhost/api/v1/healthcheck")
-  '';
+        with subtest("Check API accessible via caddy"):
+          grimmory.succeed("curl --fail -k https://localhost/api/v1/healthcheck")
+    '';
 }
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 4b179b6b282c..0e4f08b090da 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -48,7 +48,12 @@ let
     __structuredAttrs = true;
 
     pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs) pname version src pnpmWorkspaces;
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        pnpmWorkspaces
+        ;
       inherit pnpm;
       fetcherVersion = 4;
       hash = "sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=";
