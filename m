From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sat, 02 Aug 2025 18:23:19 +0000
Message-ID: <430267.c3146655261@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3146655261
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrating this `extraConfig` attribute seems to be required for enlarging the font to be better readable on Macbook screens.

``` diff
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 1d50a29c7de0..20fe4178433e 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -236,6 +236,13 @@ in

   ubootAppleM1 = buildUBoot {
     defconfig = "apple_m1_defconfig";
+    # Enlarges font at boot screen
+    extraConfig = ''
+      CONFIG_VIDEO_FONT_4X6=n
+      CONFIG_VIDEO_FONT_8X16=n
+      CONFIG_VIDEO_FONT_SUN12X22=n
+      CONFIG_VIDEO_FONT_16X32=y
+    '';
     extraMeta.platforms = [ "aarch64-linux" ];
     filesToInstall = [ "u-boot-nodtb.bin" ];
   };

```
