From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] treewide: rename all references to xorg.libXaw to libxaw
Date: Sat, 10 Jan 2026 21:52:21 +0000
Message-ID: <478832.patch.992e5a2f3c37@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/992e5a2f3c373a942af6ae314ebf45458747d412
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/emacs/make-emacs.nix              | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 .../networking/remote/citrix-workspace/generic.nix          | 3 ++-
 pkgs/applications/office/libreoffice/default.nix            | 3 ++-
 pkgs/by-name/au/autocutsel/package.nix                      | 4 ++--
 pkgs/by-name/bo/bottles/package.nix                         | 2 +-
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ce/cernlib/package.nix                         | 3 ++-
 pkgs/by-name/da/darcnes/package.nix                         | 4 ++--
 pkgs/by-name/el/eli/package.nix                             | 3 ++-
 pkgs/by-name/gp/gpsd/package.nix                            | 4 ++--
 pkgs/by-name/gr/groff/package.nix                           | 4 ++--
 pkgs/by-name/li/libngspice/package.nix                      | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/na/nas/package.nix                             | 4 ++--
 pkgs/by-name/nc/ncview/package.nix                          | 3 ++-
 pkgs/by-name/ne/nethack/package.nix                         | 4 ++--
 pkgs/by-name/si/sil/package.nix                             | 4 ++--
 pkgs/by-name/sn/snake4/package.nix                          | 3 ++-
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/x3/x3270/package.nix                           | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xb/xbomb/package.nix                           | 4 ++--
 pkgs/by-name/xc/xconq/package.nix                           | 4 ++--
 pkgs/by-name/xc/xcruiser/package.nix                        | 4 ++--
 pkgs/by-name/xe/xedit/package.nix                           | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                            | 4 ++--
 pkgs/by-name/xl/xlogo/package.nix                           | 3 ++-
 pkgs/by-name/xs/xsok/package.nix                            | 4 ++--
 pkgs/by-name/xs/xspim/package.nix                           | 3 ++-
 pkgs/by-name/xt/xterm/package.nix                           | 3 ++-
 pkgs/by-name/xv/xvkbd/package.nix                           | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/development/compilers/gcl/default.nix                  | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/tools/graphics/gnuplot/default.nix                     | 4 ++--
 pkgs/tools/inputmethods/m17n-lib/otf.nix                    | 4 ++--
 pkgs/tools/typesetting/tex/texlive/bin.nix                  | 6 +++---
 39 files changed, 77 insertions(+), 68 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f9e5c7367dcd..cf3e020bf5b7 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -30,7 +30,7 @@
   harfbuzz,
   imagemagick,
   jansson,
-  libXaw,
+  libxaw,
   libXcursor,
   libXft,
   libXi,
@@ -335,7 +335,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withX [
     Xaw3d
     giflib
-    libXaw
+    libxaw
     libXpm
     libXrandr
     libjpeg
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 6c782ae019b9..38663a7debf2 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -21,7 +21,7 @@
   libsm,
   libXpm,
   libXt,
-  libXaw,
+  libxaw,
   libxau,
   libXmu,
   libsodium,
@@ -183,7 +183,7 @@ stdenv.mkDerivation {
     libXext
     libXpm
     libXt
-    libXaw
+    libxaw
     libxau
     libXmu
   ]
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 0875d052f31c..e5ae4789797f 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxaw,
   libx11,
   xprop,
   xdpyinfo,
@@ -204,7 +205,7 @@ stdenv.mkDerivation rec {
     (lib.getLib systemd)
     woff2
     xorg.libXScrnSaver
-    xorg.libXaw
+    libxaw
     xorg.libXmu
     xorg.libXtst
     zlib
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index f9361da832db..7f3fdd50345a 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libxaw,
   libx11,
   libpthread-stubs,
   libxshmfence,
@@ -437,7 +438,7 @@ stdenv.mkDerivation (finalAttrs: {
       libGLU
       libtool
       libx11
-      xorg.libXaw
+      libxaw
       xorg.libXdmcp
       xorg.libXext
       xorg.libXi
diff --git a/pkgs/by-name/au/autocutsel/package.nix b/pkgs/by-name/au/autocutsel/package.nix
index e3a46c31fa7c..d6689fbe6a01 100644
--- a/pkgs/by-name/au/autocutsel/package.nix
+++ b/pkgs/by-name/au/autocutsel/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXaw
+    libxaw
   ];
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index eeebd6fc7727..b994ac7f3470 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -31,7 +31,7 @@ let
             libpthread-stubs
             libsm
             libx11
-            xorg.libXaw
+            libxaw
             libxcb
             xorg.libXcomposite
             xorg.libXcursor
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 1ff28afca46a..9e51b3202771 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -21,7 +21,7 @@
   ncompress,
   mkfontscale,
   tcl,
-  libXaw,
+  libxaw,
   libxcrypt,
   glibcLocales,
   autoPatchelfHook,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libXdmcp
     libXScrnSaver
     tcl
-    libXaw
+    libxaw
     ksh
     libxcrypt
     libXpm
diff --git a/pkgs/by-name/ce/cernlib/package.nix b/pkgs/by-name/ce/cernlib/package.nix
index 1b47a8a1f800..802eb09474e1 100644
--- a/pkgs/by-name/ce/cernlib/package.nix
+++ b/pkgs/by-name/ce/cernlib/package.nix
@@ -10,6 +10,7 @@
   libnsl,
   motif,
   xorg,
+  libxaw,
   libx11,
   libxcrypt,
 }:
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
     gfortran
     openssl
     libx11
-    xorg.libXaw
+    libxaw
     xorg.libXft
     xorg.libXt
     libxcrypt
diff --git a/pkgs/by-name/da/darcnes/package.nix b/pkgs/by-name/da/darcnes/package.nix
index 5fff3d26ce1e..893552456ab8 100644
--- a/pkgs/by-name/da/darcnes/package.nix
+++ b/pkgs/by-name/da/darcnes/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXt,
   libXext,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libXt
     libXext
-    libXaw
+    libxaw
   ];
   installPhase = "install -Dt $out/bin darcnes";
 
diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index d10deace7f5c..f6f9f7404a1b 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -9,6 +9,7 @@
   tk,
   ncurses,
   xorg,
+  libxaw,
   libx11,
   file,
 }:
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     fontconfig
     libx11.dev
     xorg.libXt.dev
-    xorg.libXaw.dev
+    libxaw.dev
     xorg.libXext.dev
   ];
 
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 3a4e648db8c1..09ba889f1f3e 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libXt,
   libXpm,
-  libXaw,
+  libxaw,
   libXext,
   gobject-introspection,
   pango,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     dbus-glib
     gdk-pixbuf
     libx11
-    libXaw
+    libxaw
     libXext
     libXpm
     libXt
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index fc96b88f7a2e..dceb33e9f8aa 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -7,7 +7,7 @@
   ghostscript,
   gawk,
   libx11,
-  libXaw,
+  libxaw,
   libXt,
   libXmu, # for postscript and html output
   enableHtml ? false,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     ghostscript
     gawk
     libx11
-    libXaw
+    libxaw
     libXt
     libXmu
   ]
diff --git a/pkgs/by-name/li/libngspice/package.nix b/pkgs/by-name/li/libngspice/package.nix
index dfb1e6244a40..b12652c8afc9 100644
--- a/pkgs/by-name/li/libngspice/package.nix
+++ b/pkgs/by-name/li/libngspice/package.nix
@@ -6,7 +6,7 @@
   bison,
   fftw,
   withNgshared ? true,
-  libXaw,
+  libxaw,
   libXext,
   llvmPackages,
   readline,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     readline
   ]
   ++ lib.optionals (!withNgshared) [
-    libXaw
+    libxaw
     libXext
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index d10cb860d86f..6ddfbeaca67a 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -38,7 +38,7 @@ let
       xorg.libXinerama
       libsm
       xorg.libXv
-      xorg.libXaw
+      libxaw
       xorg.libXi
       xorg.libXcursor
       xorg.libXcomposite
diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index fff7f6b86b07..7798bc5d8e1c 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -7,7 +7,7 @@
   gccmakedep,
   imake,
   libxau,
-  libXaw,
+  libxaw,
   libXext,
   libXpm,
   libXt,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxau
-    libXaw
+    libxaw
     libXext
     libXpm
     libXt
diff --git a/pkgs/by-name/nc/ncview/package.nix b/pkgs/by-name/nc/ncview/package.nix
index 85c241c84f11..6de44de0325f 100644
--- a/pkgs/by-name/nc/ncview/package.nix
+++ b/pkgs/by-name/nc/ncview/package.nix
@@ -7,6 +7,7 @@
   udunits,
   netcdf,
   xorg,
+  libxaw,
   libx11,
   libsm,
   libice,
@@ -35,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    xorg.libXaw
+    libxaw
     xorg.libXt
   ];
 
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 53c0dc015f7f..3bc6f2748c51 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -12,7 +12,7 @@
   buildPackages,
   x11Mode ? false,
   qtMode ? false,
-  libXaw,
+  libxaw,
   libXext,
   libXpm,
   bdftopcf,
@@ -76,7 +76,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
     ncurses
   ]
   ++ lib.optionals x11Mode [
-    libXaw
+    libxaw
     libXext
     libXpm
   ]
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index da55905caf7f..1ae84724e475 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -5,7 +5,7 @@
   fetchzip,
   ncurses,
   libx11,
-  libXaw,
+  libxaw,
   libXt,
   libXext,
   libXmu,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     ncurses
     libx11
-    libXaw
+    libxaw
     libXt
     libXext
     libXmu
diff --git a/pkgs/by-name/sn/snake4/package.nix b/pkgs/by-name/sn/snake4/package.nix
index 6d8249861b53..ec8d9d251205 100644
--- a/pkgs/by-name/sn/snake4/package.nix
+++ b/pkgs/by-name/sn/snake4/package.nix
@@ -5,6 +5,7 @@
   shhmsg,
   shhopt,
   xorg,
+  libxaw,
   libx11,
 }:
 
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXt
     xorg.libXpm
-    xorg.libXaw
+    libxaw
     xorg.libXext
   ];
 
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 0d0bd5728e5d..624cc7f74260 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -8,7 +8,7 @@
   gccmakedep,
   libXt,
   libXmu,
-  libXaw,
+  libxaw,
   libXext,
   libsm,
   libice,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     xorgproto
     libXt
     libXmu
-    libXaw
+    libxaw
     libXext
     libsm
     libice
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 5a0ff30164ab..3c2f952e4d1c 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -7,7 +7,7 @@
   expat,
   libx11,
   libXt,
-  libXaw,
+  libxaw,
   libXmu,
   bdftopcf,
   mkfontscale,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     libx11
     libXt
-    libXaw
+    libxaw
     libXmu
     bdftopcf
     mkfontscale
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index a11c8e3b502d..69026c7b47b4 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -12,7 +12,7 @@
   xorgproto,
   libv4l,
   libfs,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   libsm,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     perl
     alsa-lib
     aalib
-    libXaw
+    libxaw
     libXpm
     libXext
     libsm
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 92915b9be03f..c2866a7eef44 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -6,7 +6,7 @@
   libx11,
   xorgproto,
   libXt,
-  libXaw,
+  libxaw,
   libsm,
   libice,
   libXmu,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libXt
-    libXaw
+    libxaw
     libsm
     libice
     libXmu
diff --git a/pkgs/by-name/xb/xbomb/package.nix b/pkgs/by-name/xb/xbomb/package.nix
index 66274f7dd5ca..6e9aab980994 100644
--- a/pkgs/by-name/xb/xbomb/package.nix
+++ b/pkgs/by-name/xb/xbomb/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXaw
+    libxaw
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index b5c09565f0d5..175bb2adf091 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   libx11,
   libXmu,
-  libXaw,
+  libxaw,
   libXt,
   tcl,
   tk,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libx11
     libXmu
-    libXaw
+    libxaw
     libXt
     tcl
     tk
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index 637dbf9b8775..dc0c20a48797 100644
--- a/pkgs/by-name/xc/xcruiser/package.nix
+++ b/pkgs/by-name/xc/xcruiser/package.nix
@@ -5,7 +5,7 @@
   gccmakedep,
   imake,
   libXt,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   copyDesktopItems,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libXt
-    libXaw
+    libxaw
     libXpm
     libXext
   ];
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 82916604089a..61c9717d7ef9 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   utilmacros,
   libx11,
-  libXaw,
+  libxaw,
   libXmu,
   libXt,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXaw
+    libxaw
     libXmu
     libXt
   ];
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index fd2e3ca1b263..6838533ee7bd 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -10,7 +10,7 @@
   libXi,
   libXp,
   Xaw3d,
-  libXaw,
+  libxaw,
   libXft,
   fig2dev,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libXi
     libXp
     Xaw3d
-    libXaw
+    libxaw
     libXft
   ];
 
diff --git a/pkgs/by-name/xl/xlogo/package.nix b/pkgs/by-name/xl/xlogo/package.nix
index d6ec4cda3843..20d7b7ef4857 100644
--- a/pkgs/by-name/xl/xlogo/package.nix
+++ b/pkgs/by-name/xl/xlogo/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   xorg,
+  libxaw,
   libx11,
   libsm,
   autoreconfHook,
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     xorg.libXext
     libsm
     xorg.libXmu
-    xorg.libXaw
+    libxaw
     xorg.libXt
   ];
 
diff --git a/pkgs/by-name/xs/xsok/package.nix b/pkgs/by-name/xs/xsok/package.nix
index a28d7eb8c254..964e224090b1 100644
--- a/pkgs/by-name/xs/xsok/package.nix
+++ b/pkgs/by-name/xs/xsok/package.nix
@@ -5,7 +5,7 @@
   libx11,
   imake,
   libXt,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   withNethackLevels ? true,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXt
-    libXaw
+    libxaw
     libXpm
     libXext
   ];
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 56eda0434f14..3215225217ad 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -6,6 +6,7 @@
   bison,
   flex,
   xorg,
+  libxaw,
   libx11,
   libsm,
   libice,
@@ -30,7 +31,7 @@ stdenv.mkDerivation {
     libice
     libsm
     libx11
-    xorg.libXaw
+    libxaw
     xorg.libXext
     xorg.libXmu
     xorg.libXpm
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 94eacba6985a..306ea4f4873c 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  libxaw,
   libx11,
   libsm,
   libice,
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    xorg.libXaw
+    libxaw
     xorgproto
     xorg.libXt
     xorg.libXext
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 40ca170fb90d..3bcb7ce672ed 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libXt,
-  libXaw,
+  libxaw,
   libXtst,
   libXi,
   libXpm,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libXt
-    libXaw
+    libxaw
     libXtst
     xorgproto
     libXi
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 29c6a6e373ae..98ee44f80f24 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libxau,
-  libXaw,
+  libxaw,
   libXdmcp,
   libXext,
   libXfixes,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libGLU
     libx11
     libxau
-    libXaw
+    libxaw
     libXdmcp
     libXext
     libXfixes
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 0af447c1bf42..43aef9d7d085 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -15,7 +15,7 @@
   gmp,
   libXext,
   libXt,
-  libXaw,
+  libxaw,
   libXmu,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libXi
     libXext
     libXt
-    libXaw
+    libxaw
     libXmu
     zlib
     which
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index dd6b6cad511b..28714589e2fe 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -19,7 +19,7 @@
   libice,
   libsm,
   libx11,
-  libXaw,
+  libxaw,
   libXmu,
   libXrandr,
   libXrender,
@@ -87,7 +87,7 @@ let
         libice
         libsm
         libx11
-        libXaw
+        libxaw
         libXmu
         libXrandr
         libXrender
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index cef1925d0482..35f163063a42 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -20,7 +20,7 @@
   libx11 ? null,
   libXt ? null,
   libXpm ? null,
-  libXaw ? null,
+  libxaw ? null,
   aquaterm ? false,
   withWxGTK ? false,
   wxGTK32,
@@ -69,7 +69,7 @@ in
     libx11
     libXpm
     libXt
-    libXaw
+    libxaw
   ]
   ++ lib.optionals withQt [
     qtbase
diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
index 92dc9f5d0683..e25704c14b21 100644
--- a/pkgs/tools/inputmethods/m17n-lib/otf.nix
+++ b/pkgs/tools/inputmethods/m17n-lib/otf.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   pkg-config,
   autoreconfHook,
-  xorg,
+  libxaw,
   freetype,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    xorg.libXaw
+    libxaw
     freetype
   ];
 
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 185d11326b90..378d8dc50250 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -14,7 +14,7 @@
   freetype,
   ttfautohint,
   gd,
-  libXaw,
+  libxaw,
   icu,
   ghostscript,
   libXpm,
@@ -752,11 +752,11 @@ rec {
       freetype
       ghostscript
       libx11
-      xorg.libXaw
+      libxaw
       xorg.libXi
       xorg.libXpm
       xorg.libXmu
-      xorg.libXaw
+      libxaw
       xorg.libXext
       xorg.libXfixes
     ];
