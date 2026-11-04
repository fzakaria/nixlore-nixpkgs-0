From: "jack" <ksio2124@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Wed, 04 Nov 2026 22:28:48 +0000
Message-ID: <583349.patch.d62326d1f334@nixpkgs.nixlore.dev>
In-Reply-To: <583349@nixpkgs.nixlore.dev>
References: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349/commits/d62326d1f3349245891809e9952c45a4440dbcf3
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the initrd and FDT load addresses to the pair used to boot a ROCK64 v2 with a large NixOS kernel. Keep the change scoped to the ROCK64 packages.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/misc/uboot/default.nix                 |  3 +++
 pkgs/misc/uboot/rock64-load-addresses.patch | 15 +++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/misc/uboot/rock64-load-addresses.patch

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 00bdd76af1c6..f7e02f344ab2 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -848,6 +848,8 @@ in
 
   ubootRock64 = buildUBoot {
     defconfig = "rock64-rk3328_defconfig";
+    # Leave room for large NixOS kernels below the initrd load address.
+    extraPatches = [ ./rock64-load-addresses.patch ];
     extraMeta.platforms = [ "aarch64-linux" ];
     env.BL31 = "${armTrustedFirmwareRK3328}/bl31.elf";
     filesToInstall = [
@@ -858,6 +860,7 @@ in
   };
 
   ubootRock64v2 = buildUBoot {
+    extraPatches = [ ./rock64-load-addresses.patch ];
     extraMeta.longDescription = ''
       Boot loader for the Pine64 Rock64 V2.
 
diff --git a/pkgs/misc/uboot/rock64-load-addresses.patch b/pkgs/misc/uboot/rock64-load-addresses.patch
new file mode 100644
index 000000000000..efd6d7c163f5
--- /dev/null
+++ b/pkgs/misc/uboot/rock64-load-addresses.patch
@@ -0,0 +1,15 @@
+--- a/include/configs/rk3328_common.h
++++ b/include/configs/rk3328_common.h
+@@ -18,10 +18,10 @@
+ 	"script_offset_f=0xffe000\0"	\
+ 	"script_size_f=0x2000\0"	\
+ 	"pxefile_addr_r=0x00600000\0"	\
+-	"fdt_addr_r=0x01e00000\0"	\
++	"fdt_addr_r=0x20000000\0"	\
+ 	"fdtoverlay_addr_r=0x01f00000\0"	\
+ 	"kernel_addr_r=0x02080000\0"	\
+-	"ramdisk_addr_r=0x06000000\0"	\
++	"ramdisk_addr_r=0x10000000\0"	\
+ 	"kernel_comp_addr_r=0x08000000\0"	\
+ 	"kernel_comp_size=0x2000000\0"
+ 
