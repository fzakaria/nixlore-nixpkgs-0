From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootPinephonePro: init
Date: Sun, 08 Mar 2026 06:17:49 +0000
Message-ID: <497823.patch.d909d76b0f0f@nixpkgs.nixlore.dev>
In-Reply-To: <497823@nixpkgs.nixlore.dev>
References: <497823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497823/commits/d909d76b0f0fbc080532157a462e43bd1b07a034
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flashing instructions taken from:
<https://wiki.pine64.org/wiki/RK3399_boot_sequence#U-Boot_boot_sequence>

after flashing, the Pinephone Pro boots with stock NixOS kernel, but
lacks support for e.g. modem, camera/torch, sound, battery gauge.
---
 pkgs/misc/uboot/default.nix     | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 22 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 9c3a6e05bc40..416e6af03290 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -670,6 +670,27 @@ in
     ];
   };
 
+  ubootPinephonePro = buildUBoot {
+    defconfig = "pinephone-pro-rk3399_defconfig";
+    env.BL31 = "${armTrustedFirmwareRK3399}/bl31.elf";
+    filesToInstall = [
+      "u-boot.itb"
+      "idbloader.img"
+    ];
+    extraMeta = {
+      platforms = [ "aarch64-linux" ];
+      longDescription = ''
+        Boot loader for the Pine64 PinePhone Pro.
+
+        Flashing instructions:
+        ```sh
+        dd if=idbloader.img of=<sdcard> conv=notrunc bs=512 seek=64
+        dd if=u-boot.itb of=<sdcard> conv=notrunc bs=512 seek=16384
+        ```
+      '';
+    };
+  };
+
   ubootQemuAarch64 = buildUBoot {
     defconfig = "qemu_arm64_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e818ef702d99..12ae3b2357c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8946,6 +8946,7 @@ with pkgs;
     ubootPine64LTS
     ubootPinebook
     ubootPinebookPro
+    ubootPinephonePro
     ubootQemuAarch64
     ubootQemuArm
     ubootQemuRiscv64Smode
