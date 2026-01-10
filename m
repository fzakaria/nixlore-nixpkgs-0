From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] treewide: rename all references to xorg.xorgproto to xorgproto
Date: Sat, 10 Jan 2026 21:51:49 +0000
Message-ID: <478832.patch.3b55641805af@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/3b55641805af1b20dbbc143dfa53e331d4d13e39
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/build-support/build-mozilla-mach/default.nix     | 3 ++-
 pkgs/by-name/ac/activate-linux/package.nix            | 3 ++-
 pkgs/by-name/cl/clanlib/package.nix                   | 4 ++--
 pkgs/by-name/di/directfb/package.nix                  | 3 ++-
 pkgs/by-name/en/envision/package.nix                  | 2 +-
 pkgs/by-name/fe/fex/package.nix                       | 3 ++-
 pkgs/by-name/gp/gpac/package.nix                      | 3 ++-
 pkgs/by-name/ho/hover/package.nix                     | 3 ++-
 pkgs/by-name/li/libclxclient/package.nix              | 6 +++---
 pkgs/by-name/li/libvdpau/package.nix                  | 3 ++-
 pkgs/by-name/ma/marktext/package.nix                  | 3 ++-
 pkgs/by-name/od/odamex/package.nix                    | 3 ++-
 pkgs/by-name/sw/switchres/package.nix                 | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                  | 3 ++-
 pkgs/by-name/to/tome4/package.nix                     | 3 ++-
 pkgs/by-name/vl/vlang/package.nix                     | 3 ++-
 pkgs/by-name/x1/x11vnc/package.nix                    | 3 ++-
 pkgs/by-name/x2/x2vnc/package.nix                     | 3 ++-
 pkgs/by-name/xc/xcur2png/package.nix                  | 3 ++-
 pkgs/by-name/xp/xpra/package.nix                      | 3 ++-
 pkgs/by-name/xt/xterm/package.nix                     | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix           | 3 ++-
 pkgs/development/compilers/flutter/engine/package.nix | 3 ++-
 pkgs/development/libraries/mesa/default.nix           | 3 ++-
 pkgs/servers/mir/common.nix                           | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix                 | 3 ++-
 26 files changed, 52 insertions(+), 29 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 3965aca923d7..be6672f1d342 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  xorgproto,
   pixman,
   zip,
   zlib,
@@ -569,7 +570,7 @@ buildStdenv.mkDerivation {
       xorg.libXt
       xorg.libXtst
       pixman
-      xorg.xorgproto
+      xorgproto
       zlib
       (if (lib.versionAtLeast version "144") then nss_latest else nss_esr)
     ]
diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index 00e347c4fb30..597a514160c4 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -4,6 +4,7 @@
   lib,
   pkg-config,
   xorg,
+  xorgproto,
   cairo,
   wayland,
   wayland-protocols,
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXt
-    xorg.xorgproto
+    xorgproto
     wayland
     wayland-protocols
     libconfig
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index f97087bd9257..5ecd5b46fec5 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libpng,
   pkg-config,
-  xorg,
+  xorgproto,
   freetype,
   fontconfig,
   alsa-lib,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libGL
     libpng
-    xorg.xorgproto
+    xorgproto
     freetype
     fontconfig
     alsa-lib
diff --git a/pkgs/by-name/di/directfb/package.nix b/pkgs/by-name/di/directfb/package.nix
index 013b0f0f62c3..aeba7449a363 100644
--- a/pkgs/by-name/di/directfb/package.nix
+++ b/pkgs/by-name/di/directfb/package.nix
@@ -14,6 +14,7 @@
   giflib,
   enableX11 ? true,
   xorg,
+  xorgproto,
   enableSDL ? true,
   SDL,
 }:
@@ -87,7 +88,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional enableSDL SDL
   ++ lib.optionals enableX11 [
-    xorg.xorgproto
+    xorgproto
     xorg.libX11
     xorg.libXext
     xorg.libXrender
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 103a10604330..4ae5186e9d42 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -39,7 +39,7 @@ buildFHSEnv {
           libxcb
           xorg.libXrandr
           xorg.libXrender
-          xorg.xorgproto
+          xorgproto
           SDL2
           wayland
           mesa-gl-headers
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 79d01b4e6557..ad2afdfba88b 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -24,6 +24,7 @@
   libGL,
   wayland,
   xorg,
+  xorgproto,
   libxcb,
   withQt ? true,
   qt6,
@@ -40,7 +41,7 @@ let
     libxcb
     xorg.libXrandr
     xorg.libXrender
-    xorg.xorgproto
+    xorgproto
   ];
 
   pkgsCross32 = pkgsCross.gnu32;
diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 44901b00999f..2d57d01f7e35 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -30,6 +30,7 @@
   SDL2,
   curl,
   xorg,
+  xorgproto,
 
   withFullDeps ? false,
   withFfmpeg ? withFullDeps,
@@ -110,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcaca
     xorg.libX11
     xorg.libXv
-    xorg.xorgproto
+    xorgproto
     mesa
     mesa_glu
     xvidcore
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index 49e326d6edc4..aead9fbc1a2a 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  xorgproto,
   libglvnd,
   addDriverRunpath,
   makeWrapper,
@@ -31,7 +32,7 @@ let
     xorg.libXfixes.dev
     xorg.libXxf86vm
     libglvnd.dev
-    xorg.xorgproto
+    xorgproto
   ];
   hover = buildGoModule {
     inherit pname version;
diff --git a/pkgs/by-name/li/libclxclient/package.nix b/pkgs/by-name/li/libclxclient/package.nix
index bb15eb70e46e..6c1175caab5e 100644
--- a/pkgs/by-name/li/libclxclient/package.nix
+++ b/pkgs/by-name/li/libclxclient/package.nix
@@ -5,7 +5,7 @@
   libclthreads,
   libX11,
   libXft,
-  xorg,
+  xorgproto,
   pkg-config,
 }:
 
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
     libclthreads
     libX11
     libXft
-    xorg.xorgproto
+    xorgproto
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${xorg.xorgproto}/include -I${libXft.dev}/include";
+  env.NIX_CFLAGS_COMPILE = "-I${xorgproto}/include -I${libXft.dev}/include";
 
   patchPhase = ''
     cd source
diff --git a/pkgs/by-name/li/libvdpau/package.nix b/pkgs/by-name/li/libvdpau/package.nix
index 6a4f9e594899..2ce9f1b63924 100644
--- a/pkgs/by-name/li/libvdpau/package.nix
+++ b/pkgs/by-name/li/libvdpau/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   xorg,
+  xorgproto,
   mesa,
   meson,
   ninja,
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
-    xorg.xorgproto
+    xorgproto
     xorg.libXext
   ];
 
diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 6852863ba82a..7f89ad98fa8a 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -9,6 +9,7 @@
   electron,
   python3,
   xorg,
+  xorgproto,
   libxkbfile,
   fontconfig,
   node-gyp-build,
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libX11
     libxkbfile
     fontconfig
-    xorg.xorgproto
+    xorgproto
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 2e32151b459e..e0b0d5d74819 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -33,6 +33,7 @@
   waylandpp,
   wxGTK32,
   xorg,
+  xorgproto,
   zstd,
 
   nix-update-script,
@@ -107,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withX11 [
     xorg.libX11
-    xorg.xorgproto
+    xorgproto
   ]
   ++ lib.optionals withWayland [
     libxkbcommon
diff --git a/pkgs/by-name/sw/switchres/package.nix b/pkgs/by-name/sw/switchres/package.nix
index ae5937fb3b4d..d88d115d7d88 100644
--- a/pkgs/by-name/sw/switchres/package.nix
+++ b/pkgs/by-name/sw/switchres/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   fetchFromGitHub,
   xorg,
+  xorgproto,
   libdrm,
   SDL2,
 }:
@@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xorg.libXrandr
-    xorg.xorgproto
+    xorgproto
     libdrm
     SDL2
   ];
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 41f7c63fd113..fd05ac08a191 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  xorgproto,
   xkbcomp,
   xauth,
   libxkbfile,
@@ -139,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
       nettle
       pam
       perl
-      xorg.xorgproto
+      xorgproto
       xorg.utilmacros
       xorg.libXtst
       xorg.libXext
diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index d74852014c8e..e188414eba1c 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -15,6 +15,7 @@
   SDL2_image,
   SDL2_ttf,
   xorg,
+  xorgproto,
   nix-update-script,
 }:
 
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libvorbis
     xorg.libX11
-    xorg.xorgproto
+    xorgproto
   ]
   ++ sdlInputs;
 
diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index 58580035c7ac..3059f3f12335 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -9,6 +9,7 @@
   upx,
   boehmgc,
   xorg,
+  xorgproto,
   binaryen,
 }:
 
@@ -79,7 +80,7 @@ stdenv.mkDerivation {
     xorg.libX11
     xorg.libXau
     xorg.libXdmcp
-    xorg.xorgproto
+    xorgproto
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 5c62a2a0106c..c73c8ee87571 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  xorgproto,
   xdpyinfo,
   xauth,
   coreutils,
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xorg.libXfixes
-    xorg.xorgproto
+    xorgproto
     openssl
     xorg.libXdamage
     zlib
diff --git a/pkgs/by-name/x2/x2vnc/package.nix b/pkgs/by-name/x2/x2vnc/package.nix
index 707d4b287791..8a01e397c59a 100644
--- a/pkgs/by-name/x2/x2vnc/package.nix
+++ b/pkgs/by-name/x2/x2vnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  xorgproto,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,7 +19,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     xorg.libX11
-    xorg.xorgproto
+    xorgproto
     xorg.libXext
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/xc/xcur2png/package.nix b/pkgs/by-name/xc/xcur2png/package.nix
index be8a849c45f6..3e3589c7f6b7 100644
--- a/pkgs/by-name/xc/xcur2png/package.nix
+++ b/pkgs/by-name/xc/xcur2png/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libpng,
   xorg,
+  xorgproto,
 }:
 
 stdenv.mkDerivation rec {
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     libpng
     xorg.libX11
     xorg.libXcursor
-    xorg.xorgproto
+    xorgproto
   ];
 
   meta = {
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index ae5bf5e10521..d7d1260c6ef7 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  xorgproto,
   libxkbfile,
   xf86-video-dummy,
   xorgserver,
@@ -139,7 +140,7 @@ effectiveBuildPythonApplication rec {
     xorg.libXrender
     xorg.libXres
     xorg.libXtst
-    xorg.xorgproto
+    xorgproto
   ]
   ++ (with gst_all_1; [
     gst-libav
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 12c621db909d..1ac8c7a8218a 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  xorgproto,
   luit,
   ncurses,
   freetype,
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     xorg.libXaw
-    xorg.xorgproto
+    xorgproto
     xorg.libXt
     xorg.libXext
     xorg.libX11
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 8c9aafa58cf6..454bd204d53f 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  xorgproto,
   libxcb,
   zlib,
   directoryListingUpdater,
@@ -100,7 +101,7 @@ stdenv.mkDerivation rec {
     wayland-protocols
     xorg.libX11
     xorg.libXcursor
-    xorg.xorgproto
+    xorgproto
     zlib
     # still missing parent icon themes: RAVE-X, Faenza
   ];
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index ab65fd38332e..f3c49d9c9c43 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  xorgproto,
   libxcb,
   libglvnd,
   libepoxy,
@@ -125,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
               xorg.libXext
               xorg.libXfixes
               xorg.libXxf86vm
-              xorg.xorgproto
+              xorgproto
               zlib
             ]
             ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index ca17f925ce1f..c8fdabf44b04 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -40,6 +40,7 @@
   wayland-scanner,
   xcbutilkeysyms,
   xorg,
+  xorgproto,
   libxshmfence,
   libxcb,
   zstd,
@@ -288,7 +289,7 @@ stdenv.mkDerivation {
     wayland
     wayland-protocols
     xcbutilkeysyms
-    xorg.xorgproto
+    xorgproto
     zstd
   ]
   ++ lib.optionals withValgrind [
diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index a531d347cd3a..d0bc34577c76 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -39,6 +39,7 @@
   wayland,
   wayland-scanner,
   xorg,
+  xorgproto,
   xwayland,
   dbus,
   gobject-introspection,
@@ -143,7 +144,7 @@ stdenv.mkDerivation (
       wayland
       xorg.libX11
       xorg.libXcursor
-      xorg.xorgproto
+      xorgproto
       xwayland
     ]
     ++ lib.optionals (lib.strings.versionAtLeast version "2.18.0") [
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 4e9d5e1c915a..0be11254c5bd 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  xorgproto,
   xauth,
   pixman,
   libxshmfence,
@@ -91,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXi
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
     pixman # for -DTVNC_SYSTEMX11=1
-    xorg.xorgproto
+    xorgproto
     xorg.xtrans # for -DTVNC_SYSTEMX11=1
   ];
 
