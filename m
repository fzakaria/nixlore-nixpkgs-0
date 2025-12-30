From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] nixos/ncps: Use dbmate-wrapper from ncps
Date: Tue, 30 Dec 2025 22:10:54 +0000
Message-ID: <475423.patch.99c4bb7c9334@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/99c4bb7c9334f89dbd8f798bfc6e17c02622f403
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncps.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 05c76ce1e9ab..a3ef2c0c8be3 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -119,6 +119,12 @@ in
       [ "services" "ncps" "upstream" "publicKeys" ]
       [ "services" "ncps" "cache" "upstream" "publicKeys" ]
     )
+
+    (lib.mkRemovedOptionModule [
+      "services"
+      "ncps"
+      "dbmatePackage"
+    ] "dbmate is now wrapped within ncps package, you need to override ncps to change dbmate package")
   ];
 
   options = {
@@ -135,8 +141,6 @@ in
 
       package = lib.mkPackageOption pkgs "ncps" { };
 
-      dbmatePackage = lib.mkPackageOption pkgs "dbmate" { };
-
       openTelemetry = {
         enable = lib.mkEnableOption "Enable OpenTelemetry logs, metrics, and tracing";
 
@@ -501,7 +505,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
-        ${lib.getExe cfg.dbmatePackage} --migrations-dir=${cfg.package}/share/ncps/db/migrations/sqlite --url=${cfg.cache.databaseURL} up
+        ${cfg.package}/bin/dbmate-ncps --url="${cfg.cache.databaseURL}" up
       '';
 
       serviceConfig = lib.mkMerge [
