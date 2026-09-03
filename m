From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootRock3A: init at 2026.07
Date: Thu, 03 Sep 2026 23:41:31 +0000
Message-ID: <559700.patch.3caaff96c037@nixpkgs.nixlore.dev>
In-Reply-To: <559700@nixpkgs.nixlore.dev>
References: <559700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559700/commits/3caaff96c0373d622732b72d2940183b56d41b64
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add u-boot package for the RK3568 based Radxa Rock3A.
---
 pkgs/misc/uboot/default.nix     | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 18 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 95d589220a20..91bfe1154c42 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -780,6 +780,23 @@ in
     filesToInstall = [ "u-boot.bin" ];
   };
 
+  ubootRock3A = buildUBoot {
+    defconfig = "rock-3a-rk3568_defconfig";
+    extraMeta.platforms = [ "aarch64-linux" ];
+    strictDeps = true;
+    env = {
+      BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
+      ROCKCHIP_TPL = rkbin.TPL_RK3568;
+    };
+    filesToInstall = [
+      "idbloader.img"
+      "idbloader-spi.img"
+      "u-boot.itb"
+      "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
+    ];
+  };
+
   ubootRock3C = buildUBoot {
     defconfig = "rock-3c-rk3566_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f654c50e5ced..02caa8f78d15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8013,6 +8013,7 @@ with pkgs;
     ubootRaspberryPi4_32bit
     ubootRaspberryPi4_64bit
     ubootRaspberryPiZero
+    ubootRock3A
     ubootRock3C
     ubootRock4CPlus
     ubootRock5ModelB
