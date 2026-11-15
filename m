From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molden: 6.3 -> 7.3
Date: Sun, 15 Nov 2026 16:50:36 +0000
Message-ID: <588664.patch.d09484007f76@nixpkgs.nixlore.dev>
In-Reply-To: <588664@nixpkgs.nixlore.dev>
References: <588664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588664/commits/d09484007f763def1e816ef8c55d5c3eb446b3ba
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* switch to finalAttrs
* add strictDeps and __structuredAttrs
---
 .../mo/molden/dont_register_file_types.patch  | 29 ---------
 pkgs/by-name/mo/molden/package.nix            | 45 +++++++++-----
 pkgs/by-name/mo/molden/realpath-buffers.patch | 61 +++++++++++++++++++
 3 files changed, 90 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/mo/molden/dont_register_file_types.patch
 create mode 100644 pkgs/by-name/mo/molden/realpath-buffers.patch

diff --git a/pkgs/by-name/mo/molden/dont_register_file_types.patch b/pkgs/by-name/mo/molden/dont_register_file_types.patch
deleted file mode 100644
index 75ce593ed29a..000000000000
--- a/pkgs/by-name/mo/molden/dont_register_file_types.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/makefile b/makefile
-index 58a9e74..64615b6 100644
---- a/makefile
-+++ b/makefile
-@@ -32,8 +32,6 @@ os :=
- ifeq ($(uname), Linux)
-  os := $(shell head -n 1 /etc/issue | cut -d" " -f1)
-  ifeq ($(os), Ubuntu)
--    EXTEN = exten
--    EXTENZ = exten2
-     LIBSG = -L/usr/X11R6/lib -lGLU -lGL -lX11 -lm
-  endif
-  ifeq ($(os), Debian)
-@@ -278,7 +276,7 @@ LIBSOGL = -lglut -lGLU -lGL -lXmu -lX11 -lm
- #
- #LIBSG = -L/usr/X11R6/lib -Wl,-framework -Wl,GLUT -Wl,-framework -Wl,OpenGL -Wl,-framework -Wl,Cocoa -lGLU -lGL -lXmu -lX11 -lm
- 
--all:	molden gmolden ambfor/ambfor ambfor/ambmd surf/surf $(EXTEN)
-+all:	molden gmolden ambfor/ambfor ambfor/ambmd surf/surf
- xwin.o:	xwin.c rots.h
- xwingl.o:	xwin.c rots.h
- 
-@@ -344,5 +342,5 @@ exten:
- exten2:
- 	./register_extension.sh /usr/local/bin
- 
--install:	$(EXTENZ)
-+install:
- 	sudo install -t /usr/local/bin -m 755 molden gmolden ambfor/ambfor ambfor/ambmd surf/surf
diff --git a/pkgs/by-name/mo/molden/package.nix b/pkgs/by-name/mo/molden/package.nix
index 557a775157cd..144f12bcbaee 100644
--- a/pkgs/by-name/mo/molden/package.nix
+++ b/pkgs/by-name/mo/molden/package.nix
@@ -9,39 +9,52 @@
   libx11,
 }:
 
-stdenv.mkDerivation rec {
-  version = "6.3";
+stdenv.mkDerivation (finalAttrs: {
+  version = "7.3";
   pname = "molden";
 
   src = fetchurl {
-    url = "https://ftp.science.ru.nl/Molden//molden${version}.tar.gz";
-    sha256 = "02qi16pz2wffn3cc47dpjqhfafzwfmb79waw4nnhfyir8a4h3cq1";
+    url = "https://ftp.science.ru.nl/Molden//molden${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-hw9PpmNSKXkbsJu70H9RRWsskBAdc1ZNxH7XdpuMB6E=";
   };
 
-  nativeBuildInputs = [ which ];
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    which
     gfortran
+  ];
+
+  buildInputs = [
     libGLU
     libx11
     libxmu
   ];
 
-  patches = [ ./dont_register_file_types.patch ];
+  patches = [
+    # realpath() needs a PATH_MAX sized buffer, otherwise _FORTIFY_SOURCE aborts
+    ./realpath-buffers.patch
+  ];
 
   # fix build with GCC 14+
   env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int -Wno-return-mismatch -std=gnu17";
 
   postPatch = ''
-    substituteInPlace ./makefile --replace '-L/usr/X11R6/lib'  "" \
-                                 --replace '-I/usr/X11R6/include' "" \
-                                 --replace '/usr/local/' $out/ \
-                                 --replace 'sudo' "" \
-                                 --replace '-C surf depend' '-C surf' \
-                                 --replace 'FFLAGS =' 'FFLAGS = -fallow-argument-mismatch'
+    substituteInPlace ./makefile --replace-fail '-L/usr/X11R6/lib'  "" \
+                                 --replace-fail '-I/usr/X11R6/include' "" \
+                                 --replace-fail '/usr/local/' $out/ \
+                                 --replace-fail 'sudo' "" \
+                                 --replace-fail '$(MAKE) -C src/surf depend' "" \
+                                 --replace-fail 'FFLAGS += -g' 'FFLAGS += -fallow-argument-mismatch -g'
+
+    substituteInPlace src/ambfor/makefile --replace-fail 'FFLAGS =' 'FFLAGS = -fallow-argument-mismatch'
+    substituteInPlace docker/makefile --replace-fail 'FFLAGS = -g' 'FFLAGS = -fallow-argument-mismatch -g'
 
-    substituteInPlace ambfor/makefile --replace 'FFLAGS =' 'FFLAGS = -fallow-argument-mismatch'
+    # open() with O_CREAT requires a mode argument (fails with _FORTIFY_SOURCE)
+    substituteInPlace src/xwin.c --replace-fail 'open("log",O_CREAT|O_WRONLY)' 'open("log",O_CREAT|O_WRONLY,0644)'
 
-    sed -i '/^# DO NOT DELETE THIS LINE/q;' surf/Makefile
+    sed -i '/^# DO NOT DELETE THIS LINE/q;' src/surf/Makefile
   '';
 
   preInstall = ''
@@ -62,4 +75,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ markuskowa ];
   };
-}
+})
diff --git a/pkgs/by-name/mo/molden/realpath-buffers.patch b/pkgs/by-name/mo/molden/realpath-buffers.patch
new file mode 100644
index 000000000000..d72b925b5f2a
--- /dev/null
+++ b/pkgs/by-name/mo/molden/realpath-buffers.patch
@@ -0,0 +1,61 @@
+--- a/docker/concat.c
++++ b/docker/concat.c
+@@ -152,8 +152,8 @@
+ #define TOANG 0.52917706
+ static int tmpon = 0;
+ static char home_dir[MAXSTRLEN] = " ";
+-static char molden_root[MAXSTRLEN] = " ";
+-static char molden_rootb[MAXSTRLEN] = " ";
++static char molden_root[PATH_MAX] = " ";
++static char molden_rootb[PATH_MAX] = " ";
+ static char dckout[MAXPATHLEN] = "dock.mol2";
+ 
+ #define MEXCL 10
+--- a/src/ambfor/alloc.c
++++ b/src/ambfor/alloc.c
+@@ -18,9 +18,9 @@
+ #define MAXCMD5 512
+ 
+ static int tmpon = 1;
+-static char molden_root[MAXSTRLEN] = " ";
+-static char molden_rootb[MAXSTRLEN] = " ";
+-static char tmpstr[MAXSTRLEN+5] = " ";
++static char molden_root[PATH_MAX] = " ";
++static char molden_rootb[PATH_MAX] = " ";
++static char tmpstr[PATH_MAX] = " ";
+ static char cmdtmp[MAXSTRLEN+5] = " ";
+ static char *olddir;
+ 
+--- a/src/xwin.c
++++ b/src/xwin.c
+@@ -1873,9 +1873,9 @@
+ static int nhframes = 0;
+ static int tmpon = 0;
+ static char home_dir[MAXSTRLEN] = " ";
+-static char molden_root[MAXSTRLEN] = " ";
+-static char molden_rootb[MAXSTRLEN] = " ";
+-static char TMPdir[MAXPATHLEN] = " ";
++static char molden_root[PATH_MAX] = " ";
++static char molden_rootb[PATH_MAX] = " ";
++static char TMPdir[PATH_MAX] = " ";
+ static char jobname[MAXSTRLEN] = " ";
+ static char *olddir;
+ 
+@@ -66861,7 +66861,7 @@
+    char **hetz;
+    char *strp;
+    char *wwwstr = "ftp://ftp.ebi.ac.uk/pub/databases/msd/pdbechem/files/cml/";
+-   char resolved[MAXSTRLEN];
++   char resolved[PATH_MAX];
+ 
+    aihet = abs(ihet);
+ 
+@@ -82209,7 +82209,7 @@
+ {
+     char cmdfil[MAXCMD5];
+     char cmdfil2[MAXCMD5];
+-    char resolved[MAXCMD5];
++    char resolved[PATH_MAX];
+     char qsarlog[MAXCMD5];
+     char qsarinp[MAXCMD5];
+ 
