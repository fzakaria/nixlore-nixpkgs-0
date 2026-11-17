From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/pelican-panel: add phpPackage option
Date: Tue, 17 Nov 2026 11:35:05 +0000
Message-ID: <589472.patch.e3c13ba23c29@nixpkgs.nixlore.dev>
In-Reply-To: <589472@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472/commits/e3c13ba23c293ee7dd1fb232f3bdbf26f48f1fbd
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 751a44148750..2579fe4002fa 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -7,9 +7,6 @@
 let
   cfg = config.services.pelican-panel;
 
-  inherit (cfg) package;
-  inherit (package.passthru) php;
-
   inherit (lib)
     mkOption
     mkEnableOption
@@ -27,7 +24,7 @@ let
 
   artisan = pkgs.writeShellScriptBin "pelican-artisan" ''
     cd ${cfg.stateDir}/www
-    exec ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan "$@"
+    exec ${pkgs.sudo}/bin/sudo -u pelican ${cfg.phpPackage}/bin/php artisan "$@"
   '';
 
   autoConfig = {
@@ -77,7 +74,7 @@ let
 
     STATE="${cfg.stateDir}"
     WWW="$STATE/www"
-    STORE="${package}"
+    STORE="${cfg.package}"
 
     # Create persistent state directories
     mkdir -p \
@@ -146,6 +143,13 @@ in
 
     package = mkPackageOption pkgs "pelican-panel" { };
 
+    phpPackage = mkOption {
+      type = types.package;
+      default = cfg.package.passthru.php;
+      defaultText = lib.literalExpression "config.services.pelican-panel.package.passthru.php";
+      description = "The php package to use.";
+    };
+
     openFirewall = mkEnableOption "firewall rules for Pelican";
 
     port = mkOption {
@@ -245,7 +249,7 @@ in
       };
 
       phpfpm.pools.pelican = {
-        phpPackage = php;
+        inherit (cfg) phpPackage;
         user = "pelican";
         group = "pelican";
 
@@ -339,7 +343,7 @@ in
               User = "pelican";
               Group = "pelican";
               WorkingDirectory = "${cfg.stateDir}/www";
-              ExecStart = "${php}/bin/php artisan queue:work --tries=3";
+              ExecStart = "${cfg.phpPackage}/bin/php artisan queue:work --tries=3";
               Restart = "on-failure";
               RestartSec = "5s";
             };
@@ -354,7 +358,7 @@ in
               User = "pelican";
               Group = "pelican";
               WorkingDirectory = "${cfg.stateDir}/www";
-              ExecStart = "${php}/bin/php artisan schedule:run";
+              ExecStart = "${cfg.phpPackage}/bin/php artisan schedule:run";
             };
           };
         };
