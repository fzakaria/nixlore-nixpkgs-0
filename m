From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] cnijfilter_2_80: migrate to by-name
Date: Wed, 18 Mar 2026 01:21:45 +0000
Message-ID: <500886.patch.73dbd335e973@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/73dbd335e973e5a7f0bfe43ffac7d6004610759f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/cn/cnijfilter_2_80/package.nix   | 139 +++++++++++++++++
 .../cn/cnijfilter_2_80/patches/libpng15.patch |  23 +++
 .../patches/missing-include.patch             |  20 +++
 .../cups/drivers/cnijfilter_2_80/default.nix  | 145 ------------------
 .../cnijfilter_2_80/patches/libpng15.patch    |  23 ---
 .../patches/missing-include.patch             |  20 ---
 pkgs/top-level/all-packages.nix               |   3 -
 7 files changed, 182 insertions(+), 191 deletions(-)
 create mode 100644 pkgs/by-name/cn/cnijfilter_2_80/package.nix
 create mode 100644 pkgs/by-name/cn/cnijfilter_2_80/patches/libpng15.patch
 create mode 100644 pkgs/by-name/cn/cnijfilter_2_80/patches/missing-include.patch
 delete mode 100644 pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
 delete mode 100644 pkgs/misc/cups/drivers/cnijfilter_2_80/patches/libpng15.patch
 delete mode 100644 pkgs/misc/cups/drivers/cnijfilter_2_80/patches/missing-include.patch

diff --git a/pkgs/by-name/cn/cnijfilter_2_80/package.nix b/pkgs/by-name/cn/cnijfilter_2_80/package.nix
new file mode 100644
index 000000000000..a6845cdc73a2
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_2_80/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  fetchzip,
+  pkgsi686Linux,
+}:
+
+/*
+  this derivation is basically just a transcription of the rpm .spec
+  file included in the tarball
+*/
+
+# this driver ships with pre-compiled 32-bit binary libraries
+
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "cnijfilter";
+
+  /*
+    important note about versions: cnijfilter packages seem to use
+    versions in a non-standard way.  the version indicates which
+    printers are supported in the package.  so this package should
+    not be "upgraded" in the usual way.
+
+    instead, if you want to include another version supporting your
+    printer, you should try to abstract out the common things (which
+    should be pretty much everything except the version and the 'pr'
+    and 'pr_id' values to loop over).
+  */
+  version = "2.80";
+
+  src = fetchzip {
+    url = "https://gdlp01.c-wss.com/gds/1/0100000841/01/cnijfilter-common-2.80-1.tar.gz";
+    sha256 = "06s9nl155yxmx56056y22kz1p5b2sb5fhr3gf4ddlczjkd1xch53";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.autoconf
+    pkgsi686Linux.automake
+  ];
+  buildInputs = [
+    pkgsi686Linux.libtool
+    pkgsi686Linux.cups
+    pkgsi686Linux.popt
+    pkgsi686Linux.libtiff
+    pkgsi686Linux.libpng
+    pkgsi686Linux.ghostscript
+  ];
+
+  env.NIX_CFLAGS_COMPILE = " -std=gnu90";
+
+  patches = [
+    ./patches/missing-include.patch
+    ./patches/libpng15.patch
+  ];
+
+  postPatch = ''
+    sed -i "s|/usr/lib/cups/backend|$out/lib/cups/backend|" backend/src/Makefile.am;
+    sed -i "s|/usr|$out|" backend/src/cnij_backend_common.c;
+    sed -i "s|/usr/bin|${pkgsi686Linux.ghostscript}/bin|" pstocanonij/filter/pstocanonij.c;
+    sed -i "s|/usr/local|$out|" libs/bjexec/bjexec.c;
+  '';
+
+  configurePhase = ''
+    cd libs
+    ./autogen.sh --prefix=$out;
+
+    cd ../cngpij
+    ./autogen.sh --prefix=$out --enable-progpath=$out/bin;
+
+    cd ../pstocanonij
+    ./autogen.sh --prefix=$out --enable-progpath=$out/bin;
+
+    cd ../backend
+    ./autogen.sh --prefix=$out;
+    cd ..;
+  '';
+
+  preInstall = ''
+    mkdir -p $out/bin $out/lib/cups/filter $out/share/cups/model;
+  '';
+
+  postInstall = ''
+    for pr in mp140 mp210 ip3500 mp520 ip4500 mp610; do
+      cd ppd;
+      ./autogen.sh --prefix=$out --program-suffix=$pr
+      make clean;
+      make;
+      make install;
+
+      cd ../cnijfilter;
+      ./autogen.sh --prefix=$out --program-suffix=$pr --enable-libpath=/var/lib/cups/path/lib/bjlib --enable-binpath=$out/bin;
+      make clean;
+      make;
+      make install;
+
+      cd ..;
+    done;
+
+    mkdir -p $out/lib/bjlib;
+    for pr_id in 315 316 319 328 326 327; do
+      install -c -m 755 $pr_id/database/* $out/lib/bjlib;
+      install -c -s -m 755 $pr_id/libs_bin/*.so.* $out/lib;
+    done;
+
+    pushd $out/lib;
+    for so_file in *.so.*; do
+      ln -s $so_file ''${so_file/.so.*/}.so;
+      patchelf --set-rpath $out/lib $so_file;
+    done;
+    popd;
+  '';
+
+  /*
+    the tarball includes some pre-built shared libraries.  we run
+    'patchelf --set-rpath' on them just a few lines above, so that
+    they can find each other.  but that's not quite enough.  some of
+    those libraries load each other in non-standard ways -- they
+    don't list each other in the DT_NEEDED section.  so, if the
+    standard 'patchelf --shrink-rpath' (from
+    pkgs/development/tools/misc/patchelf/setup-hook.sh) is run on
+    them, it undoes the --set-rpath.  this prevents that.
+  */
+  dontPatchELF = true;
+
+  # fortify hardening makes the filter crash
+  # https://github.com/NixOS/nixpkgs/issues/276125
+  hardeningDisable = [ "fortify3" ];
+
+  meta = {
+    description = "Canon InkJet printer drivers for the iP5400, MP520, MP210, MP140, iP3500, and MP610 series.  (MP520 drivers also work for MX700.)";
+    homepage = "http://support-asia.canon-asia.com/content/EN/0100084101.html";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jerith666 ];
+  };
+}
diff --git a/pkgs/by-name/cn/cnijfilter_2_80/patches/libpng15.patch b/pkgs/by-name/cn/cnijfilter_2_80/patches/libpng15.patch
new file mode 100644
index 000000000000..f5b3a1b13db5
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_2_80/patches/libpng15.patch
@@ -0,0 +1,23 @@
+diff -aur cnijfilter-source-3.20-1/cnijfilter/src/bjfimage.c cnijfilter-source-3.20-1.new/cnijfilter/src/bjfimage.c
+--- cnijfilter-source-3.20-1/cnijfilter/src/bjfimage.c	2009-03-26 06:11:05.000000000 +0100
++++ cnijfilter-source-3.20-1.new/cnijfilter/src/bjfimage.c	2012-02-10 09:33:52.512334139 +0100
+@@ -1520,8 +1520,8 @@
+ 	short			tmpformat;
+ 	short			retbyte = 0;
+ 	short			bpp = 3;
+-	long			width = 0;
+-	long			length = 0;
++	png_uint_32		width = 0;
++	png_uint_32		length = 0;
+ 	long			rstep = 0;
+ 	long			RasterLength = 0;
+ 	long			i;
+@@ -1574,7 +1574,7 @@
+ 		goto onErr;
+ 	}
+ 
+-	if (setjmp (png_p->jmpbuf))
++	if (setjmp (png_jmpbuf(png_p)))
+ 	{
+ 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
+ 		goto onErr;
diff --git a/pkgs/by-name/cn/cnijfilter_2_80/patches/missing-include.patch b/pkgs/by-name/cn/cnijfilter_2_80/patches/missing-include.patch
new file mode 100644
index 000000000000..20c2d756d1eb
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter_2_80/patches/missing-include.patch
@@ -0,0 +1,20 @@
+--- a/backend/src/cnij_backend_common.c	2008-09-01 10:05:44.000000000 +0200
++++ b/backend/src/cnij_backend_common.c	2012-05-06 17:38:40.000000000 +0200
+@@ -39,6 +39,7 @@
+ // CUPS Header
+ #include <cups/cups.h>
+ #include <cups/ipp.h>
++#include <cups/ppd.h>
+ 
+ // Header file for CANON
+ #include "cnij_backend_common.h"
+--- a/cngpijmon/src/bjcupsmon_cups.c	2008-09-02 12:28:24.000000000 +0200
++++ b/cngpijmon/src/bjcupsmon_cups.c	2012-05-06 17:39:20.000000000 +0200
+@@ -21,6 +21,7 @@
+ /*** Includes ***/
+ #include <cups/cups.h>
+ #include <cups/language.h>
++#include <cups/ppd.h>
+ #include <sys/types.h>
+ #include <unistd.h>
+ #include <pwd.h>
diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
deleted file mode 100644
index 4eb454cacdbd..000000000000
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-  autoconf,
-  automake,
-  libtool,
-  cups,
-  popt,
-  libtiff,
-  libpng,
-  ghostscript,
-}:
-
-/*
-  this derivation is basically just a transcription of the rpm .spec
-  file included in the tarball
-*/
-
-stdenv.mkDerivation {
-  pname = "cnijfilter";
-
-  /*
-    important note about versions: cnijfilter packages seem to use
-    versions in a non-standard way.  the version indicates which
-    printers are supported in the package.  so this package should
-    not be "upgraded" in the usual way.
-
-    instead, if you want to include another version supporting your
-    printer, you should try to abstract out the common things (which
-    should be pretty much everything except the version and the 'pr'
-    and 'pr_id' values to loop over).
-  */
-  version = "2.80";
-
-  src = fetchzip {
-    url = "https://gdlp01.c-wss.com/gds/1/0100000841/01/cnijfilter-common-2.80-1.tar.gz";
-    sha256 = "06s9nl155yxmx56056y22kz1p5b2sb5fhr3gf4ddlczjkd1xch53";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    libtool
-    cups
-    popt
-    libtiff
-    libpng
-    ghostscript
-  ];
-
-  env.NIX_CFLAGS_COMPILE = " -std=gnu90";
-
-  patches = [
-    ./patches/missing-include.patch
-    ./patches/libpng15.patch
-  ];
-
-  postPatch = ''
-    sed -i "s|/usr/lib/cups/backend|$out/lib/cups/backend|" backend/src/Makefile.am;
-    sed -i "s|/usr|$out|" backend/src/cnij_backend_common.c;
-    sed -i "s|/usr/bin|${ghostscript}/bin|" pstocanonij/filter/pstocanonij.c;
-    sed -i "s|/usr/local|$out|" libs/bjexec/bjexec.c;
-  '';
-
-  configurePhase = ''
-    cd libs
-    ./autogen.sh --prefix=$out;
-
-    cd ../cngpij
-    ./autogen.sh --prefix=$out --enable-progpath=$out/bin;
-
-    cd ../pstocanonij
-    ./autogen.sh --prefix=$out --enable-progpath=$out/bin;
-
-    cd ../backend
-    ./autogen.sh --prefix=$out;
-    cd ..;
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin $out/lib/cups/filter $out/share/cups/model;
-  '';
-
-  postInstall = ''
-    for pr in mp140 mp210 ip3500 mp520 ip4500 mp610; do
-      cd ppd;
-      ./autogen.sh --prefix=$out --program-suffix=$pr
-      make clean;
-      make;
-      make install;
-
-      cd ../cnijfilter;
-      ./autogen.sh --prefix=$out --program-suffix=$pr --enable-libpath=/var/lib/cups/path/lib/bjlib --enable-binpath=$out/bin;
-      make clean;
-      make;
-      make install;
-
-      cd ..;
-    done;
-
-    mkdir -p $out/lib/bjlib;
-    for pr_id in 315 316 319 328 326 327; do
-      install -c -m 755 $pr_id/database/* $out/lib/bjlib;
-      install -c -s -m 755 $pr_id/libs_bin/*.so.* $out/lib;
-    done;
-
-    pushd $out/lib;
-    for so_file in *.so.*; do
-      ln -s $so_file ''${so_file/.so.*/}.so;
-      patchelf --set-rpath $out/lib $so_file;
-    done;
-    popd;
-  '';
-
-  /*
-    the tarball includes some pre-built shared libraries.  we run
-    'patchelf --set-rpath' on them just a few lines above, so that
-    they can find each other.  but that's not quite enough.  some of
-    those libraries load each other in non-standard ways -- they
-    don't list each other in the DT_NEEDED section.  so, if the
-    standard 'patchelf --shrink-rpath' (from
-    pkgs/development/tools/misc/patchelf/setup-hook.sh) is run on
-    them, it undoes the --set-rpath.  this prevents that.
-  */
-  dontPatchELF = true;
-
-  # fortify hardening makes the filter crash
-  # https://github.com/NixOS/nixpkgs/issues/276125
-  hardeningDisable = [ "fortify3" ];
-
-  meta = {
-    description = "Canon InkJet printer drivers for the iP5400, MP520, MP210, MP140, iP3500, and MP610 series.  (MP520 drivers also work for MX700.)";
-    homepage = "http://support-asia.canon-asia.com/content/EN/0100084101.html";
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode
-    ];
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jerith666 ];
-  };
-}
diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/libpng15.patch b/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/libpng15.patch
deleted file mode 100644
index f5b3a1b13db5..000000000000
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/libpng15.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff -aur cnijfilter-source-3.20-1/cnijfilter/src/bjfimage.c cnijfilter-source-3.20-1.new/cnijfilter/src/bjfimage.c
---- cnijfilter-source-3.20-1/cnijfilter/src/bjfimage.c	2009-03-26 06:11:05.000000000 +0100
-+++ cnijfilter-source-3.20-1.new/cnijfilter/src/bjfimage.c	2012-02-10 09:33:52.512334139 +0100
-@@ -1520,8 +1520,8 @@
- 	short			tmpformat;
- 	short			retbyte = 0;
- 	short			bpp = 3;
--	long			width = 0;
--	long			length = 0;
-+	png_uint_32		width = 0;
-+	png_uint_32		length = 0;
- 	long			rstep = 0;
- 	long			RasterLength = 0;
- 	long			i;
-@@ -1574,7 +1574,7 @@
- 		goto onErr;
- 	}
- 
--	if (setjmp (png_p->jmpbuf))
-+	if (setjmp (png_jmpbuf(png_p)))
- 	{
- 		png_destroy_read_struct(&png_p, &info_p, (png_infopp)NULL);
- 		goto onErr;
diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/missing-include.patch b/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/missing-include.patch
deleted file mode 100644
index 20c2d756d1eb..000000000000
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/patches/missing-include.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/backend/src/cnij_backend_common.c	2008-09-01 10:05:44.000000000 +0200
-+++ b/backend/src/cnij_backend_common.c	2012-05-06 17:38:40.000000000 +0200
-@@ -39,6 +39,7 @@
- // CUPS Header
- #include <cups/cups.h>
- #include <cups/ipp.h>
-+#include <cups/ppd.h>
- 
- // Header file for CANON
- #include "cnij_backend_common.h"
---- a/cngpijmon/src/bjcupsmon_cups.c	2008-09-02 12:28:24.000000000 +0200
-+++ b/cngpijmon/src/bjcupsmon_cups.c	2012-05-06 17:39:20.000000000 +0200
-@@ -21,6 +21,7 @@
- /*** Includes ***/
- #include <cups/cups.h>
- #include <cups/language.h>
-+#include <cups/ppd.h>
- #include <sys/types.h>
- #include <unistd.h>
- #include <pwd.h>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27d4fbd62aa0..033c5e091d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11113,9 +11113,6 @@ with pkgs;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
 
-  # this driver ships with pre-compiled 32-bit binary libraries
-  cnijfilter_2_80 = pkgsi686Linux.callPackage ../misc/cups/drivers/cnijfilter_2_80 { };
-
   faust = faust2;
 
   gajim = callPackage ../applications/networking/instant-messengers/gajim {
