From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/pelican-panel: use writeShellApplication for pelican-artisan
Date: Tue, 17 Nov 2026 18:30:18 +0000
Message-ID: <589604.patch.afc223060abd@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/afc223060abd36bff0baf5fa590877632fc3282f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 1d306e3da0ad..96c02cd18ba5 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -24,10 +24,15 @@ let
     getExe
     ;
 
-  artisan = pkgs.writeShellScriptBin "pelican-artisan" ''
-    cd ${cfg.stateDir}/www
-    exec ${getExe pkgs.sudo} -u pelican ${getExe cfg.phpPackage} artisan "$@"
-  '';
+  artisan = pkgs.writeShellApplication {
+    name = "pelican-artisan";
+    runtimeInputs = config.systemd.services.pelican-queue.path;
+    runtimeEnv = config.systemd.services.pelican-queue.environment;
+    text = ''
+      cd ${cfg.stateDir}/www
+      exec ${getExe pkgs.sudo} -u ${cfg.user} -E -- ${getExe cfg.phpPackage} artisan "$@"
+    '';
+  };
 
   autoConfig = {
     APP_DEBUG = false;
