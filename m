From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/xray: Do not use `with lib;`
Date: Tue, 20 Jan 2026 17:53:34 +0000
Message-ID: <482023.patch.84cdebf1937a@nixpkgs.nixlore.dev>
In-Reply-To: <482023@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023/commits/84cdebf1937a57bc93c5aff8c86ee9f777a12378
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 24 ++++++++--------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 1d0d514d2e48..14e154c3f576 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -4,15 +4,11 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 {
   options = {
-
     services.xray = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to run xray server.
@@ -21,10 +17,10 @@ with lib;
         '';
       };
 
-      package = mkPackageOption pkgs "xray" { };
+      package = lib.mkPackageOption pkgs "xray" { };
 
-      settingsFile = mkOption {
-        type = types.nullOr types.path;
+      settingsFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/etc/xray/config.json";
         description = ''
@@ -36,8 +32,8 @@ with lib;
         '';
       };
 
-      settings = mkOption {
-        type = types.nullOr (types.attrsOf types.unspecified);
+      settings = lib.mkOption {
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.unspecified);
         default = null;
         example = {
           inbounds = [
@@ -62,7 +58,6 @@ with lib;
         '';
       };
     };
-
   };
 
   config =
@@ -79,9 +74,8 @@ with lib;
               ${cfg.package}/bin/xray -test -config $out
             '';
           };
-
     in
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       assertions = [
         {
           assertion = (cfg.settingsFile == null) != (cfg.settings == null);
@@ -94,7 +88,7 @@ with lib;
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         script = ''
-          exec "${cfg.package}/bin/xray" -config "$CREDENTIALS_DIRECTORY/config.json"
+          exec "${lib.getExe cfg.package}" -config "$CREDENTIALS_DIRECTORY/config.json"
         '';
         serviceConfig = {
           DynamicUser = true;
