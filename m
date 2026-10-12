From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/vikunja: Drop global lib import
Date: Mon, 12 Oct 2026 16:17:51 +0000
Message-ID: <573265.patch.c3c34d281243@nixpkgs.nixlore.dev>
In-Reply-To: <573265@nixpkgs.nixlore.dev>
References: <573265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573265/commits/c3c34d281243b10b901b5a23b2a4ad08eee86b09
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/vikunja.nix | 52 ++++++++++-----------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index f4935990d2fe..586361526cf4 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.vikunja;
   format = pkgs.formats.yaml { };
@@ -16,24 +14,24 @@ let
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "vikunja" "setupNginx" ]
+    (lib.mkRemovedOptionModule [ "services" "vikunja" "setupNginx" ]
       "services.vikunja no longer supports the automatic set up of a nginx virtual host. Set up your own webserver config with a proxy pass to the vikunja service."
     )
   ];
 
-  options.services.vikunja = with lib; {
-    enable = mkEnableOption "vikunja service";
-    package = mkPackageOption pkgs "vikunja" { };
-    environmentFiles = mkOption {
-      type = types.listOf types.path;
+  options.services.vikunja = {
+    enable = lib.mkEnableOption "vikunja service";
+    package = lib.mkPackageOption pkgs "vikunja" { };
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
       default = [ ];
       description = ''
         List of environment files set in the vikunja systemd service.
         For example passwords should be set in one of these files.
       '';
     };
-    frontendScheme = mkOption {
-      type = types.enum [
+    frontendScheme = lib.mkOption {
+      type = lib.types.enum [
         "http"
         "https"
       ];
@@ -41,22 +39,22 @@ in
         Whether the site is available via http or https.
       '';
     };
-    frontendHostname = mkOption {
-      type = types.str;
+    frontendHostname = lib.mkOption {
+      type = lib.types.str;
       description = "The Hostname under which the frontend is running.";
     };
-    address = mkOption {
-      type = types.str;
+    address = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = "The IP address to bind to.";
     };
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 3456;
       description = "The TCP port exposed by the API.";
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       type = format.type;
       default = { };
       description = ''
@@ -66,8 +64,8 @@ in
       '';
     };
     database = {
-      type = mkOption {
-        type = types.enum [
+      type = lib.mkOption {
+        type = lib.types.enum [
           "sqlite"
           "mysql"
           "postgres"
@@ -76,23 +74,23 @@ in
         default = "sqlite";
         description = "Database engine to use.";
       };
-      host = mkOption {
-        type = types.str;
+      host = lib.mkOption {
+        type = lib.types.str;
         default = "localhost";
         description = "Database host address. Can also be a socket.";
       };
-      user = mkOption {
-        type = types.str;
+      user = lib.mkOption {
+        type = lib.types.str;
         default = "vikunja";
         description = "Database user.";
       };
-      database = mkOption {
-        type = types.str;
+      database = lib.mkOption {
+        type = lib.types.str;
         default = "vikunja";
         description = "Database name.";
       };
-      path = mkOption {
-        type = types.str;
+      path = lib.mkOption {
+        type = lib.types.str;
         default = "/var/lib/vikunja/vikunja.db";
         description = "Path to the sqlite3 database file.";
       };
