From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/xandikos: remove `with lib;`
Date: Tue, 14 Jul 2026 22:03:22 +0000
Message-ID: <541968.patch.222efea5302f@nixpkgs.nixlore.dev>
In-Reply-To: <541968@nixpkgs.nixlore.dev>
References: <541968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541968/commits/222efea5302f761bdb694eab43b665eb3e78628b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/xandikos.nix  | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index 8905464c7605..587d2a7d4cb5 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -6,10 +6,27 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.xandikos;
+
+  inherit (lib)
+    literalExpression
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    mkRemovedOptionModule
+    ;
+
+  inherit (lib.types)
+    listOf
+    nullOr
+    port
+    str
+    submodule
+    ;
 in
 {
   options = {
@@ -19,7 +36,7 @@ in
       package = mkPackageOption pkgs "xandikos" { };
 
       address = mkOption {
-        type = types.str;
+        type = str;
         default = "localhost";
         description = ''
           The IP address on which Xandikos will listen.
@@ -28,13 +45,13 @@ in
       };
 
       port = mkOption {
-        type = types.port;
+        type = port;
         default = 8080;
         description = "The port of the Xandikos web application";
       };
 
       routePrefix = mkOption {
-        type = types.str;
+        type = str;
         default = "/";
         description = ''
           Path to Xandikos.
@@ -44,7 +61,7 @@ in
 
       extraOptions = mkOption {
         default = [ ];
-        type = types.listOf types.str;
+        type = listOf str;
         example = literalExpression ''
           [ "--autocreate"
             "--defaults"
@@ -58,7 +75,7 @@ in
       };
 
       domain = mkOption {
-        type = types.nullOr types.str;
+        type = nullOr str;
         description = ''
           If non-null, enables an nginx reverse proxy virtual host at this FQDN for xandikos.
         '';
