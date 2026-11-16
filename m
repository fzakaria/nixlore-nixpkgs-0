From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] treewide: manually remove almost all remaining references to gst_all_1
Date: Mon, 16 Nov 2026 03:03:04 +0000
Message-ID: <588864.patch.6135a72f63a3@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/6135a72f63a3d05a806af582b66be870b0c2b005
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is probably a rebuild in the docs, but otherwise there should be none
---
 doc/languages-frameworks/gnome.section.md     |  2 +-
 pkgs/applications/emulators/wine/base.nix     | 19 ++++++++-----------
 pkgs/applications/emulators/wine/packages.nix |  2 +-
 pkgs/build-support/appimage/default.nix       |  6 +++---
 pkgs/by-name/ar/aravis/package.nix            |  2 --
 pkgs/by-name/bo/bottles/package.nix           |  2 +-
 pkgs/by-name/di/dino/package.nix              |  9 ++-------
 .../gn/gnome-network-displays/package.nix     |  3 +--
 pkgs/by-name/li/libextractor/package.nix      | 17 +++++++----------
 pkgs/by-name/lu/lutris/package.nix            |  2 +-
 .../om/omnissa-horizon-client/package.nix     |  4 ++--
 pkgs/by-name/vi/virt-manager/package.nix      |  7 ++++---
 .../ocaml-modules/gstreamer/default.nix       | 11 ++++++-----
 pkgs/top-level/release-cuda.nix               |  2 +-
 14 files changed, 38 insertions(+), 50 deletions(-)

diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 7e9130218ca6..f0f237c0d37d 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -127,7 +127,7 @@ The hooks do the following:
 
 - []{#ssec-gnome-hooks-gobject-introspection} `gobject-introspection` setup hook populates `GI_TYPELIB_PATH` variable with `lib/girepository-1.0` directories of dependencies, which is then added to wrapper by `wrapGApps*` hook. It also adds `share` directories of dependencies to `XDG_DATA_DIRS`, which is intended to promote GIR files but it also [pollutes the closures](https://github.com/NixOS/nixpkgs/issues/32790) of packages using `wrapGApps*` hook.
 
-- []{#ssec-gnome-hooks-gst-grl-plugins} Setup hooks of `gst_all_1.gstreamer` and `grilo` will populate the `GST_PLUGIN_SYSTEM_PATH_1_0` and `GRL_PLUGIN_PATH` variables, respectively, which will then be added to the wrapper by `wrapGApps*` hook.
+- []{#ssec-gnome-hooks-gst-grl-plugins} Setup hooks of `gstreamer` and `grilo` will populate the `GST_PLUGIN_SYSTEM_PATH_1_0` and `GRL_PLUGIN_PATH` variables, respectively, which will then be added to the wrapper by `wrapGApps*` hook.
 
 - []{#ssec-gnome-hooks-libglycin} `libglycin`'s [setup hook](#libglycin-setup-hook) will populate `XDG_DATA_DIRS` with the path to the loaders.
 
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 2e22b5077888..cc450558dd55 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -195,17 +195,14 @@ stdenv.mkDerivation (
         )
         ++ lib.optional sdlSupport pkgs.SDL2
         ++ lib.optional usbSupport pkgs.libusb1
-        ++ lib.optionals gstreamerSupport (
-          with pkgs.gst_all_1;
-          [
-            gstreamer
-            gst-plugins-base
-            gst-plugins-good
-            gst-plugins-ugly
-            gst-libav
-            gst-plugins-bad
-          ]
-        )
+        ++ lib.optionals gstreamerSupport [
+          pkgs.gstreamer
+          pkgs.gst-plugins-base
+          pkgs.gst-plugins-good
+          pkgs.gst-plugins-ugly
+          pkgs.gst-libav
+          pkgs.gst-plugins-bad
+        ]
         ++ lib.optionals gtkSupport [
           pkgs.gtk3
           pkgs.glib
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 160bf7e8536e..e09497f83485 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -112,7 +112,7 @@ in
         # pkgconfig has trouble picking the right architecture
         pkgconfig64remove = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
           pkgs.glib
-          pkgs.gst_all_1.gstreamer
+          pkgs.gstreamer
         ];
       };
       platforms = [ "x86_64-linux" ];
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2b6f06349414..3cb52ef0d9ac 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -144,9 +144,9 @@ rec {
         libxfixes
         libGL
 
-        gst_all_1.gstreamer
-        gst_all_1.gst-plugins-ugly
-        gst_all_1.gst-plugins-base
+        gstreamer
+        gst-plugins-ugly
+        gst-plugins-base
         libdrm
         xkeyboard-config
         libpciaccess
diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 0b33293bcc6b..7a671a244d4f 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -12,7 +12,6 @@
 
   enableGstPlugin ? true,
   enableViewer ? true,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -29,7 +28,6 @@
   nix-update-script,
 }:
 
-assert enableGstPlugin -> gst_all_1 != null;
 assert enableViewer -> enableGstPlugin;
 assert enableViewer -> gtk3 != null;
 assert enableViewer -> wrapGAppsHook3 != null;
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 83cd9cd0cab6..520eafce7d84 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -50,7 +50,7 @@ let
             libxxf86vm
           ];
         gstreamerDeps =
-          pkgs: with pkgs.gst_all_1; [
+          pkgs: with pkgs; [
             gstreamer
             gst-plugins-base
             gst-plugins-good
diff --git a/pkgs/by-name/di/dino/package.nix b/pkgs/by-name/di/dino/package.nix
index 1069d9357b9a..31090debf2be 100644
--- a/pkgs/by-name/di/dino/package.nix
+++ b/pkgs/by-name/di/dino/package.nix
@@ -27,7 +27,6 @@
   srtp,
   libnice,
   gnutls,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -38,11 +37,7 @@
 # Everything that is disabled per default has to been seen experimental and should not be enabled without strong reasoning.
 # see https://github.com/NixOS/nixpkgs/issues/469614#issuecomment-3649662176
 let
-  inherit
-    gstreamer
-    gst-plugins-base
-    ;
-  gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
+  gst-plugins-good' = gst-plugins-good.override { gtkSupport = true; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dino";
@@ -90,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     gstreamer
     gst-plugins-base
-    gst-plugins-good # contains rtpbin, required for VP9
+    gst-plugins-good' # contains rtpbin, required for VP9
     webrtc-audio-processing
   ];
 
diff --git a/pkgs/by-name/gn/gnome-network-displays/package.nix b/pkgs/by-name/gn/gnome-network-displays/package.nix
index e5499222cd7b..0323401e675c 100644
--- a/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ b/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -12,7 +12,6 @@
   wrapGAppsHook4,
   python3,
   # Not native
-  gst_all_1,
   gstreamer,
   gst-rtsp-server,
   gst-plugins-ugly,
@@ -86,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     21 | #include <gst/rtsp/gstrtspurl.h>
 
     Hence, this is not necessarily an upstream issue, but could be something
-    wrong with how our gst_all_1 depend on each other.
+    wrong with how our gstreamer suff depends on each other.
   */
   env.CFLAGS = "-I${gst-plugins-base.dev}/include/gstreamer-1.0";
 
diff --git a/pkgs/by-name/li/libextractor/package.nix b/pkgs/by-name/li/libextractor/package.nix
index 365ddcb7e723..27e0435cb371 100644
--- a/pkgs/by-name/li/libextractor/package.nix
+++ b/pkgs/by-name/li/libextractor/package.nix
@@ -16,18 +16,15 @@
   rpmSupport ? stdenv.hostPlatform.isLinux,
   rpm,
   gstreamerSupport ? true,
-  gst_all_1,
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
   # ^ Needed e.g. for proper id3 and FLAC support.
-  #   Set to `false` to decrease package closure size by about 87 MB (53%).
-  gstPlugins ? (
-    gst: [
-      gst.gst-plugins-base
-      gst.gst-plugins-good
-    ]
-  ),
+  #   Set to `[]` to decrease package closure size by about 87 MB (53%).
+  gstPlugins ? [
+    gst-plugins-base
+    gst-plugins-good
+  ],
   # If an application needs additional gstreamer plugins it can also make them
   # available by adding them to the environment variable
   # GST_PLUGIN_SYSTEM_PATH_1_0, e.g. like this:
@@ -65,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./gst-hardcode-plugins.patch {
       load_gst_plugins = lib.concatMapStrings (
         plugin: ''gst_registry_scan_path(gst_registry_get(), "${lib.getLib plugin}/lib/gstreamer-1.0");''
-      ) (gstPlugins gst_all_1);
+      ) gstPlugins;
     })
   ];
 
@@ -88,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgsf
   ]
   ++ lib.optionals rpmSupport [ rpm ]
-  ++ lib.optionals gstreamerSupport ([ gstreamer ] ++ gstPlugins gst_all_1)
+  ++ lib.optionals gstreamerSupport ([ gstreamer ] ++ gstPlugins)
   ++ lib.optionals gtkSupport [
     glib
     gtk3
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 282caea55be0..81b7eab2fd10 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -49,7 +49,7 @@ let
       libxt
     ];
   gstreamerDeps =
-    pkgs: with pkgs.gst_all_1; [
+    pkgs: with pkgs; [
       gstreamer
       gst-plugins-base
       gst-plugins-good
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 5e1e4ebc0fba..e00141adcb11 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -119,8 +119,8 @@ let
           freetype
           gdk-pixbuf
           glib
-          gst_all_1.gst-plugins-base
-          gst_all_1.gstreamer
+          gst-plugins-base
+          gstreamer
           gtk3-x11
           harfbuzz
           liberation_ttf
diff --git a/pkgs/by-name/vi/virt-manager/package.nix b/pkgs/by-name/vi/virt-manager/package.nix
index dfceeb89e769..1ba4b5982d8a 100644
--- a/pkgs/by-name/vi/virt-manager/package.nix
+++ b/pkgs/by-name/vi/virt-manager/package.nix
@@ -22,7 +22,8 @@
   xorriso,
   spiceSupport ? true,
   spice-gtk ? null,
-  gst_all_1 ? null,
+  gst-plugins-base,
+  gst-plugins-good,
 }:
 
 let
@@ -75,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     libayatana-appindicator
   ]
   ++ lib.optionals spiceSupport [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
     spice-gtk
   ];
 
diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
index f95b4829367d..10d0dcec9713 100644
--- a/pkgs/development/ocaml-modules/gstreamer/default.nix
+++ b/pkgs/development/ocaml-modules/gstreamer/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
+  pkgs,
   buildDunePackage,
   fetchFromGitHub,
   dune-configurator,
   pkg-config,
   glib,
-  gst_all_1,
+  gst-plugins-base,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -23,15 +24,15 @@ buildDunePackage (finalAttrs: {
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     glib.dev
-    gst_all_1.gstreamer.dev
-    gst_all_1.gst-plugins-base
+    pkgs.gstreamer.dev
+    gst-plugins-base
   ];
 
   env.CFLAGS_COMPILE = toString [
     "-I${glib.dev}/include/glib-2.0"
     "-I${glib.out}/lib/glib-2.0/include"
-    "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
-    "-I${gst_all_1.gstreamer.dev}/include/gstreamer-1.0"
+    "-I${gst-plugins-base.dev}/include/gstreamer-1.0"
+    "-I${pkgs.gstreamer.dev}/include/gstreamer-1.0"
   ];
 
   meta = {
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 6dfa476ee986..f54ddda77cd7 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -98,7 +98,7 @@ let
       freecad = linux;
       gimp = linux;
       gpu-screen-recorder = linux;
-      gst_all_1.gst-plugins-bad = linux;
+      gst-plugins-bad = linux;
       jellyfin-ffmpeg = linux;
       kdePackages.kdenlive = linux;
       krita = linux;
