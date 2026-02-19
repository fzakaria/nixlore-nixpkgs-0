From: "Morozov Nikita" <nikitwww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ubootOrangePi5Ultra: move env vars into env block
Date: Thu, 19 Feb 2026 00:14:47 +0000
Message-ID: <491923.patch.73108ee531d0@nixpkgs.nixlore.dev>
In-Reply-To: <491923@nixpkgs.nixlore.dev>
References: <491923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491923/commits/73108ee531d0d4b7183968dfd25106d3ded18870
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 54eaeb042137..3b34ebcfc20a 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -520,8 +520,10 @@ in
   ubootOrangePi5Ultra = buildUBoot {
     defconfig = "orangepi-5-ultra-rk3588_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
-    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
-    ROCKCHIP_TPL = rkbin.TPL_RK3588;
+    env = {
+      BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
+      ROCKCHIP_TPL = rkbin.TPL_RK3588;
+    };
     filesToInstall = [
       "u-boot.itb"
       "idbloader.img"
