From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/pelican-panel: use getExe
Date: Tue, 17 Nov 2026 11:35:09 +0000
Message-ID: <589472.patch.c9e0ef2795c5@nixpkgs.nixlore.dev>
In-Reply-To: <589472@nixpkgs.nixlore.dev>
References: <589472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589472/commits/c9e0ef2795c5367eb20a292ea4820275d44a8b5b
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index a15a8d44b592..9f8606a8be2c 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -21,11 +21,12 @@ let
     isString
     match
     optionalAttrs
+    getExe
     ;
 
   artisan = pkgs.writeShellScriptBin "pelican-artisan" ''
     cd ${cfg.stateDir}/www
-    exec ${pkgs.sudo}/bin/sudo -u pelican ${cfg.phpPackage}/bin/php artisan "$@"
+    exec ${getExe pkgs.sudo} -u pelican ${getExe cfg.phpPackage} artisan "$@"
   '';
 
   autoConfig = {
@@ -98,8 +99,8 @@ let
     chmod -R o+rX "$WWW/public"
     chown -R pelican:pelican "$STATE"
 
-    ${artisan}/bin/pelican-artisan migrate --force
-    ${artisan}/bin/pelican-artisan filament:optimize
+    ${getExe artisan} migrate --force
+    ${getExe artisan} filament:optimize
   '';
 in
 {
@@ -383,7 +384,7 @@ in
               User = cfg.user;
               Group = cfg.group;
               WorkingDirectory = "${cfg.stateDir}/www";
-              ExecStart = "${cfg.phpPackage}/bin/php artisan queue:work --tries=3";
+              ExecStart = "${getExe cfg.phpPackage} artisan queue:work --tries=3";
               Restart = "on-failure";
               RestartSec = "5s";
             };
@@ -398,7 +399,7 @@ in
               User = cfg.user;
               Group = cfg.group;
               WorkingDirectory = "${cfg.stateDir}/www";
-              ExecStart = "${cfg.phpPackage}/bin/php artisan schedule:run";
+              ExecStart = "${getExe cfg.phpPackage} artisan schedule:run";
             };
           };
         };
