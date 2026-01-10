From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] treewide: rename all references to xorg.pixman to pixman
Date: Sat, 10 Jan 2026 21:51:21 +0000
Message-ID: <478832.patch.78a38b167a65@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/78a38b167a65ca362d874e04bb5c5a70f5cd1d4e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 ++-
 pkgs/by-name/nx/nx-libs/package.nix               | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix             | 5 +++--
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 58502c3ed32f..3965aca923d7 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  pixman,
   zip,
   zlib,
   pkgsBuildBuild,
@@ -567,7 +568,7 @@ buildStdenv.mkDerivation {
       xorg.libXrender
       xorg.libXt
       xorg.libXtst
-      xorg.pixman
+      pixman
       xorg.xorgproto
       zlib
       (if (lib.versionAtLeast version "144") then nss_latest else nss_esr)
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index a0150da77155..7d4af9336084 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  pixman,
   imake,
   gccmakedep,
   libtirpc,
@@ -57,7 +58,7 @@ stdenv.mkDerivation rec {
     xorg.libXpm
     xorg.libXrandr
     xorg.libXtst
-    xorg.pixman
+    pixman
     xorg.xkbcomp
     xorg.xkeyboardconfig
     libtirpc
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index b81514ba02eb..62b3458e7963 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  pixman,
   libxshmfence,
   libxkbfile,
   libfontenc,
@@ -88,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxshmfence
     xorg.libXi
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
-    xorg.pixman # for -DTVNC_SYSTEMX11=1
+    pixman # for -DTVNC_SYSTEMX11=1
     xorg.xorgproto
     xorg.xtrans # for -DTVNC_SYSTEMX11=1
   ];
@@ -96,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "Xfont2" X11_Xfont2_LIB' 'set(X11_Xfont2_LIB ${xorg.libXfont2}/lib/libXfont2.so)  #'
     substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "fontenc" X11_Fontenc_LIB' 'set(X11_Fontenc_LIB ${libfontenc}/lib/libfontenc.so)  #'
-    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "pixman-1" X11_Pixman_LIB' 'set(X11_Pixman_LIB ${xorg.pixman}/lib/libpixman-1.so)  #'
+    substituteInPlace unix/Xvnc/CMakeLists.txt --replace 'string(REGEX REPLACE "X11" "pixman-1" X11_Pixman_LIB' 'set(X11_Pixman_LIB ${pixman}/lib/libpixman-1.so)  #'
   '';
 
   cmakeFlags = [
