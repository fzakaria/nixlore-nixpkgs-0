From: "Jan Braun" <git@keksgesicht.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware: add option to set package for tuxedo-drivers
Date: Mon, 17 Nov 2025 09:39:07 +0000
Message-ID: <462530.patch.b046bca2d274@nixpkgs.nixlore.dev>
In-Reply-To: <462530@nixpkgs.nixlore.dev>
References: <462530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462530/commits/b046bca2d274fabe782340ca9492497f6c465765
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tuxedo-drivers.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/tuxedo-drivers.nix b/nixos/modules/hardware/tuxedo-drivers.nix
index 154eb09fc895..5c3d84cb8171 100644
--- a/nixos/modules/hardware/tuxedo-drivers.nix
+++ b/nixos/modules/hardware/tuxedo-drivers.nix
@@ -1,7 +1,7 @@
 { config, lib, ... }:
 let
   cfg = config.hardware.tuxedo-drivers;
-  tuxedo-drivers = config.boot.kernelPackages.tuxedo-drivers;
+  tuxedo-drivers = config.hardware.tuxedo-drivers.package;
 in
 {
   imports = [
@@ -26,6 +26,15 @@ in
 
       For more inforation it is best to check at the source code description: <https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers>
     '';
+    package = lib.mkOption {
+      default = config.boot.kernelPackages.tuxedo-drivers;
+      defaultText = "config.boot.kernelPackages.tuxedo-drivers";
+      example = "pkgs.linuxPackages.tuxedo-drivers";
+      description = ''
+        Allows replacing the tuxedo-drivers with different version.
+        Please use a version that matches your kernel release version.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
