From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/nominatim: rename cliPackage to cli.package
Date: Tue, 30 Jun 2026 07:52:31 +0000
Message-ID: <536923.patch.8b330b2b12fd@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/8b330b2b12fdf6d9603c73e93f1e656fbc7cbac6
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 nixos/modules/services/search/nominatim.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 464263e41ea7..1691b4c6dec3 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -26,7 +26,7 @@ in
     };
 
     package = lib.mkPackageOption pkgs.python3Packages "nominatim-api" { };
-    cliPackage = lib.mkPackageOption pkgs "nominatim" { };
+    cli.package = lib.mkPackageOption pkgs "nominatim" { };
 
     hostName = lib.mkOption {
       type = lib.types.str;
@@ -265,7 +265,7 @@ in
     in
     lib.mkIf cfg.enable {
       # CLI package
-      environment.systemPackages = [ cfg.cliPackage ];
+      environment.systemPackages = [ cfg.cli.package ];
 
       # Database
       users.users.${cfg.database.superUser} = lib.mkIf localDb {
@@ -304,7 +304,7 @@ in
           db_exists=$(${pkgs.postgresql}/bin/psql --dbname postgres -tAc "$sql")
 
           if [ "$db_exists" == "0" ]; then
-            ${lib.getExe cfg.cliPackage} import --prepare-database
+            ${lib.getExe cfg.cli.package} import --prepare-database
           else
             echo "Database ${cfg.database.dbname} already exists. Skipping ..."
           fi
@@ -435,7 +435,7 @@ in
             ) 9>"$STATE_DIRECTORY/update-lock"
           '';
         path = [
-          cfg.cliPackage
+          cfg.cli.package
           pkgs.curl
           config.services.postgresql.package
           pkgs.flock
@@ -472,7 +472,7 @@ in
           ) 9>"$STATE_DIRECTORY/update-lock"
         '';
         path = [
-          cfg.cliPackage
+          cfg.cli.package
           pkgs.curl
           config.services.postgresql.package
           pkgs.flock
