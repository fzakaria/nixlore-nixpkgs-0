From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs.services.{autoconnect,authoendpoint}: rename package attribute
Date: Sun, 12 Jul 2026 07:13:10 +0000
Message-ID: <540974.patch.6095460439dc@nixpkgs.nixlore.dev>
In-Reply-To: <540974@nixpkgs.nixlore.dev>
References: <540974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540974/commits/6095460439dc2c1e81393e13f6fd5b6406dc7be7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context in
https://github.com/NixOS/nixpkgs/pull/520214#discussion_r3551632870

Co-authored-by: Alexandru Nechita <alexandru.italia32@gmail.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/au/autopush-rs/package.nix       |  4 +--
 .../au/autopush-rs/service-autoconnect.nix    | 28 ++++++++++---------
 .../au/autopush-rs/service-autoendpoint.nix   |  4 +--
 3 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index 0ab3b4fe426e..c4256eeb599b 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -106,13 +106,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       imports = [
         (lib.modules.importApply ./service-autoconnect.nix { inherit pkgs; })
       ];
-      package = finalAttrs.finalPackage.out;
+      autoconnect.package = finalAttrs.finalPackage;
     };
     services.autoendpoint = {
       imports = [
         (lib.modules.importApply ./service-autoendpoint.nix { inherit pkgs; })
       ];
-      package = finalAttrs.finalPackage.out;
+      autoendpoint.package = finalAttrs.finalPackage;
     };
 
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
index a7fc8c429f31..9a60d6eeda28 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
@@ -15,21 +15,23 @@ in
 {
   _class = "service";
   options = {
-    package = lib.mkPackageOption pkgs "autopush-rs.out" { };
-    autoconnect.settings = lib.mkOption {
-      type = lib.types.submodule {
-        freeformType = tomlFmt.type;
-        options = {
-          db_dsn = lib.mkOption {
-            description = "Endpoint of the database server.";
-            type = lib.types.str;
-            default = "";
-            example = lib.literalExpression "redis+socket://\${config.services.redis.servers.autopush-rs.port}";
+    autoconnect = {
+      package = lib.mkPackageOption pkgs "autopush-rs" { };
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = tomlFmt.type;
+          options = {
+            db_dsn = lib.mkOption {
+              description = "Endpoint of the database server.";
+              type = lib.types.str;
+              default = "";
+              example = lib.literalExpression "redis+socket://\${config.services.redis.servers.autopush-rs.port}";
+            };
           };
         };
+        default = { };
+        description = "";
       };
-      default = { };
-      description = "";
     };
   };
   config =
@@ -38,7 +40,7 @@ in
     in
     {
       process.argv = [
-        "${config.package}/bin/autoconnect"
+        "${cfg.package}/bin/autoconnect"
         "-c"
         (toString configFile)
       ];
diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
index beaf6060b901..a1a3d8e22fed 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
@@ -15,8 +15,8 @@ in
 {
   _class = "service";
   options = {
-    package = lib.mkPackageOption pkgs "autopush-rs.out" { };
     autoendpoint = {
+      package = lib.mkPackageOption pkgs "autopush-rs" { };
       settings = lib.mkOption {
         type = lib.types.submodule {
           freeformType = tomlFmt.type;
@@ -40,7 +40,7 @@ in
     in
     {
       process.argv = [
-        "${config.package}/bin/autoendpoint"
+        "${cfg.package}/bin/autoendpoint"
         "-c"
         (toString configFile)
       ];
