From: "Morozov Nikita" <nikitwww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uboot: ubootOrangePi5Ultra init
Date: Wed, 18 Feb 2026 23:24:10 +0000
Message-ID: <491907.patch.3d4dc1352190@nixpkgs.nixlore.dev>
In-Reply-To: <491907@nixpkgs.nixlore.dev>
References: <491907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491907/commits/3d4dc135219069294b1f18ca515abeaa97b4bfa7
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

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
