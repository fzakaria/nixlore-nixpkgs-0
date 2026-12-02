From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netbox: use inherited lib functions
Date: Wed, 02 Dec 2026 19:25:09 +0000
Message-ID: <596772.patch.7e805bbe32b4@nixpkgs.nixlore.dev>
In-Reply-To: <596772@nixpkgs.nixlore.dev>
References: <596772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596772/commits/7e805bbe32b4240b362c8e8fc94e7b0bd8779a4a
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/netbox.nix | 26 +++++++++++-----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 2b8f60277a5b..520f292974cb 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -59,7 +59,7 @@ let
         + ''
           ln -s ${configFile} $out/opt/netbox/netbox/netbox/configuration.py
         ''
-        + lib.optionalString enableLDAP ''
+        + optionalString enableLDAP ''
           ln -s ${cfg.ldapConfigFile} $out/opt/netbox/netbox/netbox/ldap_config.py
         '';
     })).override
@@ -128,7 +128,7 @@ in
   ];
 
   options.services.netbox = {
-    enable = lib.mkOption {
+    enable = mkOption {
       type = types.bool;
       default = false;
       description = ''
@@ -155,7 +155,7 @@ in
       '';
     };
 
-    settings = lib.mkOption {
+    settings = mkOption {
       description = ''
         The main {file}`configuration.py` to set up NetBox.
 
@@ -172,7 +172,7 @@ in
       type = types.submodule {
         freeformType = pythonVars.type;
         options = {
-          ALLOWED_HOSTS = lib.mkOption {
+          ALLOWED_HOSTS = mkOption {
             type = with types; listOf str;
             default = [ "*" ];
             description = ''
@@ -353,7 +353,7 @@ in
       };
     };
 
-    extraConfig = lib.mkOption {
+    extraConfig = mkOption {
       type = types.lines;
       default = "";
       example = ''
@@ -381,7 +381,7 @@ in
       '';
     };
 
-    bind = lib.mkOption {
+    bind = mkOption {
       type = types.str;
       default = "unix:/run/netbox/netbox.sock";
       example = "[::1]:8001";
@@ -396,7 +396,7 @@ in
       '';
     };
 
-    gunicorn.extraArgs = lib.mkOption {
+    gunicorn.extraArgs = mkOption {
       type = types.attrsOf types.str;
       default = { };
       description = ''
@@ -447,7 +447,7 @@ in
       '';
     };
 
-    package = lib.mkOption {
+    package = mkOption {
       type = types.package;
       default =
         if lib.versionAtLeast config.system.stateVersion "26.11" then pkgs.netbox_4_7 else pkgs.netbox_4_5;
@@ -462,7 +462,7 @@ in
       '';
     };
 
-    plugins = lib.mkOption {
+    plugins = mkOption {
       type = with types; functionTo (listOf package);
       default = _: [ ];
       defaultText = lib.literalExpression ''
@@ -473,7 +473,7 @@ in
       '';
     };
 
-    dataDir = lib.mkOption {
+    dataDir = mkOption {
       type = types.str;
       default = "/var/lib/netbox";
       description = ''
@@ -481,7 +481,7 @@ in
       '';
     };
 
-    secretKeyFile = lib.mkOption {
+    secretKeyFile = mkOption {
       type =
         with types;
         nullOr (pathWith {
@@ -504,7 +504,7 @@ in
       '';
     };
 
-    apiTokenPepperFiles = lib.mkOption {
+    apiTokenPepperFiles = mkOption {
       type =
         with types;
         attrsOf (pathWith {
@@ -537,7 +537,7 @@ in
       '';
     };
 
-    ldapConfigFile = lib.mkOption {
+    ldapConfigFile = mkOption {
       type = with types; nullOr path;
       default = null;
       description = ''
