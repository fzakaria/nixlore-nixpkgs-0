From: "Nikita Morozov" <nikitwww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ubootOrangePi5Ultra: init at 2025.10
Date: Thu, 19 Feb 2026 00:14:46 +0000
Message-ID: <491923.patch.05157d61608d@nixpkgs.nixlore.dev>
In-Reply-To: <491923@nixpkgs.nixlore.dev>
References: <491923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491923/commits/05157d61608d04465c783f686a8d6797c6369427
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 13 +++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 1c4fab7c75ab..54eaeb042137 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -517,6 +517,19 @@ in
     ];
   };
 
+  ubootOrangePi5Ultra = buildUBoot {
+    defconfig = "orangepi-5-ultra-rk3588_defconfig";
+    extraMeta.platforms = [ "aarch64-linux" ];
+    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
+    ROCKCHIP_TPL = rkbin.TPL_RK3588;
+    filesToInstall = [
+      "u-boot.itb"
+      "idbloader.img"
+      "u-boot-rockchip.bin"
+      "u-boot-rockchip-spi.bin"
+    ];
+  };
+
   ubootOrangePi5Max = buildUBoot {
     defconfig = "orangepi-5-max-rk3588_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70ef90e6905b..5d4118e49031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9190,6 +9190,7 @@ with pkgs;
     ubootOrangePi3
     ubootOrangePi3B
     ubootOrangePi5
+    ubootOrangePi5Ultra
     ubootOrangePi5Max
     ubootOrangePi5Plus
     ubootOrangePiPc
