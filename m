From: "Franek" <me@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wordpress: add finalPackage attribute
Date: Fri, 16 Jan 2026 16:08:40 +0000
Message-ID: <480739.patch.26aa9a9f8793@nixpkgs.nixlore.dev>
In-Reply-To: <480739@nixpkgs.nixlore.dev>
References: <480739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480739/commits/26aa9a9f87935d616977748902a2da9d1c0635a4
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index dfe6e26c2a13..6f44a7e84653 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -157,6 +157,15 @@ let
     {
       options = {
         package = mkPackageOption pkgs "wordpress" { };
+        finalPackage = mkOption {
+          type = types.package;
+          readOnly = true;
+          default = pkg name config;
+          defaultText = literalExpression "pkg name config";
+          description = ''
+            WordPress package with bundled configuration, plugins and themes.
+          '';
+        };
 
         uploadsDir = mkOption {
           type = types.path;
@@ -489,9 +498,9 @@ in
           mkMerge [
             cfg.virtualHost
             {
-              documentRoot = mkForce "${pkg hostName cfg}/share/wordpress";
+              documentRoot = mkForce "${cfg.finalPackage}/share/wordpress";
               extraConfig = ''
-                <Directory "${pkg hostName cfg}/share/wordpress">
+                <Directory "${cfg.finalPackage}/share/wordpress">
                   <FilesMatch "\.php$">
                     <If "-f %{REQUEST_FILENAME}">
                       SetHandler "proxy:unix:${
@@ -571,7 +580,7 @@ in
         enable = true;
         virtualHosts = mapAttrs (hostName: cfg: {
           serverName = mkDefault hostName;
-          root = "${pkg hostName cfg}/share/wordpress";
+          root = "${cfg.finalPackage}/share/wordpress";
           extraConfig = ''
             index index.php;
           '';
@@ -628,7 +637,7 @@ in
           hostName: cfg:
           (nameValuePair hostName {
             extraConfig = ''
-              root    * /${pkg hostName cfg}/share/wordpress
+              root    * /${cfg.finalPackage}/share/wordpress
               file_server
 
               php_fastcgi unix/${config.services.phpfpm.pools."wordpress-${hostName}".socket}
