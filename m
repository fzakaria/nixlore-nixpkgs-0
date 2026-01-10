From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] treewide: rename all references to xorg.libXfont2 to libxfont_2
Date: Sat, 10 Jan 2026 21:52:28 +0000
Message-ID: <478832.patch.c087a6c9fe7e@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/c087a6c9fe7e9603edae2ba0b5c9aab55afd0bb0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/nx/nx-libs/package.nix   | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix  | 3 ++-
 pkgs/by-name/xa/xarcan/package.nix    | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix  | 4 ++--
 pkgs/tools/admin/turbovnc/default.nix | 5 +++--
 5 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 9cd9eac42c99..a2ad5211dc58 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxfont_2,
   libxext,
   libxdmcp,
   libxdamage,
@@ -59,7 +60,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxdmcp
     libxext
-    xorg.libXfont2
+    libxfont_2
     xorg.libXinerama
     xorg.libXpm
     xorg.libXrandr
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index c091f5f03cf0..b4e498e7933f 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxfont_2,
   libxext,
   libxdamage,
   libx11,
@@ -158,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
       libsm
       xorg.libXft
       libxkbfile
-      xorg.libXfont2
+      libxfont_2
       libpciaccess
       libGLU
       xorg.libXrandr
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index d02bddc19934..1567b67a4ac9 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxau,
   libxdmcp,
-  libXfont2,
+  libxfont_2,
   libdrm,
   libgcrypt,
   libmd,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalPackages: rec {
     libx11
     libxau
     libxdmcp
-    libXfont2
+    libxfont_2
     libdrm
     libgcrypt
     libmd
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index f7be99834766..975ceaff14dc 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -17,7 +17,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXfont2,
+  libxfont_2,
   libXmu,
   libXpm,
   libXrender,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxfixes
-    libXfont2
+    libxfont_2
     libXmu
     libXpm
     libXrender
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 2a7de9868308..9069eb31ed58 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxfont_2,
   libxext,
   libxdmcp,
   libxdamage,
@@ -92,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage # for -DTVNC_SYSTEMX11=1
     libxdmcp # for -DTVNC_SYSTEMX11=1
     libxext
-    xorg.libXfont2 # for -DTVNC_SYSTEMX11=1
+    libxfont_2 # for -DTVNC_SYSTEMX11=1
     libxkbfile # for -DTVNC_SYSTEMX11=1
     libxshmfence
     xorg.libXi
@@ -103,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "Xfont2" X11_Xfont2_LIB' 'set(X11_Xfont2_LIB ${xorg.libXfont2}/lib/libXfont2.so)  #'
+    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "Xfont2" X11_Xfont2_LIB' 'set(X11_Xfont2_LIB ${libxfont_2}/lib/libXfont2.so)  #'
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "fontenc" X11_Fontenc_LIB' 'set(X11_Fontenc_LIB ${libfontenc}/lib/libfontenc.so)  #'
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "pixman-1" X11_Pixman_LIB' 'set(X11_Pixman_LIB ${pixman}/lib/libpixman-1.so)  #'
   '';
