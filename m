From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/boot: Fix ubootExtlinux test
Date: Tue, 10 Nov 2026 12:24:07 +0000
Message-ID: <586064.patch.fe4a151d8e3a@nixpkgs.nixlore.dev>
In-Reply-To: <586064@nixpkgs.nixlore.dev>
References: <586064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586064/commits/fe4a151d8e3af5b8967a0e1f1cebaa69ccbda81c
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem was that the Linux kernel became too large and overwrote part of the initrd, so move the initrd further back.

The test also failed to evaluate because of changes in the sd-image module, which I fixed as well.
---
 nixos/tests/boot.nix        | 9 +++------
 pkgs/misc/uboot/default.nix | 7 +++++++
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ecc6240fc888..ae64f9f2078c 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -72,7 +72,7 @@ let
       ];
     }).config.system.build.isoImage;
 
-  sd =
+  sdConfig =
     (import ../lib/eval-config.nix {
       system = null;
       modules = [
@@ -83,7 +83,7 @@ let
           nixpkgs.pkgs = pkgs;
         }
       ];
-    }).config.system.build.sdImage;
+    }).config;
 
   makeBootTest =
     name: config:
@@ -186,7 +186,7 @@ in
 
   ubootExtlinux =
     let
-      sdImage = "${sd}/sd-image/${sd.imageName}";
+      sdImage = "${sdConfig.system.build.sdImage}/${sdConfig.image.filePath}";
       mutableImage = "/tmp/linked-image.qcow2";
 
       startCommand = mkStartCommand {
@@ -231,8 +231,5 @@ in
         machine.succeed("nix store verify -r --no-trust --option experimental-features nix-command /run/current-system")
         machine.shutdown()
       '';
-
-      # kernel can't find rootfs after boot - investigate?
-      meta.broken = true;
     };
 }
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 00bdd76af1c6..a7c43c57a464 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -697,6 +697,13 @@ in
       "i686-linux"
       "x86_64-linux"
     ];
+    # Default environment for U-Boot does not work with
+    # large NixOS kernel.
+    prePatch = ''
+      substituteInPlace include/env/x86.env --replace-fail \
+        'ramdisk_addr_r=0x4000000' \
+        'ramdisk_addr_r=0x8000000'
+    '';
     filesToInstall = [ "u-boot.rom" ];
   };
 
