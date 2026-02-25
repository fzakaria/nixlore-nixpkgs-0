From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odroid-xu3-bootloader: use correct pkgsCross semantics
Date: Wed, 25 Feb 2026 02:48:18 +0000
Message-ID: <493893.patch.2b2b07037201@nixpkgs.nixlore.dev>
In-Reply-To: <493893@nixpkgs.nixlore.dev>
References: <493893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493893/commits/2b2b070372015257d0834dff04508b43acd5a1d7
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odroid-xu3-bootloader/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odroid-xu3-bootloader/package.nix b/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
index 7868f85c0ed7..4ac17cdc8e16 100644
--- a/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
+++ b/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  pkgsCross,
   coreutils,
   ubootOdroidXU3,
   runtimeShell,
@@ -21,7 +22,12 @@ stdenv.mkDerivation {
   buildCommand = ''
     install -Dm644 -t $out/lib/sd_fuse-xu3 $src/sd_fuse/hardkernel_1mb_uboot/{bl2,tzsw}.*
     install -Dm644 -t $out/lib/sd_fuse-xu3 $src/sd_fuse/hardkernel/bl1.*
-    ln -sf ${ubootOdroidXU3}/u-boot-dtb.bin $out/lib/sd_fuse-xu3/u-boot-dtb.bin
+    ln -sf ${
+      if stdenv.targetPlatform.system == "armv7l-linux" then
+        ubootOdroidXU3
+      else
+        pkgsCross.armv7l-hf-multiplatform.ubootOdroidXU3
+    }/u-boot-dtb.bin $out/lib/sd_fuse-xu3/u-boot-dtb.bin
 
     install -Dm755 $src/sd_fuse/hardkernel_1mb_uboot/sd_fusing.1M.sh $out/bin/sd_fuse-xu3
     sed -i \
