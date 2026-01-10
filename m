From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] xorg.libpciaccess: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:28 +0000
Message-ID: <478700.patch.6a1820c4d6b2@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/6a1820c4d6b21fa131d89b8d74ba8441b77a3f9f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix                   | 3 ++-
 pkgs/by-name/ra/radeontools/package.nix                   | 4 ++--
 pkgs/by-name/ti/tigervnc/package.nix                      | 8 ++++----
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix   | 3 ++-
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 3 ++-
 pkgs/servers/x11/xorg/default.nix                         | 2 --
 pkgs/servers/x11/xorg/overrides.nix                       | 1 +
 7 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 11de395dc1a0..f501991bf710 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -9,6 +9,7 @@
   squashfsTools,
   buildFHSEnv,
   pkgs,
+  libpciaccess,
 }:
 
 rec {
@@ -152,7 +153,7 @@ rec {
         gst_all_1.gst-plugins-base
         libdrm
         xorg.xkeyboardconfig
-        xorg.libpciaccess
+        libpciaccess
 
         glib
         bzip2
diff --git a/pkgs/by-name/ra/radeontools/package.nix b/pkgs/by-name/ra/radeontools/package.nix
index 4fa12b3ceb61..a7f4ebccbe1e 100644
--- a/pkgs/by-name/ra/radeontools/package.nix
+++ b/pkgs/by-name/ra/radeontools/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pciutils,
   pkg-config,
-  xorg,
+  libpciaccess,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
   ];
-  buildInputs = [ xorg.libpciaccess ];
+  buildInputs = [ libpciaccess ];
 
   meta = {
     description = "Lowlevel tools to tweak register and dump state on radeon GPUs";
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index f6e62e79d4f0..ac20aa0c38fe 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libpciaccess,
   xkeyboard_config,
   zlib,
   libjpeg_turbo,
@@ -134,8 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
-    with xorg;
-    [
+    [ libpciaccess ]
+    ++ (with xorg; [
       nettle
       pam
       perl
@@ -151,11 +152,10 @@ stdenv.mkDerivation (finalAttrs: {
       libXft
       libxkbfile
       libXfont2
-      libpciaccess
       libGLU
       libXrandr
       libXdamage
-    ]
+    ])
     ++ xorg.xorgserver.buildInputs
   );
 
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 37252077c6df..a8cdfd285ad2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -21,6 +21,7 @@
   pkgsBuildBuild,
 
   xorg,
+  libpciaccess,
   libXcursor,
   libXScrnSaver,
   libXrandr,
@@ -381,7 +382,7 @@ qtModule (
       libXScrnSaver
       libXcursor
       libXrandr
-      xorg.libpciaccess
+      libpciaccess
       libXtst
       xorg.libXcomposite
       xorg.libXdamage
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 9f2271ceace4..8f5c470a1dbf 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  libpciaccess,
   libXcursor,
   libXScrnSaver,
   libXrandr,
@@ -258,7 +259,7 @@ qtModule {
     libXScrnSaver
     libXcursor
     libXrandr
-    xorg.libpciaccess
+    libpciaccess
     libXtst
     xorg.libXcomposite
     xorg.libXdamage
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 2a7ccf6f5bab..a1da01bcc2af 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -41,7 +41,6 @@
   libapplewm,
   libfs,
   libice,
-  libpciaccess,
   libpthread-stubs,
   libsm,
   libwindowswm,
@@ -202,7 +201,6 @@
 self: with self; {
 
   inherit
-    libpciaccess
     libxcb
     libxcvt
     libxkbfile
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 62f754fd97be..8778b47193fb 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -116,6 +116,7 @@ self: super:
   imake = lib.warnOnInstantiate "imake has been removed from xorg namespace, use pkgs.imake instead" pkgs.imake; # added 2026-01-10
   libdmx = lib.warnOnInstantiate "libdmx has been removed from xorg namespace, use pkgs.libdmx instead" pkgs.libdmx; # added 2026-01-10
   libfontenc = lib.warnOnInstantiate "libfontenc has been removed from xorg namespace, use pkgs.libfontenc instead" pkgs.libfontenc; # added 2026-01-10
+  libpciaccess = lib.warnOnInstantiate "libpciaccess has been removed from xorg namespace, use pkgs.libpciaccess instead" pkgs.libpciaccess; # added 2026-01-10
   luit = lib.warnOnInstantiate "luit has been removed from xorg namespace, use pkgs.luit instead" pkgs.luit; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
