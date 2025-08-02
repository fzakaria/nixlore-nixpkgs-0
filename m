From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 02:33:12 +0000
Message-ID: <430267.patch.f8bda2402e88@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267/commits/f8bda2402e88b711f64280237340fb779b09576c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: uboot-2025.07 does not have support for booting multiple OSs and
only has strong support for M1 systems. There are also other
downstream patches not included which creates a degraded experience.

Revisit in newer releases of uboot.
---
 pkgs/misc/uboot/default.nix     | 13 +++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index e36271b47a48..20fe4178433e 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -234,6 +234,19 @@ in
     ];
   };
 
+  ubootAppleM1 = buildUBoot {
+    defconfig = "apple_m1_defconfig";
+    # Enlarges font at boot screen
+    extraConfig = ''
+      CONFIG_VIDEO_FONT_4X6=n
+      CONFIG_VIDEO_FONT_8X16=n
+      CONFIG_VIDEO_FONT_SUN12X22=n
+      CONFIG_VIDEO_FONT_16X32=y
+    '';
+    extraMeta.platforms = [ "aarch64-linux" ];
+    filesToInstall = [ "u-boot-nodtb.bin" ];
+  };
+
   ubootBananaPi = buildUBoot {
     defconfig = "Bananapi_defconfig";
     extraMeta.platforms = [ "armv7l-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..137b1accb22f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11257,6 +11257,7 @@ with pkgs;
     ubootTools
     ubootA20OlinuxinoLime
     ubootA20OlinuxinoLime2EMMC
+    ubootAppleM1
     ubootBananaPi
     ubootBananaPim3
     ubootBananaPim64
