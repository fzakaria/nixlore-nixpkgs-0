From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: add klipper-calibrate-shaper to system packages
Date: Thu, 19 Nov 2026 10:45:34 +0000
Message-ID: <590338.patch.9c45a994ca03@nixpkgs.nixlore.dev>
In-Reply-To: <590338@nixpkgs.nixlore.dev>
References: <590338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590338/commits/9c45a994ca03342e6923c945d3baa47bdc604e7f
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 55c5a91e63fd..c2ed70973332 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -329,6 +329,9 @@ in
 
     environment.systemPackages =
       let
+        calibrate-shaper = pkgs.writeShellScriptBin "klipper-calibrate-shaper" ''
+          exec ${lib.getExe' cfg.package "klipper-calibrate-shaper"} "$@"
+        '';
         genconf = pkgs.klipper-genconf.override {
           klipper = cfg.package;
         };
@@ -339,7 +342,12 @@ in
           lib.mapAttrsToList (mcu: firmware: firmware.klipperFlashPackage) cfg.firmwares
         );
       in
-      [ genconf ] ++ firmwares ++ firmwareFlashers;
+      [
+        calibrate-shaper
+        genconf
+      ]
+      ++ firmwares
+      ++ firmwareFlashers;
   };
   meta.maintainers = [
     lib.maintainers.cab404
