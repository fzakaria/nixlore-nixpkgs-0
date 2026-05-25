From: "BadPseudonym" <44095640+BadPseudonym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootOrangePi5Ultra: init
Date: Mon, 25 May 2026 21:03:10 +0000
Message-ID: <524199.patch.5713ca11959f@nixpkgs.nixlore.dev>
In-Reply-To: <524199@nixpkgs.nixlore.dev>
References: <524199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524199/commits/5713ca11959fa18556ef22107791202ff7a2f18b
X-GitHub-Login: BadPseudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 17 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index d154e7054ef6..734beeefb443 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -558,6 +558,22 @@ in
     ];
   };
 
+  ubootOrangePi5Ultra = buildUBoot {
+    defconfig = "orangepi-5-ultra-rk3588_defconfig";
+    extraMeta.platforms = [ "aarch64-linux" ];
+    strictDeps = true;
+    env = {
+      BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
+      ROCKCHIP_TPL = rkbin.TPL_RK3588;
+    };
+    filesToInstall = [
+      "u-boot.itb"
+      "idbloader.img"
+      "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
+    ];
+  };
+
   ubootOrangePiPc = buildUBoot {
     defconfig = "orangepi_pc_defconfig";
     extraMeta.platforms = [ "armv7l-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40a7918d215f..abccc3e128c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8670,6 +8670,7 @@ with pkgs;
     ubootOrangePi5
     ubootOrangePi5Max
     ubootOrangePi5Plus
+    ubootOrangePi5Ultra
     ubootOrangePiPc
     ubootOrangePiZeroPlus2H5
     ubootOrangePiZero
