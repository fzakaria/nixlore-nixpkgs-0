From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] treewide: rename all references to xorg.libXau to libxau
Date: Sat, 10 Jan 2026 21:52:20 +0000
Message-ID: <478832.patch.50731f9b5035@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/50731f9b5035b0f61f984c4d8cca33e83e967921
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/mmlgui/default.nix                  | 4 ++--
 pkgs/applications/display-managers/sddm/unwrapped.nix       | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/graphics/rawtherapee/default.nix          | 4 ++--
 .../applications/video/obs-studio/plugins/input-overlay.nix | 3 ++-
 .../applications/video/obs-studio/plugins/obs-vkcapture.nix | 4 ++--
 pkgs/applications/window-managers/awesome/default.nix       | 3 ++-
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/by-name/ar/arcan/package.nix                           | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                       | 4 ++--
 pkgs/by-name/ar/art/package.nix                             | 4 ++--
 pkgs/by-name/bb/bb/package.nix                              | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                     | 2 +-
 pkgs/by-name/ci/cinnamon-session/package.nix                | 3 ++-
 pkgs/by-name/co/conda/package.nix                           | 3 ++-
 pkgs/by-name/ev/everspace/package.nix                       | 3 ++-
 pkgs/by-name/fa/fastfetch/package.nix                       | 3 ++-
 pkgs/by-name/fl/flatpak/package.nix                         | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/id/ida-free/package.nix                        | 3 ++-
 pkgs/by-name/in/intel-media-sdk/package.nix                 | 4 ++--
 pkgs/by-name/le/legends-of-equestria/package.nix            | 3 ++-
 pkgs/by-name/li/libclipboard/package.nix                    | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                      | 3 ++-
 pkgs/by-name/li/libvdpau-va-gl/package.nix                  | 4 ++--
 pkgs/by-name/li/links2/package.nix                          | 4 ++--
 pkgs/by-name/li/linux-wallpaperengine/package.nix           | 4 ++--
 pkgs/by-name/lu/luastatus/package.nix                       | 4 ++--
 pkgs/by-name/mo/monado/package.nix                          | 4 ++--
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/na/nas/package.nix                             | 4 ++--
 pkgs/by-name/om/omnissa-horizon-client/package.nix          | 2 +-
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/pi/piglit/package.nix                          | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 2 +-
 pkgs/by-name/sf/sfizz-ui/package.nix                        | 3 ++-
 pkgs/by-name/sf/sfizz/package.nix                           | 3 ++-
 pkgs/by-name/sl/slstatus/package.nix                        | 4 ++--
 pkgs/by-name/te/tetraproc/package.nix                       | 3 ++-
 pkgs/by-name/vl/vlang/package.nix                           | 3 ++-
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/vu/vulkan-cts/package.nix                      | 4 ++--
 pkgs/by-name/vu/vulkan-tools/package.nix                    | 4 ++--
 pkgs/by-name/vu/vulkan-validation-layers/package.nix        | 4 ++--
 pkgs/by-name/wl/wlay/package.nix                            | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix                          | 4 ++--
 pkgs/by-name/xs/xss-lock/package.nix                        | 4 ++--
 pkgs/by-name/xv/xvfb/package.nix                            | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/data/themes/qtcurve/default.nix                        | 4 ++--
 pkgs/development/interpreters/clisp/default.nix             | 6 +++---
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 54 files changed, 105 insertions(+), 90 deletions(-)

diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
index 03d9d49d30b1..335c5eeb82a1 100644
--- a/pkgs/applications/audio/mmlgui/default.nix
+++ b/pkgs/applications/audio/mmlgui/default.nix
@@ -7,7 +7,7 @@
   glfw,
   libvgm,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   cppunit,
 }:
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXau
+    libxau
     libXdmcp
   ];
 
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index a1d059d26dae..8bfc8292145b 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -7,7 +7,7 @@
   pkg-config,
   qttools,
   libxcb,
-  libXau,
+  libxau,
   pam,
   qtbase,
   qtdeclarative,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxcb
-    libXau
+    libxau
     pam
     qtbase
     qtdeclarative
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index b2306e8966ea..6c782ae019b9 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -22,7 +22,7 @@
   libXpm,
   libXt,
   libXaw,
-  libXau,
+  libxau,
   libXmu,
   libsodium,
   libice,
@@ -184,7 +184,7 @@ stdenv.mkDerivation {
     libXpm
     libXt
     libXaw
-    libXau
+    libxau
     libXmu
   ]
   ++ lib.optional (guiSupport == "gtk2") gtk2-x11
diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 644aa457acba..25a39b95fed5 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -18,7 +18,7 @@
   pixman,
   libpthread-stubs,
   gtkmm3,
-  libXau,
+  libxau,
   libXdmcp,
   lcms2,
   libiptcdata,
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     pixman
     libpthread-stubs
     gtkmm3
-    libXau
+    libxau
     libXdmcp
     lcms2
     libiptcdata
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 4c8b607cd734..2aa52f51c24e 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -8,6 +8,7 @@
   obs-studio,
   qtbase,
   xorg,
+  libxau,
   libx11,
   libxkbcommon,
   libxkbfile,
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     sdl3
     libx11
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorg.libXtst
     xorg.libXext
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
index 94d29865da20..871e13c15b50 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
@@ -10,7 +10,7 @@
   obs-studio,
   libffi,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libxcb,
   vulkan-headers,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libffi
     libx11
-    libXau
+    libxau
     libXdmcp
     libxcb
     vulkan-headers
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index e755aba22b8f..2fc41a669408 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   gdk-pixbuf,
   xorg,
+  libxau,
   libxshmfence,
   libxcb,
   libstartup_notification,
@@ -124,7 +125,7 @@ stdenv.mkDerivation rec {
     net-tools
     pango
     xcb-util-cursor
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     libxcb
     libxshmfence
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 2b49d3a49851..7002704ee329 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -9,7 +9,7 @@
   freetype,
   gettext,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libXext,
   libXft,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     libx11
-    libXau
+    libxau
     libXdmcp
     libXext
     libXft
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 4ff4f95261c5..9db796681626 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -14,7 +14,7 @@
   leptonica,
   libGL,
   libx11,
-  libXau,
+  libxau,
   libXcomposite,
   libXdmcp,
   libXfixes,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     leptonica
     libGL
     libx11
-    libXau
+    libxau
     libXcomposite
     libXdmcp
     libXfixes
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index db57166f1356..9cb572b3190b 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -15,7 +15,7 @@
   libXScrnSaver,
   writeText,
   libXdmcp,
-  libXau,
+  libxau,
   lib,
   openssl,
   buildPackages,
@@ -144,7 +144,7 @@ stdenv.mkDerivation rec {
     libXrender
     libXScrnSaver
     libXdmcp
-    libXau
+    libxau
     openssl
   ];
 
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 085c73bbd320..25b0efa9a24d 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -17,7 +17,7 @@
   pixman,
   libpthread-stubs,
   gtkmm3,
-  libXau,
+  libxau,
   libXdmcp,
   lcms2,
   libraw,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     pixman
     libpthread-stubs
     gtkmm3
-    libXau
+    libxau
     libXdmcp
     lcms2
     libraw
diff --git a/pkgs/by-name/bb/bb/package.nix b/pkgs/by-name/bb/bb/package.nix
index 7fd1e71f3172..55777e53c5f9 100644
--- a/pkgs/by-name/bb/bb/package.nix
+++ b/pkgs/by-name/bb/bb/package.nix
@@ -6,6 +6,7 @@
   aalib,
   ncurses,
   xorg,
+  libxau,
   libx11,
   libmikmod,
 }:
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     aalib
     ncurses
     libmikmod
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     libx11
   ];
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index a4097dd259dc..38232ada3b1f 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -144,7 +144,7 @@ buildFHSEnv {
       xorg.libXrandr
       xorg.libXScrnSaver
       xorg.libXxf86vm
-      xorg.libXau
+      libxau
       xorg.libXdmcp
     ];
 
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 7b83da9ae447..f0ff48c356ce 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -18,6 +18,7 @@
   wrapGAppsHook3,
   xapp,
   xorg,
+  libxau,
   libx11,
   xtrans,
   libexecinfo,
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXext
     xapp
-    xorg.libXau
+    libxau
     xorg.libXcomposite
 
     systemd
diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 504915fa85b7..bc18b4f44f17 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libGL,
   xorg,
+  libxau,
   libx11,
   libsm,
   libice,
@@ -21,7 +22,7 @@
     libsm
     libice
     libx11
-    xorg.libXau
+    libxau
     xorg.libXi
     xorg.libXrender
     libselinux
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index 83c7b8a4bb7f..c0bbfc6423d0 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxau,
   libx11,
   libxcb,
 }:
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     # ue4
     libx11
     xorg.libXScrnSaver
-    xorg.libXau
+    libxau
     xorg.libXcursor
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 76bbbeeb9305..8c2618019815 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -36,6 +36,7 @@
   wayland,
   xfconf,
   xorg,
+  libxau,
   yyjson,
   zlib,
   zfs,
@@ -169,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
           libXrandr
           libxcb
           # Required by libxcb messages
-          xorg.libXau
+          libxau
           xorg.libXdmcp
           xorg.libXext
         ]
diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 69f71b3a40ff..e8ad5a593519 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -56,7 +56,7 @@
   wrapGAppsNoGuiHook,
   xdg-dbus-proxy,
   xmlto,
-  xorg,
+  libxau,
   zstd,
   withAutoSideloading ? false,
   withDconf ? lib.meta.availableOn stdenv.hostPlatform dconf,
@@ -219,7 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     wayland
     wayland-protocols
-    xorg.libXau
+    libxau
     zstd
   ]
   ++ lib.optional withDconf dconf
diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index eb0159ee54a6..c94191a758a4 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -8,7 +8,7 @@
   libice,
   libsm,
   libXt,
-  libXau,
+  libxau,
   libXdmcp,
 }:
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libXt
-    libXau
+    libxau
     libXdmcp
   ];
 
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index fbeac4cc084d..3f2fa83c6879 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libxau,
   libx11,
   libsm,
   libice,
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     libice
     libsm
     libx11
-    xorg.libXau
+    libxau
     libxcb
     xorg.libXext
     xorg.libXi
diff --git a/pkgs/by-name/in/intel-media-sdk/package.nix b/pkgs/by-name/in/intel-media-sdk/package.nix
index b189fe9143f0..d1e20d59cc56 100644
--- a/pkgs/by-name/in/intel-media-sdk/package.nix
+++ b/pkgs/by-name/in/intel-media-sdk/package.nix
@@ -9,7 +9,7 @@
   libpciaccess,
   libva,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libpthread-stubs,
   fetchpatch,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libva
     libpciaccess
     libx11
-    libXau
+    libxau
     libXdmcp
     libpthread-stubs
   ];
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index eb608cdd4287..80c7033c601d 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxau,
   libx11,
   libxcb,
   wayland,
@@ -70,7 +71,7 @@ let
     libasyncns
     libx11
     libxcb
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorg.libXext
     xorg.libXcursor
diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index d2cad0072f8b..3b7818d0ebc0 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -4,7 +4,7 @@
   cmake,
   pkg-config,
   libxcb,
-  libXau,
+  libxau,
   libXdmcp,
   lib,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxcb
-    libXau
+    libxau
     libXdmcp
   ];
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index c40272d02287..7f6998dfc8bc 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxau,
   libxkbfile,
 }:
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxkbcommon
     xinput
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorg.libXi
     xorg.libXinerama
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index de3f11777d26..443f6c46a877 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libpthread-stubs,
-  libXau,
+  libxau,
   libXdmcp,
   libXext,
   libvdpau,
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libpthread-stubs
-    libXau
+    libxau
     libXdmcp
     libXext
     libvdpau
diff --git a/pkgs/by-name/li/links2/package.nix b/pkgs/by-name/li/links2/package.nix
index 0012a1a60937..bbaa62fd4b79 100644
--- a/pkgs/by-name/li/links2/package.nix
+++ b/pkgs/by-name/li/links2/package.nix
@@ -20,7 +20,7 @@
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libx11,
   libXt,
-  libXau, # GUI support
+  libxau, # GUI support
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ gpm ]
   ++ lib.optionals enableX11 [
     libx11
-    libXau
+    libxau
     libXt
   ]
   ++ lib.optionals enableDirectFB [ directfb ];
diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index f68566c65e9a..6278671279c9 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -18,7 +18,7 @@
   glm,
   gmp,
   kissfftFloat,
-  libXau,
+  libxau,
   libXdmcp,
   libXpm,
   libXrandr,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     glm
     gmp
     kissfftFloat
-    libXau
+    libxau
     libXdmcp
     libXpm
     libXrandr
diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index b0d3610a3ef5..524d39ea84ce 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -13,7 +13,7 @@
   glib,
   libnl,
   udev,
-  libXau,
+  libxau,
   libXdmcp,
   pcre2,
   pcre,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     xcbutilwm
     libXdmcp
-    libXau
+    libxau
     libpulseaudio
     libnl
     libselinux
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 8aa4ad3ce5f8..3a51699e9f10 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -27,7 +27,7 @@
   libuv,
   libuvc,
   libv4l,
-  libXau,
+  libxau,
   libxcb,
   libXdmcp,
   libXext,
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuv
     libuvc
     libv4l
-    libXau
+    libxau
     libxcb
     libXdmcp
     libXext
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index e5ffb12c30fb..4680aa7199fb 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -18,7 +18,7 @@
   libiconv,
   flex,
   libXp,
-  libXau,
+  libxau,
   demoSupport ? false,
 }:
 # refer to the gentoo package
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     libXp
-    libXau
+    libxau
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index b2f001303e85..1d5438edc8ba 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -31,7 +31,7 @@
   libxcb,
   libXrandr,
   libXinerama,
-  libXau,
+  libxau,
   libinput,
   libdrm,
   libgbm,
@@ -173,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libXrandr
     libXinerama
-    libXau
+    libxau
 
     # for gdctl and gnome-service-client shebangs
     (python3.withPackages (pp: [
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 4aaceb6aa099..3db8f0623afd 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -31,7 +31,7 @@
   libxcb,
   libXrandr,
   libXinerama,
-  libXau,
+  libxau,
   libinput,
   libdrm,
   libgbm,
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libXrandr
     libXinerama
-    libXau
+    libxau
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index 779bd289595b..fff7f6b86b07 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -6,7 +6,7 @@
   flex,
   gccmakedep,
   imake,
-  libXau,
+  libxau,
   libXaw,
   libXext,
   libXpm,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXau
+    libxau
     libXaw
     libXext
     libXpm
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 23899db45e65..65ba89a86f1c 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -103,7 +103,7 @@ let
           udev
           omnissaHorizonClientFiles
           libx11
-          xorg.libXau
+          libxau
           xorg.libXcursor
           xorg.libXext
           xorg.libXi
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index baf37bdccac3..6319df4e8418 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -9,7 +9,7 @@
   libxml2,
   libXinerama,
   libXcursor,
-  libXau,
+  libxau,
   libXrandr,
   libice,
   libsm,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxml2
     libXinerama
     libXcursor
-    libXau
+    libxau
     libXrandr
     libice
     libsm
diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index 6c4261eb6998..9ed60149e094 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -19,7 +19,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  libXau,
+  libxau,
   libx11,
   libXrender,
   libxcb,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libglvnd
-    libXau
+    libxau
     libx11
     libXrender
     libxcb
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 1fc00aeb6245..2afe13a60058 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -52,7 +52,7 @@ buildFHSEnv rec {
       glib
       libice
       libsm
-      xorg.libXau
+      libxau
       xorg.libXdmcp
       xorg.libXScrnSaver
       libudev0-shim
diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
index 588faa44045e..a007401f3b05 100644
--- a/pkgs/by-name/sf/sfizz-ui/package.nix
+++ b/pkgs/by-name/sf/sfizz-ui/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxau,
   libx11,
   libxcb,
   freetype,
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     pango
     libx11
-    xorg.libXau
+    libxau
     libxcb
     xorg.libXdmcp
     xorg.xcbutil
diff --git a/pkgs/by-name/sf/sfizz/package.nix b/pkgs/by-name/sf/sfizz/package.nix
index 143542a106e3..e09be6d73bd7 100644
--- a/pkgs/by-name/sf/sfizz/package.nix
+++ b/pkgs/by-name/sf/sfizz/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxau,
   libx11,
   libxcb,
   freetype,
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     libx11
     libxcb
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorg.xcbutil
     xorg.xcbutilcursor
diff --git a/pkgs/by-name/sl/slstatus/package.nix b/pkgs/by-name/sl/slstatus/package.nix
index 7ca2cf104a94..cc2a2faf72e5 100644
--- a/pkgs/by-name/sl/slstatus/package.nix
+++ b/pkgs/by-name/sl/slstatus/package.nix
@@ -6,7 +6,7 @@
   writeText,
   libx11,
   libxcb,
-  libXau,
+  libxau,
   libXdmcp,
   config,
   conf ? config.slstatus.conf or null,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcb
-    libXau
+    libxau
     libXdmcp
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/te/tetraproc/package.nix b/pkgs/by-name/te/tetraproc/package.nix
index 56efc8a31f10..e2188d828d3f 100644
--- a/pkgs/by-name/te/tetraproc/package.nix
+++ b/pkgs/by-name/te/tetraproc/package.nix
@@ -14,6 +14,7 @@
   libsndfile,
   libxcb,
   xorg,
+  libxau,
   libx11,
 }:
 
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
     freetype
     libxcb
     libx11
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorg.libXft
     xorg.libXrender
diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index 4c26ecb96396..54bdc4b978de 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -9,6 +9,7 @@
   upx,
   boehmgc,
   xorg,
+  libxau,
   libx11,
   xorgproto,
   binaryen,
@@ -79,7 +80,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    xorg.libXau
+    libxau
     xorg.libXdmcp
     xorgproto
   ];
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index fdd5af0dfa0c..1bc9bc9e5432 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxau,
   libx11,
   kmod,
   python3,
@@ -108,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     numactl
     libx11
-    xorg.libXau
+    libxau
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index 3456f0e8dc42..ba53fb8ddd14 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -12,7 +12,7 @@
   libffi,
   libpng,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libxcb,
   makeWrapper,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglvnd
     libpng
     libx11
-    libXau
+    libxau
     libXdmcp
     libxcb
     vulkan-headers
diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index d604caece680..841e6a093f3e 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -9,7 +9,7 @@
   glslang,
   libffi,
   libx11,
-  libXau,
+  libxau,
   libxcb,
   libXdmcp,
   libXrandr,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libffi
     libx11
-    libXau
+    libxau
     libxcb
     libXdmcp
     libXrandr
diff --git a/pkgs/by-name/vu/vulkan-validation-layers/package.nix b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
index 7eecbe513bb9..370281833b4c 100644
--- a/pkgs/by-name/vu/vulkan-validation-layers/package.nix
+++ b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
@@ -10,7 +10,7 @@
   glslang,
   libffi,
   libx11,
-  libXau,
+  libxau,
   libxcb,
   libXdmcp,
   libXrandr,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXau
+    libxau
     libXdmcp
     libXrandr
     libffi
diff --git a/pkgs/by-name/wl/wlay/package.nix b/pkgs/by-name/wl/wlay/package.nix
index 3eadc883f15f..e4bf50cc8194 100644
--- a/pkgs/by-name/wl/wlay/package.nix
+++ b/pkgs/by-name/wl/wlay/package.nix
@@ -6,7 +6,7 @@
   extra-cmake-modules,
   glfw3,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libepoxy,
   libffi,
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
   buildInputs = [
     glfw3
     libx11
-    libXau
+    libxau
     libXdmcp
     libepoxy
     libffi
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index 962f0f068b63..cb556064e3be 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -10,7 +10,7 @@
   font-util,
   libGL,
   libx11,
-  libXau,
+  libxau,
   libXdmcp,
   libXfont2,
   libdrm,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalPackages: rec {
     font-util
     libGL
     libx11
-    libXau
+    libxau
     libXdmcp
     libXfont2
     libdrm
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 202840862d1e..7274a84980f0 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   glib,
   libpthread-stubs,
-  libXau,
+  libxau,
   libXdmcp,
   xcbutil,
   nixosTests,
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
   buildInputs = [
     glib
     libpthread-stubs
-    libXau
+    libxau
     libXdmcp
     xcbutil
   ];
diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index 8410cfa3a56a..ba50899f62c9 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -9,7 +9,7 @@
   libdrm,
   libGL,
   libx11,
-  libXau,
+  libxau,
   libxcb,
   libxcvt,
   libxdmcp,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     libGL
     libx11
-    libXau
+    libxau
     libxcb
     libxcvt
     libxdmcp
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index d530b9563786..29c6a6e373ae 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libGLU,
   libx11,
-  libXau,
+  libxau,
   libXaw,
   libXdmcp,
   libXext,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     libGL
     libGLU
     libx11
-    libXau
+    libxau
     libXaw
     libXdmcp
     libXext
diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index 74aeeae6921f..df15b5379b9a 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -24,7 +24,7 @@
   pcre,
   libXdmcp,
   libx11,
-  libXau, # X11 dependencies
+  libxau, # X11 dependencies
   fetchpatch,
 }:
 
@@ -80,7 +80,7 @@ mkDerivation rec {
     pcre
     libXdmcp
     libx11
-    libXau
+    libxau
   ]
   ++ lib.optional gtk2Support gtk2;
 
diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index f04e5c8134ec..7cb9b7c992bf 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -20,7 +20,7 @@
   libffi,
   libffcall,
   libx11,
-  libXau,
+  libxau,
   libXt,
   libXpm,
   libXext,
@@ -46,7 +46,7 @@ assert
   x11Support
   -> (
     libx11 != null
-    && libXau != null
+    && libxau != null
     && libXt != null
     && libXpm != null
     && xorgproto != null
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
   ++ lib.optional ffcallAvailable libffcall
   ++ lib.optionals x11Support [
     libx11
-    libXau
+    libxau
     libXt
     libXpm
     xorgproto
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 4b592fabe3e7..502afd9b8821 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -14,7 +14,7 @@
       libsm
       libice
       libx11
-      xorg.libXau
+      libxau
       xorg.libXdamage
       xorg.libXi
       xorg.libXrender
