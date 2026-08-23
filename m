From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd: don't assume packages will build for platforms other than freebsd by default
Date: Sun, 23 Aug 2026 20:36:27 +0000
Message-ID: <555850.patch.38928cbac383@nixpkgs.nixlore.dev>
In-Reply-To: <555850@nixpkgs.nixlore.dev>
References: <555850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555850/commits/38928cbac383a076f13eeedab6f47fd900036d37
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/arp.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/bsdfan.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/csu.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/devd.nix                     | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/dmesg.nix                    | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix        | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix         | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix                     | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix                 | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix             | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix                    | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix          | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/init.nix                     | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/jail.nix                     | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix                    | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/jls.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/kldconfig.nix                | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/kldload.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/kldstat.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/kldunload.nix                | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix              | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix                | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix             | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/mount.nix                    | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix            | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix             | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/ping.nix                     | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix                 | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix                | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/su.nix                       | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix              | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix                  | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/tip.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/umount.nix                   | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix                | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/v4l-compat.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix               | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix                      | 1 -
 pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix                     | 1 -
 55 files changed, 55 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix b/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix
index 467ef8d7080e..bc90f38d2476 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/arp.nix
@@ -7,6 +7,5 @@ mkDerivation {
   path = "usr.sbin/arp";
   buildInputs = [ libxo ];
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "arp";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bsdfan.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bsdfan.nix
index 985638f0f40e..34d20387aaec 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/bsdfan.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/bsdfan.nix
@@ -33,7 +33,6 @@ mkDerivation {
 
   meta = {
     description = "A simple FreeBSD fan control utility for thinkpads";
-    platforms = lib.platforms.freebsd;
     mainProgram = "bsdfan";
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
index 55d00923d103..b3c857b4855f 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/csu.nix
@@ -32,5 +32,4 @@ mkDerivation {
   ];
   buildInputs = [ include ];
   MK_TESTS = "no";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
index 13fe09e8a12b..e962b26ab07b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/devd.nix
@@ -48,6 +48,5 @@ mkDerivation {
     make $makeFlags installconfig
   '';
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "devd";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/dmesg.nix b/pkgs/os-specific/bsd/freebsd/pkgs/dmesg.nix
index f2412ff55766..2509a1d2df4b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/dmesg.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/dmesg.nix
@@ -2,5 +2,4 @@
 mkDerivation {
   path = "sbin/dmesg";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
index f603795eebe9..d176f9fa8dd3 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
@@ -58,7 +58,6 @@ mkDerivation rec {
 
   meta = {
     description = "GPU firmware for FreeBSD drm-kmod";
-    platforms = lib.platforms.freebsd;
     license =
       lib.optional withAmd lib.licenses.unfreeRedistributableFirmware
       # Intel license prohibits modification. this will wrap firmware files in an ELF
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
index 2393ae9dacbe..80e5b73ea6ec 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
@@ -74,7 +74,6 @@ mkDerivation rec {
 
   meta = {
     description = "Linux drm driver, ported to FreeBSD";
-    platforms = lib.platforms.freebsd;
     license = with lib.licenses; [
       bsd2
       gpl2Only
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
index e6febd1ee225..c8608990628d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck.nix
@@ -3,5 +3,4 @@ mkDerivation {
   path = "sbin/fsck";
   extraPaths = [ "sbin/mount" ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
index a6082d569b5e..0172e23f0144 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_ffs.nix
@@ -9,5 +9,4 @@ mkDerivation {
 
   buildInputs = [ libufs ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
index 0dc679df1cd8..04f06952cb26 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fsck_msdosfs.nix
@@ -10,5 +10,4 @@ mkDerivation {
     "-Wno-unterminated-string-initialization"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix
index dda376e6846a..d27803cc96ed 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/fstat.nix
@@ -12,5 +12,4 @@ mkDerivation {
   ];
 
   meta.mainProgram = "fstat";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix
index 02f8988342c1..e176390b07ff 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix
@@ -24,5 +24,4 @@ mkDerivation {
   MK_TESTS = "no";
 
   meta.mainProgram = "growfs";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix
index 1119bdd35d89..d5aae1a18581 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix
@@ -45,5 +45,4 @@ mkDerivation {
 
   MK_HESIOD = "yes";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
index e8edcd6c87a2..a4f39c3436e6 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/init.nix
@@ -10,7 +10,6 @@ mkDerivation {
 
   meta = {
     broken = !stdenv.hostPlatform.isStatic;
-    platforms = lib.platforms.freebsd;
     mainProgram = "init";
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
index fc357098f95a..c855103e49c0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
@@ -49,7 +49,6 @@ mkDerivation rec {
 
   meta = {
     description = "Intel Wifi Firmware for FreeBSD";
-    platforms = lib.platforms.freebsd;
     license = linux-firmware.meta.license;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/jail.nix b/pkgs/os-specific/bsd/freebsd/pkgs/jail.nix
index 8a2c95d811ee..2b7727b583c8 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/jail.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/jail.nix
@@ -16,5 +16,4 @@ mkDerivation {
   ];
   MK_TESTS = "no";
   meta.mainProgram = "jail";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix b/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
index 76317cc71bb9..1eecdbf0f00c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/jexec.nix
@@ -9,5 +9,4 @@ mkDerivation {
     libjail
   ];
   meta.mainProgram = "jexec";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix b/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix
index 6f2378142ea2..eff097dadcfc 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/jls.nix
@@ -11,5 +11,4 @@ mkDerivation {
     libxo
   ];
   meta.mainProgram = "jls";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix
index 9f3b3b0742bf..1b9e3f62ef84 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix
@@ -17,5 +17,4 @@ mkDerivation {
   ];
 
   meta.mainProgram = "kbdmap";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldconfig.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldconfig.nix
index 29f2a1b54308..a337ca4c7763 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kldconfig.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldconfig.nix
@@ -2,5 +2,4 @@
 mkDerivation {
   path = "sbin/kldconfig";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldload.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldload.nix
index a39909dc0369..acded4c66a34 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kldload.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldload.nix
@@ -2,5 +2,4 @@
 mkDerivation {
   path = "sbin/kldload";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldstat.nix
index 164376a6bff9..c00cdc8ed2b0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kldstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldstat.nix
@@ -2,5 +2,4 @@
 mkDerivation {
   path = "sbin/kldstat";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kldunload.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kldunload.nix
index fc622fc9edad..38daf84ba4a3 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/kldunload.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kldunload.nix
@@ -2,5 +2,4 @@
 mkDerivation {
   path = "sbin/kldunload";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix
index cc0f7ed2cdb2..b81b10347b6c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/ldd.nix
@@ -14,5 +14,4 @@ mkDerivation {
     NIX_CFLAGS_COMPILE = "-D_RTLD_PATH=${lib.getLib stdenv.cc.libc}/libexec/ld-elf.so.1";
   };
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
index cdd42a5cb299..68fd1a36a8a2 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libcam.nix
@@ -13,5 +13,4 @@ mkDerivation {
     libsbuf
   ];
   MK_TESTS = "no";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix
index 73e330c4361c..b76c3288a049 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix
@@ -42,5 +42,4 @@ mkDerivation {
 
   alwaysKeepStatic = true;
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix
index 8770e1c96b0c..ea7ce0f4c4d0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libdevdctl.nix
@@ -13,5 +13,4 @@ mkDerivation {
 
   env.NIX_CFLAGS_COMPILE = "-std=c++23 -Wno-nullability-completeness";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix
index d4c2dae684f9..e01c3d47a5c7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libdevinfo.nix
@@ -11,5 +11,4 @@ mkDerivation {
     "debug"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix
index f24cfda716dc..1b79aa7fc410 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libnetgraph.nix
@@ -11,5 +11,4 @@ mkDerivation {
     "debug"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix
index bcef5e4c0c7f..b1f9f0f6fe46 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix
@@ -30,5 +30,4 @@ mkDerivation {
 
   MK_TESTS = "no";
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix b/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix
index 6e8a2389d7d4..a882e9ff5e6f 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix
@@ -21,5 +21,4 @@ mkDerivation {
     libprocstat
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix
index a88a3706b110..bb03ef99af8b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix
@@ -51,6 +51,5 @@ mkDerivation rec {
     homepage = "https://github.com/bsdimp/libsysinfo";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ rhelmot ];
-    platforms = lib.platforms.freebsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix
index 1318d967b7b6..db70770de75d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libusb.nix
@@ -15,5 +15,4 @@ mkDerivation {
     mv $out/data/pkgconfig $out/lib/pkgconfig
   '';
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix
index 62e1e70eb69b..0db3532cf5ae 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libusbhid.nix
@@ -11,5 +11,4 @@ mkDerivation {
     "debug"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
index 4522985c46fb..e562dd99cd4d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
@@ -80,7 +80,6 @@ mkDerivation {
   MK_TESTS = "no";
 
   meta = {
-    platforms = lib.platforms.freebsd;
     license = lib.licenses.cddl;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
index 9c8f76d9cea6..1325fcb4c663 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
@@ -113,7 +113,6 @@ lib.makeOverridable (
           rhelmot
           artemist
         ];
-        platforms = lib.platforms.unix;
         license = lib.licenses.bsd2;
       }
       // attrs.meta or { };
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
index 69ce44762ee1..786abe4f0a37 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount.nix
@@ -11,5 +11,4 @@ mkDerivation {
     libxo
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
index 60e03134d36d..746d4504583e 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_msdosfs.nix
@@ -8,5 +8,4 @@ mkDerivation {
   extraPaths = [ "sbin/mount" ];
   buildInputs = [ libkiconv ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix
index 32717aa22dd7..f059c7128dad 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix
@@ -6,5 +6,4 @@ mkDerivation {
   path = "sbin/mount_nullfs";
   extraPaths = [ "sbin/mount" ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix
index fbe77f936516..e04d182ed282 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix
@@ -18,6 +18,5 @@ mkDerivation {
     libnetgraph
   ];
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "netstat";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix
index bcce00501130..e1da86f93a30 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix
@@ -20,6 +20,5 @@ mkDerivation {
     sed -E -i -e '/BINOWN|BINMODE|PRECIOUSPROG/d' $BSDSRCDIR/usr.bin/passwd/Makefile
   '';
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "passwd";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
index 87fa9e270413..6826507196ce 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
@@ -28,6 +28,5 @@ mkDerivation {
     cp "${pciutils}/share/pci.ids" "$out/share/pci.ids"
   '';
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "pciconf";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix
index ea209db2b960..20c0765a2e2c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix
@@ -20,5 +20,4 @@ mkDerivation {
   MK_TESTS = "no";
   clangFixup = true;
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix
index a5444442b596..b513975edea6 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix
@@ -19,6 +19,5 @@ mkDerivation {
 
   MK_TESTS = "no";
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "procstat";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix b/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
index b343736a8cfd..4e04b2e67bb8 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/stand-efi.nix
@@ -67,5 +67,4 @@ mkDerivation {
     cp -r $BSDSRCDIR/stand/defaults $out/bin/defaults
   '';
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/su.nix b/pkgs/os-specific/bsd/freebsd/pkgs/su.nix
index bc39baabb89e..ea4b5bc2ebf4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/su.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/su.nix
@@ -23,5 +23,4 @@ mkDerivation {
   '';
 
   meta.mainProgram = "su";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
index fa7bba6025e2..fda0c7bcfb01 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/sys/package.nix
@@ -156,6 +156,5 @@ mkDerivation rec {
 
   meta = {
     description = "FreeBSD kernel and modules";
-    platforms = lib.platforms.freebsd;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
index fa31af456822..14b39730f97e 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
@@ -29,7 +29,6 @@ mkDerivation {
   meta = {
     description = "FreeBSD syslog daemon";
     maintainers = with lib.maintainers; [ artemist ];
-    platforms = lib.platforms.freebsd;
     license = lib.licenses.bsd2;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix b/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix
index 0cc1b74b9d83..31f2a1b04fe2 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix
@@ -14,6 +14,5 @@ mkDerivation {
     "debug"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
   meta.mainProgram = "tip";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix
index 07befa596e24..69d749ff8a2c 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix
@@ -15,5 +15,4 @@ mkDerivation {
     "debug"
   ];
 
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix b/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix
index b1a5e313a2ff..5085f94fe543 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/usbconfig.nix
@@ -17,5 +17,4 @@ mkDerivation {
   ];
 
   meta.mainProgram = "usbconfig";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/v4l-compat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/v4l-compat.nix
index 6b350d8b0c54..77ec54f8faa4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/v4l-compat.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/v4l-compat.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Video4Linux header files for FreeBSD";
     maintainers = [ lib.maintainers.rhelmot ];
-    platforms = lib.platforms.freebsd;
     license = lib.licenses.gpl2Only;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
index 3c368c001417..ae240daf4938 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/vidcontrol.nix
@@ -6,5 +6,4 @@ mkDerivation {
   path = "usr.sbin/vidcontrol";
 
   meta.mainProgram = "vidcontrol";
-  meta.platforms = lib.platforms.freebsd;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
index 505fa37fe2d7..8f2f3788eea1 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
@@ -40,7 +40,6 @@ mkDerivation {
   ];
 
   meta = {
-    platforms = lib.platforms.freebsd;
     license = with lib.licenses; [
       cddl
       bsd2
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix
index 71a2e9746f3a..2f949ae65f33 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zfsd.nix
@@ -33,7 +33,6 @@ mkDerivation {
 
   meta = {
     mainProgram = "zfsd";
-    platforms = lib.platforms.freebsd;
     license = with lib.licenses; [
       cddl
       bsd2
