From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zsnes: migrate to by-name
Date: Mon, 28 Jul 2025 13:21:10 +0000
Message-ID: <429088.patch.45ac3eb923c9@nixpkgs.nixlore.dev>
In-Reply-To: <429088@nixpkgs.nixlore.dev>
References: <429088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429088/commits/45ac3eb923c9f16535eb2a9453641dd9cc1e3f7a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/zsnes/default.nix | 100 ------------------
 .../emulators/zsnes/fortify3.patch            |  20 ----
 .../emulators/zsnes/zlib-1.3.patch            |  41 -------
 pkgs/by-name/zs/zsnes/fortify3.patch          |  20 ++++
 pkgs/by-name/zs/zsnes/package.nix             |  92 ++++++++++++++++
 pkgs/by-name/zs/zsnes/zlib-1.3.patch          |  41 +++++++
 pkgs/top-level/all-packages.nix               |   1 -
 7 files changed, 153 insertions(+), 162 deletions(-)
 delete mode 100644 pkgs/applications/emulators/zsnes/default.nix
 delete mode 100644 pkgs/applications/emulators/zsnes/fortify3.patch
 delete mode 100644 pkgs/applications/emulators/zsnes/zlib-1.3.patch
 create mode 100644 pkgs/by-name/zs/zsnes/fortify3.patch
 create mode 100644 pkgs/by-name/zs/zsnes/package.nix
 create mode 100644 pkgs/by-name/zs/zsnes/zlib-1.3.patch

diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
deleted file mode 100644
index 383e44be626a..000000000000
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nasm,
-  SDL,
-  zlib,
-  libpng,
-  ncurses,
-  libGLU,
-  libGL,
-  makeDesktopItem,
-}:
-
-let
-  desktopItem = makeDesktopItem {
-    name = "zsnes";
-    exec = "zsnes";
-    icon = "zsnes";
-    comment = "A SNES emulator";
-    desktopName = "zsnes";
-    genericName = "zsnes";
-    categories = [ "Game" ];
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "zsnes";
-  version = "1.51";
-
-  src = fetchFromGitHub {
-    owner = "emillon";
-    repo = "zsnes";
-    rev = "fc160b2538738995f600f8405d23a66b070dac02";
-    sha256 = "1gy79d5wdaacph0cc1amw7mqm7i0716n6mvav16p1svi26iz193v";
-  };
-
-  patches = [
-    ./zlib-1.3.patch
-    ./fortify3.patch
-  ];
-
-  buildInputs = [
-    nasm
-    SDL
-    zlib
-    libpng
-    ncurses
-    libGLU
-    libGL
-  ];
-
-  prePatch = ''
-    for i in $(cat debian/patches/series); do
-      echo "applying $i"
-      patch -p1 < "debian/patches/$i"
-    done
-  '';
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: initc.o:(.bss+0x28): multiple definition of `HacksDisable'; cfg.o:(.bss+0x59e3): first defined here
-  # Use pre-c++17 standard (c++17 forbids throw annotations)
-  # Use pre-c23: chips/dsp3emu.c:31:23: error: 'bool' cannot be defined via 'typedef'
-  env.NIX_CFLAGS_COMPILE = "-fcommon -std=c++14 -std=gnu17";
-
-  preConfigure = ''
-    cd src
-    sed -i "/^STRIP/d" configure
-    sed -i "/\$STRIP/d" configure
-  '';
-
-  configureFlags = [ "--enable-release" ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    function installIcon () {
-        mkdir -p $out/share/icons/hicolor/$1/apps/
-        cp icons/$1x32.png $out/share/icons/hicolor/$1/apps/zsnes.png
-    }
-    installIcon "16x16"
-    installIcon "32x32"
-    installIcon "48x48"
-    installIcon "64x64"
-
-    mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
-  '';
-
-  meta = {
-    description = "Super Nintendo Entertainment System Emulator";
-    license = lib.licenses.gpl2Plus;
-    homepage = "https://www.zsnes.com";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    mainProgram = "zsnes";
-  };
-}
diff --git a/pkgs/applications/emulators/zsnes/fortify3.patch b/pkgs/applications/emulators/zsnes/fortify3.patch
deleted file mode 100644
index cbd55a1c7af1..000000000000
--- a/pkgs/applications/emulators/zsnes/fortify3.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-pal16bxcl is an array of 256 dwords, not bytes:
-    src/endmem.asm:NEWSYM pal16bxcl, resd 256
-
-While at it fixes off-by-4 out of bounds exit.
-
-Detected by _FORTIFY_SOURCE=3:
-    *** buffer overflow detected ***: terminated
-    #7  0x08057c14 in memset (__len=2, __ch=255, __dest=<optimized out>) at ...-glibc-2.38-23-dev/include/bits/string_fortified.h:59
-#8  clearmem () at initc.c:1461
---- a/src/initc.c
-+++ b/src/initc.c
-@@ -1389,7 +1389,7 @@ extern unsigned char vidmemch8[4096];
- extern unsigned char pal16b[1024];
- extern unsigned char pal16bcl[1024];
- extern unsigned char pal16bclha[1024];
--extern unsigned char pal16bxcl[256];
-+extern unsigned char pal16bxcl[1024];
- extern unsigned char SPCRAM[65472];
- unsigned char *SPCState = SPCRAM;
- 
diff --git a/pkgs/applications/emulators/zsnes/zlib-1.3.patch b/pkgs/applications/emulators/zsnes/zlib-1.3.patch
deleted file mode 100644
index 0c4771f08925..000000000000
--- a/pkgs/applications/emulators/zsnes/zlib-1.3.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-Add support for 2-digit zlib version like "1.3".
---- a/src/acinclude.m4
-+++ b/src/acinclude.m4
-@@ -67,7 +67,7 @@ char* my_strdup (char *str)
- 
- int main (int argc, char *argv[])
- {
--  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version;
-+  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version = 0;
- 
-   char *zlibver, *tmp_version;
- 
-@@ -85,7 +85,7 @@ int main (int argc, char *argv[])
-     printf("%s, bad version string for\n\tmin_zlib_version... ", "$min_zlib_version");
-     exit(1);
-   }
--  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3) {
-+  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3 && sscanf(zlibver, "%d.%d", &zlib_major_version, &zlib_minor_version) != 2) {
-     printf("%s, bad version string given\n", zlibver);
-     puts("\tby zlib, sometimes due to very old zlibs that didnt correctly");
-     printf("\tdefine their version. Please upgrade if you are running an\n\told zlib... ");
---- a/src/configure
-+++ b/src/configure
-@@ -3817,7 +3817,7 @@ char* my_strdup (char *str)
- 
- int main (int argc, char *argv[])
- {
--  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version;
-+  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version = 0;
- 
-   char *zlibver, *tmp_version;
- 
-@@ -3835,7 +3835,7 @@ int main (int argc, char *argv[])
-     printf("%s, bad version string for\n\tmin_zlib_version... ", "$min_zlib_version");
-     exit(1);
-   }
--  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3) {
-+  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3 && sscanf(zlibver, "%d.%d", &zlib_major_version, &zlib_minor_version) != 2) {
-     printf("%s, bad version string given\n", zlibver);
-     puts("\tby zlib, sometimes due to very old zlibs that didnt correctly");
-     printf("\tdefine their version. Please upgrade if you are running an\n\told zlib... ");
diff --git a/pkgs/by-name/zs/zsnes/fortify3.patch b/pkgs/by-name/zs/zsnes/fortify3.patch
new file mode 100644
index 000000000000..cbd55a1c7af1
--- /dev/null
+++ b/pkgs/by-name/zs/zsnes/fortify3.patch
@@ -0,0 +1,20 @@
+pal16bxcl is an array of 256 dwords, not bytes:
+    src/endmem.asm:NEWSYM pal16bxcl, resd 256
+
+While at it fixes off-by-4 out of bounds exit.
+
+Detected by _FORTIFY_SOURCE=3:
+    *** buffer overflow detected ***: terminated
+    #7  0x08057c14 in memset (__len=2, __ch=255, __dest=<optimized out>) at ...-glibc-2.38-23-dev/include/bits/string_fortified.h:59
+#8  clearmem () at initc.c:1461
+--- a/src/initc.c
++++ b/src/initc.c
+@@ -1389,7 +1389,7 @@ extern unsigned char vidmemch8[4096];
+ extern unsigned char pal16b[1024];
+ extern unsigned char pal16bcl[1024];
+ extern unsigned char pal16bclha[1024];
+-extern unsigned char pal16bxcl[256];
++extern unsigned char pal16bxcl[1024];
+ extern unsigned char SPCRAM[65472];
+ unsigned char *SPCState = SPCRAM;
+ 
diff --git a/pkgs/by-name/zs/zsnes/package.nix b/pkgs/by-name/zs/zsnes/package.nix
new file mode 100644
index 000000000000..837a275421c4
--- /dev/null
+++ b/pkgs/by-name/zs/zsnes/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkgsi686Linux,
+}:
+
+let
+  desktopItem = pkgsi686Linux.makeDesktopItem {
+    name = "zsnes";
+    exec = "zsnes";
+    icon = "zsnes";
+    comment = "A SNES emulator";
+    desktopName = "zsnes";
+    genericName = "zsnes";
+    categories = [ "Game" ];
+  };
+
+in
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "zsnes";
+  version = "1.51";
+
+  src = fetchFromGitHub {
+    owner = "emillon";
+    repo = "zsnes";
+    rev = "fc160b2538738995f600f8405d23a66b070dac02";
+    sha256 = "1gy79d5wdaacph0cc1amw7mqm7i0716n6mvav16p1svi26iz193v";
+  };
+
+  patches = [
+    ./zlib-1.3.patch
+    ./fortify3.patch
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.nasm
+    pkgsi686Linux.SDL
+    pkgsi686Linux.zlib
+    pkgsi686Linux.libpng
+    pkgsi686Linux.ncurses
+    pkgsi686Linux.libGLU
+    pkgsi686Linux.libGL
+  ];
+
+  prePatch = ''
+    for i in $(cat debian/patches/series); do
+      echo "applying $i"
+      patch -p1 < "debian/patches/$i"
+    done
+  '';
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: initc.o:(.bss+0x28): multiple definition of `HacksDisable'; cfg.o:(.bss+0x59e3): first defined here
+  # Use pre-c++17 standard (c++17 forbids throw annotations)
+  # Use pre-c23: chips/dsp3emu.c:31:23: error: 'bool' cannot be defined via 'typedef'
+  env.NIX_CFLAGS_COMPILE = "-fcommon -std=c++14 -std=gnu17";
+
+  preConfigure = ''
+    cd src
+    sed -i "/^STRIP/d" configure
+    sed -i "/\$STRIP/d" configure
+  '';
+
+  configureFlags = [ "--enable-release" ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    function installIcon () {
+        mkdir -p $out/share/icons/hicolor/$1/apps/
+        cp icons/$1x32.png $out/share/icons/hicolor/$1/apps/zsnes.png
+    }
+    installIcon "16x16"
+    installIcon "32x32"
+    installIcon "48x48"
+    installIcon "64x64"
+
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = {
+    description = "Super Nintendo Entertainment System Emulator";
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://www.zsnes.com";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "zsnes";
+  };
+}
diff --git a/pkgs/by-name/zs/zsnes/zlib-1.3.patch b/pkgs/by-name/zs/zsnes/zlib-1.3.patch
new file mode 100644
index 000000000000..0c4771f08925
--- /dev/null
+++ b/pkgs/by-name/zs/zsnes/zlib-1.3.patch
@@ -0,0 +1,41 @@
+Add support for 2-digit zlib version like "1.3".
+--- a/src/acinclude.m4
++++ b/src/acinclude.m4
+@@ -67,7 +67,7 @@ char* my_strdup (char *str)
+ 
+ int main (int argc, char *argv[])
+ {
+-  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version;
++  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version = 0;
+ 
+   char *zlibver, *tmp_version;
+ 
+@@ -85,7 +85,7 @@ int main (int argc, char *argv[])
+     printf("%s, bad version string for\n\tmin_zlib_version... ", "$min_zlib_version");
+     exit(1);
+   }
+-  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3) {
++  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3 && sscanf(zlibver, "%d.%d", &zlib_major_version, &zlib_minor_version) != 2) {
+     printf("%s, bad version string given\n", zlibver);
+     puts("\tby zlib, sometimes due to very old zlibs that didnt correctly");
+     printf("\tdefine their version. Please upgrade if you are running an\n\told zlib... ");
+--- a/src/configure
++++ b/src/configure
+@@ -3817,7 +3817,7 @@ char* my_strdup (char *str)
+ 
+ int main (int argc, char *argv[])
+ {
+-  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version;
++  int major, minor, micro, zlib_major_version, zlib_minor_version, zlib_micro_version = 0;
+ 
+   char *zlibver, *tmp_version;
+ 
+@@ -3835,7 +3835,7 @@ int main (int argc, char *argv[])
+     printf("%s, bad version string for\n\tmin_zlib_version... ", "$min_zlib_version");
+     exit(1);
+   }
+-  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3) {
++  if (sscanf(zlibver, "%d.%d.%d", &zlib_major_version, &zlib_minor_version, &zlib_micro_version) != 3 && sscanf(zlibver, "%d.%d", &zlib_major_version, &zlib_minor_version) != 2) {
+     printf("%s, bad version string given\n", zlibver);
+     puts("\tby zlib, sometimes due to very old zlibs that didnt correctly");
+     printf("\tdefine their version. Please upgrade if you are running an\n\told zlib... ");
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 482e12986ad6..0467c1e73a3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1257,7 +1257,6 @@ with pkgs;
 
   winetricks = callPackage ../applications/emulators/wine/winetricks.nix { };
 
-  zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };
   zsnes2 = pkgsi686Linux.callPackage ../applications/emulators/zsnes/2.x.nix { };
 
   ### APPLICATIONS/EMULATORS/RETROARCH
