From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: add PineTab 2 support
Date: Fri, 13 Mar 2026 11:33:12 +0000
Message-ID: <499527.patch.ce4748a04c66@nixpkgs.nixlore.dev>
In-Reply-To: <499527@nixpkgs.nixlore.dev>
References: <499527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499527/commits/ce4748a04c66b01d6adbe94ae6f63b32b65c0319
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested, I could boot from SD card using this u-boot image on my
PineTab2.
---
 pkgs/misc/uboot/default.nix     | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 16 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 9c3a6e05bc40..262d5f378ffd 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -670,6 +670,21 @@ in
     ];
   };
 
+  # for more bleeding edge support there's more
+  # in https://github.com/nabam/nixos-rockchip
+  ubootPineTab2 = buildUBoot {
+    defconfig = "pinetab2-rk3566_defconfig";
+    extraMeta.platforms = [ "aarch64-linux" ];
+    env = {
+      BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
+      ROCKCHIP_TPL = rkbin.TPL_RK3568;
+    };
+    filesToInstall = [
+      "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
+    ];
+  };
+
   ubootQemuAarch64 = buildUBoot {
     defconfig = "qemu_arm64_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e818ef702d99..51212391335b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8946,6 +8946,7 @@ with pkgs;
     ubootPine64LTS
     ubootPinebook
     ubootPinebookPro
+    ubootPineTab2
     ubootQemuAarch64
     ubootQemuArm
     ubootQemuRiscv64Smode
