From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] treewide: remove most occurences of `with gst_all_1;`
Date: Mon, 16 Nov 2026 03:03:01 +0000
Message-ID: <588864.patch.d8876b11c2a3@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/d8876b11c2a3cabea8e3097176b77bd07612364a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done with the following hand written fish script:
```fish
#!/usr/bin/env fish

set gstpackages apple-sdk_gstreamer gst-devtools gst-editing-services gst-libav \
    gst-plugins-bad gst-plugins-base gst-plugins-good gst-plugins-rs gst-plugins-ugly \
    gst-rtsp-server gstreamer gstreamermm icamerasrc-ipu6 icamerasrc-ipu6ep \
    icamerasrc-ipu6epmtl icamerasrc-ipu75xa icamerasrc-ipu7x

for file in (rg -U 'with gst_all_1;\s*(lib\.makeLibraryPath|map gstreamerHook|)\s*\[[^\]]*\]' --files-with-matches)
    set pkgs (rg -U 'with gst_all_1;\s*(lib\.makeLibraryPath|map gstreamerHook|)\s*\[[^\]]*\]' --only-matching  $file | string trim | rg "^($(string join "|" $gstpackages))( #[^\n]*)?\$"),
    sd -A 'with gst_all_1;\s*' '' $file
    for pkg in $gstpackages
        if rg -q $pkg $file && ! rg -q $pkg, $file
            sd gst_all_1, "gst_all_1, $pkg," $file
        end
    end
    if ! rg -q 'gst_all_1[^,]' $file
        sd gst_all_1, '' $file
    end
    nixfmt $file
end

nix fmt
nix fmt
```

this shouldn't create any rebuilds
---
 pkgs/applications/audio/mopidy/mopidy.nix     | 29 ++++----
 pkgs/applications/audio/quodlibet/default.nix |  8 ++-
 .../office/libreoffice/default.nix            |  9 ++-
 .../obs-studio/plugins/obs-gstreamer.nix      |  8 ++-
 .../obs-studio/plugins/obs-vaapi/package.nix  |  7 +-
 pkgs/by-name/am/amarok/package.nix            |  8 ++-
 pkgs/by-name/am/amberol/package.nix           | 11 ++-
 .../an/anilibria-winmaclinux/package.nix      | 27 ++++----
 pkgs/by-name/ar/aravis/package.nix            | 19 +++---
 .../ay/ayatana-indicator-datetime/package.nix |  8 ++-
 pkgs/by-name/ba/baresip/package.nix           |  9 ++-
 pkgs/by-name/by/byzanz/package.nix            | 11 ++-
 pkgs/by-name/ca/cantata/package.nix           |  8 ++-
 pkgs/by-name/cl/clementine/package.nix        |  8 ++-
 pkgs/by-name/co/cozy/package.nix              | 10 ++-
 pkgs/by-name/ev/evince/package.nix            | 26 +++----
 pkgs/by-name/ex/exaile/package.nix            | 11 ++-
 pkgs/by-name/fa/farstream/package.nix         |  8 ++-
 pkgs/by-name/fa/faugus-launcher/package.nix   |  8 ++-
 pkgs/by-name/fi/field-monitor/package.nix     |  8 ++-
 pkgs/by-name/fl/flowtime/package.nix          |  7 +-
 pkgs/by-name/fo/footage/package.nix           | 11 ++-
 pkgs/by-name/fr/fractal/package.nix           | 10 ++-
 pkgs/by-name/ga/galene-stream/package.nix     |  9 ++-
 pkgs/by-name/ga/gapless/package.nix           |  9 ++-
 pkgs/by-name/gc/gcompris/package.nix          |  9 ++-
 pkgs/by-name/gn/gnome-clocks/package.nix      |  8 ++-
 pkgs/by-name/gn/gnome-music/package.nix       | 11 ++-
 .../gn/gnome-sound-recorder/package.nix       |  9 ++-
 pkgs/by-name/go/goodvibes/package.nix         | 10 ++-
 pkgs/by-name/gr/grilo-plugins/package.nix     | 16 ++---
 pkgs/by-name/gs/gst123/package.nix            | 11 ++-
 pkgs/by-name/ha/handy/package.nix             | 23 ++++---
 pkgs/by-name/he/headlines/package.nix         | 10 ++-
 pkgs/by-name/hi/high-tide/package.nix         |  9 ++-
 pkgs/by-name/hq/hqplayerd/rygel.nix           | 11 ++-
 pkgs/by-name/id/idescriptor/package.nix       |  8 ++-
 pkgs/by-name/ka/kana/package.nix              |  9 ++-
 pkgs/by-name/ka/karere/package.nix            | 10 ++-
 pkgs/by-name/km/kmscube/package.nix           |  7 +-
 pkgs/by-name/li/libcanberra/package.nix       |  7 +-
 pkgs/by-name/li/liferea/package.nix           |  9 ++-
 pkgs/by-name/li/livekit-ingress/package.nix   |  9 ++-
 pkgs/by-name/lo/lollypop/package.nix          | 46 +++++++------
 pkgs/by-name/lu/luakit/package.nix            | 11 ++-
 pkgs/by-name/lu/lutris-unwrapped/package.nix  | 11 ++-
 pkgs/by-name/me/mediagoblin/package.nix       |  9 ++-
 pkgs/by-name/mo/monophony/package.nix         |  8 ++-
 .../ne/netease-cloud-music-gtk/package.nix    | 10 ++-
 pkgs/by-name/ne/newsflash/package.nix         |  9 ++-
 pkgs/by-name/ni/nice-dcv-client/package.nix   | 16 ++---
 pkgs/by-name/nu/nulloy/package.nix            | 10 ++-
 pkgs/by-name/pa/parla/package.nix             |  9 ++-
 pkgs/by-name/pi/pithos/package.nix            | 10 ++-
 pkgs/by-name/pi/pitivi/package.nix            | 13 +++-
 pkgs/by-name/pr/pragha/package.nix            | 67 ++++++++++---------
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  8 ++-
 pkgs/by-name/qx/qxmpp/package.nix             | 20 +++---
 pkgs/by-name/ra/radiotray-ng/package.nix      |  9 ++-
 pkgs/by-name/re/recordbox/package.nix         | 12 +++-
 pkgs/by-name/re/resonance/package.nix         | 11 ++-
 pkgs/by-name/re/retrofe/package.nix           |  8 ++-
 pkgs/by-name/rh/rhythmbox/package.nix         |  8 ++-
 pkgs/by-name/ru/rufin/package.nix             | 11 ++-
 pkgs/by-name/ry/rygel/package.nix             | 11 ++-
 pkgs/by-name/sa/sayonara/package.nix          |  9 ++-
 pkgs/by-name/sh/shortwave/package.nix         |  9 ++-
 pkgs/by-name/st/strawberry/package.nix        | 12 +++-
 pkgs/by-name/su/surf/package.nix              |  9 ++-
 pkgs/by-name/ta/tangram/package.nix           | 10 ++-
 pkgs/by-name/tr/transcribe/package.nix        | 46 +++++++------
 pkgs/by-name/ts/tsukimi/package.nix           | 11 ++-
 pkgs/by-name/tu/tuba/package.nix              | 10 ++-
 pkgs/by-name/ug/uget/package.nix              |  8 ++-
 pkgs/by-name/wa/walker/package.nix            |  9 ++-
 pkgs/by-name/wa/warp/package.nix              |  9 ++-
 pkgs/by-name/xi/xivlauncher/package.nix       |  9 ++-
 pkgs/by-name/xp/xpra/package.nix              | 11 ++-
 .../lomiri-camera-app/default.nix             | 10 ++-
 .../lomiri-mediaplayer-app/default.nix        |  9 ++-
 .../applications/lomiri-music-app/default.nix |  9 ++-
 .../services/lomiri-thumbnailer/default.nix   |  9 ++-
 .../lomiri/services/mediascanner2/default.nix |  7 +-
 .../apps/elementary-music/default.nix         | 10 ++-
 .../apps/elementary-photos/default.nix        | 10 ++-
 pkgs/development/libraries/opencv/tests.nix   | 17 +++--
 .../libraries/qt-5/modules/qtmultimedia.nix   | 25 ++++---
 .../python-modules/beets/default.nix          |  7 +-
 .../python-modules/kivy/default.nix           | 22 +++---
 89 files changed, 702 insertions(+), 395 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/mopidy.nix b/pkgs/applications/audio/mopidy/mopidy.nix
index 07c89dad0fce..a98df71b184e 100644
--- a/pkgs/applications/audio/mopidy/mopidy.nix
+++ b/pkgs/applications/audio/mopidy/mopidy.nix
@@ -4,7 +4,12 @@
   fetchFromGitHub,
   pythonPackages,
   wrapGAppsNoGuiHook,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   glib-networking,
   gobject-introspection,
   pipewire,
@@ -25,18 +30,16 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ wrapGAppsNoGuiHook ];
 
-  buildInputs =
-    with gst_all_1;
-    [
-      glib-networking
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gst-plugins-rs
-      gst-libav
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pipewire ];
+  buildInputs = [
+    glib-networking
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-rs
+    gst-libav
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pipewire ];
 
   propagatedNativeBuildInputs = [ gobject-introspection ];
 
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 6169917a7d09..2eb9531367d7 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -34,7 +34,12 @@
   # backends
   withGstPlugins ? withGstreamerBackend,
   withGstreamerBackend ? true,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   withXineBackend ? !withGstreamerBackend,
   xine-lib,
 
@@ -98,7 +103,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals withXineBackend [ xine-lib ]
   ++ lib.optionals withGstreamerBackend (
-    with gst_all_1;
     [
       gst-plugins-base
       gstreamer
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 3ec3fd3ee658..afa550cfea16 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -101,7 +101,12 @@
   libe-book,
   libmwaw,
   glm,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gdb,
   adwaita-icon-theme,
   glib,
@@ -851,7 +856,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Although present in qtPackages, we need qtbase.qtPluginPrefix and
     # qtbase.qtQmlPrefix
     inherit (qt6) qtbase;
-    gst_packages = with gst_all_1; [
+    gst_packages = [
       gst-libav
       gst-plugins-bad
       gst-plugins-base
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
index a5e292b68691..5ef72dde0815 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
@@ -2,7 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-base,
+  gst-plugins-bad,
   pkg-config,
   meson,
   ninja,
@@ -30,7 +33,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
   ];
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     gstreamer
     gst-plugins-base
     obs-studio
@@ -46,7 +49,6 @@ stdenv.mkDerivation rec {
       gstreamerHook =
         package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
     in
-    with gst_all_1;
     map gstreamerHook [
       gstreamer
       gst-plugins-base
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
index 840c5a50ac76..f32562c8b6d4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   pciutils,
   pkg-config,
   meson,
@@ -26,7 +28,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
   ];
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     gstreamer
     gst-plugins-base
     obs-studio
@@ -42,7 +44,6 @@ stdenv.mkDerivation rec {
       gstreamerHook =
         package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
     in
-    with gst_all_1;
     map gstreamerHook [
       gstreamer
       gst-plugins-base
diff --git a/pkgs/by-name/am/amarok/package.nix b/pkgs/by-name/am/amarok/package.nix
index 3a912fb74fda..36e96aa6a980 100644
--- a/pkgs/by-name/am/amarok/package.nix
+++ b/pkgs/by-name/am/amarok/package.nix
@@ -9,7 +9,9 @@
   curl,
   ffmpeg,
   gdk-pixbuf,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libaio,
   libmtp,
   libsysprof-capture,
@@ -69,11 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
     ktexteditor
     threadweaver
   ])
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ]);
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/am/amberol/package.nix b/pkgs/by-name/am/amberol/package.nix
index 490b191a0fc6..71562147058a 100644
--- a/pkgs/by-name/am/amberol/package.nix
+++ b/pkgs/by-name/am/amberol/package.nix
@@ -16,7 +16,12 @@
   wrapGAppsHook4,
   glib,
   gtk4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libadwaita,
   dbus,
   nix-update-script,
@@ -64,14 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/an/anilibria-winmaclinux/package.nix b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
index 59a61f2d4545..990cbf6755eb 100644
--- a/pkgs/by-name/an/anilibria-winmaclinux/package.nix
+++ b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
@@ -7,7 +7,11 @@
   qt6Packages,
   ninja,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   makeDesktopItem,
   copyDesktopItems,
   mpv-unwrapped,
@@ -48,16 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     "--prefix"
     "GST_PLUGIN_PATH"
     ":"
-    (lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" (
-      with gst_all_1;
-      [
-        gst-plugins-bad
-        gst-plugins-good
-        gst-plugins-base
-        gst-libav
-        gstreamer
-      ]
-    ))
+    (lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
+      gst-plugins-bad
+      gst-plugins-good
+      gst-plugins-base
+      gst-libav
+      gstreamer
+    ])
   ];
 
   nativeBuildInputs = [
@@ -75,13 +76,13 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtmultimedia
     mpv-unwrapped.dev
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-bad
     gst-plugins-good
     gst-plugins-base
     gst-libav
     gstreamer
-  ]);
+  ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
diff --git a/pkgs/by-name/ar/aravis/package.nix b/pkgs/by-name/ar/aravis/package.nix
index 189246502cf2..0b33293bcc6b 100644
--- a/pkgs/by-name/ar/aravis/package.nix
+++ b/pkgs/by-name/ar/aravis/package.nix
@@ -13,6 +13,10 @@
   enableGstPlugin ? true,
   enableViewer ? true,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk3,
   wrapGAppsHook3,
 
@@ -62,15 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ]
   ++ lib.optional enableUsb libusb1
-  ++ lib.optionals (enableViewer || enableGstPlugin) (
-    with gst_all_1;
-    [
-      gstreamer
-      gst-plugins-base
-      (gst-plugins-good.override { gtkSupport = true; })
-      gst-plugins-bad
-    ]
-  )
+  ++ lib.optionals (enableViewer || enableGstPlugin) [
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-plugins-bad
+  ]
   ++ lib.optionals enableViewer [ gtk3 ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 5837d6c2e669..1dbbba2a6f1d 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -11,7 +11,9 @@
   evolution-data-server,
   kdePackages,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtest,
   intltool,
   libaccounts-glib,
@@ -81,11 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     properties-cpp
     systemdLibs
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ])
+  ]
   ++ (with lomiri; [
     cmake-extras
   ])
diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index c481fce435c5..a4c0557dda54 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -9,6 +9,11 @@
   glib,
   gsm,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   lib,
   libre,
@@ -84,13 +89,13 @@ stdenv.mkDerivation (finalAttrs: {
     srtp
     zlib
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-libav
     gst-plugins-base
     gst-plugins-bad
     gst-plugins-good
-  ]);
+  ];
 
   cmakeFlags = [
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index c35d759f785a..49bdb3df0249 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -7,7 +7,12 @@
   gettext,
   glib,
   gnome-common,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   intltool,
   libtool,
@@ -61,7 +66,7 @@ stdenv.mkDerivation {
     xwininfo
     libxdamage
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-bad
@@ -69,7 +74,7 @@ stdenv.mkDerivation {
     gst-plugins-ugly
     gst-libav
     wrapGAppsHook3
-  ]);
+  ];
 
   meta = {
     description = "Tool to record a running X desktop to an animation suitable for presentation in a web browser";
diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index 7bf76c416002..02be6786e987 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -23,7 +23,11 @@
   taglib_1,
   taglib_extras,
   withHttpStream ? true,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   withReplaygain ? true,
   ffmpeg_6,
   speex,
@@ -55,7 +59,7 @@ let
 
   withUdisks = (withTaglib && withDevices && stdenv.hostPlatform.isLinux);
 
-  gst = with gst_all_1; [
+  gst = [
     gstreamer
     gst-libav
     gst-plugins-base
diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index c4b29ef4bb63..a1c112ff0339 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -7,6 +7,12 @@
   chromaprint,
   gettext,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   qt5,
   libsForQt5,
   taglib_1,
@@ -40,7 +46,7 @@ let
   withCD = config.clementine.cd or true;
   withCloud = config.clementine.cloud or true;
 
-  gst_plugins = with gst_all_1; [
+  gst_plugins = [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
diff --git a/pkgs/by-name/co/cozy/package.nix b/pkgs/by-name/co/cozy/package.nix
index 29e66f3446cc..d005b89ed077 100644
--- a/pkgs/by-name/co/cozy/package.nix
+++ b/pkgs/by-name/co/cozy/package.nix
@@ -10,7 +10,11 @@
   desktop-file-utils,
   gobject-introspection,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -46,13 +50,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-good
     gst-plugins-ugly
     gst-plugins-base
     gst-plugins-bad
-  ]);
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     distro
diff --git a/pkgs/by-name/ev/evince/package.nix b/pkgs/by-name/ev/evince/package.nix
index c872e89eadce..0677d1594784 100644
--- a/pkgs/by-name/ev/evince/package.nix
+++ b/pkgs/by-name/ev/evince/package.nix
@@ -34,7 +34,12 @@
   gnome-desktop,
   dbus,
   texlive,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gi-docgen,
   supportMultimedia ? true, # PDF multimedia
   withLibsecret ? true,
@@ -97,17 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withLibsecret [
     libsecret
   ]
-  ++ lib.optionals supportMultimedia (
-    with gst_all_1;
-    [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-      gst-libav
-    ]
-  );
+  ++ lib.optionals supportMultimedia [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+  ];
 
   mesonFlags = [
     "-Dnautilus=false"
diff --git a/pkgs/by-name/ex/exaile/package.nix b/pkgs/by-name/ex/exaile/package.nix
index 99e86ea806db..24cc74b39d9c 100644
--- a/pkgs/by-name/ex/exaile/package.nix
+++ b/pkgs/by-name/ex/exaile/package.nix
@@ -6,7 +6,12 @@
   makeWrapper,
   wrapGAppsHook3,
   gtk3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   python3,
   gettext,
   adwaita-icon-theme,
@@ -61,14 +66,14 @@ stdenv.mkDerivation (finalAttrs: {
     iconTheme
     gtk3
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ])
+  ]
   ++ (with python3.pkgs; [
     berkeleydb
     dbus-python
diff --git a/pkgs/by-name/fa/farstream/package.nix b/pkgs/by-name/fa/farstream/package.nix
index 891018437445..dc1f1330dea7 100644
--- a/pkgs/by-name/fa/farstream/package.nix
+++ b/pkgs/by-name/fa/farstream/package.nix
@@ -6,7 +6,11 @@
   buildPackages,
   libnice,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gupnp-igd,
   gobject-introspection,
   python3,
@@ -47,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  propagatedBuildInputs = with gst_all_1; [
+  propagatedBuildInputs = [
     gstreamer
     gst-plugins-base
     gst-plugins-good
diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 84fbec7935d2..6b05345aaff0 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -6,7 +6,9 @@
   gawk,
   gnugrep,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   icoextract,
   libadwaita,
   libgudev,
@@ -59,11 +61,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libmanette
     libgudev
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-base
     gst-plugins-good
     gstreamer
-  ]);
+  ];
 
   # has no tests
   doCheck = false;
diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
index 24ce8c9996d7..aed535ab3a82 100644
--- a/pkgs/by-name/fi/field-monitor/package.nix
+++ b/pkgs/by-name/fi/field-monitor/package.nix
@@ -13,7 +13,9 @@
   gtk4,
   libadwaita,
   libvirt,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   desktop-file-utils,
   appstream,
   appstream-glib,
@@ -86,11 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     vte-gtk4
     xdg-desktop-portal
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ]);
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/fl/flowtime/package.nix b/pkgs/by-name/fl/flowtime/package.nix
index 2075ccabce59..7a31b0f16939 100644
--- a/pkgs/by-name/fl/flowtime/package.nix
+++ b/pkgs/by-name/fl/flowtime/package.nix
@@ -6,7 +6,8 @@
   meson,
   ninja,
   wrapGAppsHook4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libadwaita,
   libxml2,
   desktop-file-utils,
@@ -43,10 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libportal-gtk4
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
-  ]);
+  ];
 
   meta = {
     description = "Get what motivates you done, without losing concentration";
diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
index 1790d42f1054..673ae5566e99 100644
--- a/pkgs/by-name/fo/footage/package.nix
+++ b/pkgs/by-name/fo/footage/package.nix
@@ -11,6 +11,13 @@
   gettext,
   glib,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-editing-services,
   gtk4,
   libadwaita,
   meson,
@@ -72,7 +79,7 @@ stdenv.mkDerivation rec {
     svt-av1
     libmpeg2
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-rs
@@ -81,7 +88,7 @@ stdenv.mkDerivation rec {
     gst-plugins-ugly
     gstreamer
     gst-editing-services
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 0daa6aec8184..b1d8f1c642a4 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -15,7 +15,11 @@
   gtksourceview5,
   lcms2,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   desktop-file-utils,
   appstream-glib,
   openssl,
@@ -100,13 +104,13 @@ stdenv.mkDerivation (finalAttrs: {
     libseccomp
     libwebp
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-bad
     gst-plugins-good
     gst-plugins-rs
-  ]);
+  ];
 
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
index 6759ac1744df..6ce04c8156ef 100644
--- a/pkgs/by-name/ga/galene-stream/package.nix
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -6,7 +6,10 @@
   nixosTests,
   galene,
   gobject-introspection,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libnice,
   wrapGAppsHook3,
 }:
@@ -62,12 +65,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     libnice # libgstnice.so
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly # libgstx264.so
-  ]);
+  ];
 
   dependencies = with python3Packages; [
     pygobject3
diff --git a/pkgs/by-name/ga/gapless/package.nix b/pkgs/by-name/ga/gapless/package.nix
index b2f627e4978d..61e36539dc88 100644
--- a/pkgs/by-name/ga/gapless/package.nix
+++ b/pkgs/by-name/ga/gapless/package.nix
@@ -5,7 +5,10 @@
   desktop-file-utils,
   gitUpdater,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   meson,
@@ -40,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gstreamer
-  ]);
+  ];
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
diff --git a/pkgs/by-name/gc/gcompris/package.nix b/pkgs/by-name/gc/gcompris/package.nix
index 1e96a7ab4bf0..0b9453359643 100644
--- a/pkgs/by-name/gc/gcompris/package.nix
+++ b/pkgs/by-name/gc/gcompris/package.nix
@@ -4,7 +4,10 @@
   cmake,
   fetchurl,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   ninja,
   kdePackages,
 }:
@@ -51,12 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
       qtmultimedia
       qtsensors
     ]
-    ++ (with gst_all_1; [
+    ++ [
       gstreamer
       gst-plugins-base
       gst-plugins-good
       gst-plugins-bad
-    ]);
+    ];
 
   postInstall = ''
     install -Dm444 ../org.kde.gcompris.appdata.xml -t $out/share/metainfo
diff --git a/pkgs/by-name/gn/gnome-clocks/package.nix b/pkgs/by-name/gn/gnome-clocks/package.nix
index 0eac44b7cf23..d9b5ea45471d 100644
--- a/pkgs/by-name/gn/gnome-clocks/package.nix
+++ b/pkgs/by-name/gn/gnome-clocks/package.nix
@@ -19,7 +19,9 @@
   gnome,
   gdk-pixbuf,
   geoclue2,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   icu,
   libgweather,
   libadwaita,
@@ -60,12 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
     libgweather
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     # GStreamer plugins needed for Alarms
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ]);
+  ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/gn/gnome-music/package.nix b/pkgs/by-name/gn/gnome-music/package.nix
index 6739ce231ddb..656f152bdec7 100644
--- a/pkgs/by-name/gn/gnome-music/package.nix
+++ b/pkgs/by-name/gn/gnome-music/package.nix
@@ -23,7 +23,12 @@
   appstream-glib,
   itstool,
   gnome,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libsoup_3,
   libadwaita,
   gsettings-desktop-schemas,
@@ -69,14 +74,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gsettings-desktop-schemas
     tinysparql
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ];
 
   pythonPath = with python3.pkgs; [
     pycairo
diff --git a/pkgs/by-name/gn/gnome-sound-recorder/package.nix b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
index ce0bf322dfcb..f9b0ac7d15db 100644
--- a/pkgs/by-name/gn/gnome-sound-recorder/package.nix
+++ b/pkgs/by-name/gn/gnome-sound-recorder/package.nix
@@ -10,7 +10,10 @@
   glib,
   gtk4,
   gdk-pixbuf,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gnome,
   meson,
   ninja,
@@ -46,12 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad # for gstreamer-player-1.0
-  ]);
+  ];
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
diff --git a/pkgs/by-name/go/goodvibes/package.nix b/pkgs/by-name/go/goodvibes/package.nix
index 989f4e6300eb..104a124462ab 100644
--- a/pkgs/by-name/go/goodvibes/package.nix
+++ b/pkgs/by-name/go/goodvibes/package.nix
@@ -10,7 +10,11 @@
   gtk3,
   libsoup_3,
   keybinder3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   wrapGAppsHook3,
   appstream-glib,
   desktop-file-utils,
@@ -44,13 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
     keybinder3
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   postPatch = ''
     patchShebangs scripts
diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
index 56319422428d..5f12f4e8eb95 100644
--- a/pkgs/by-name/gr/grilo-plugins/package.nix
+++ b/pkgs/by-name/gr/grilo-plugins/package.nix
@@ -22,6 +22,9 @@
   libmediaart,
   grilo,
   gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   gnome-online-accounts,
   gmime,
   gom,
@@ -51,14 +54,11 @@ stdenv.mkDerivation rec {
       load_plugins =
         lib.concatMapStrings
           (plugin: ''gst_registry_scan_path(gst_registry_get(), "${lib.getLib plugin}/lib/gstreamer-1.0");'')
-          (
-            with gst_all_1;
-            [
-              gstreamer
-              gst-plugins-base
-              gst-plugins-bad
-            ]
-          );
+          [
+            gstreamer
+            gst-plugins-base
+            gst-plugins-bad
+          ];
     })
   ];
 
diff --git a/pkgs/by-name/gs/gst123/package.nix b/pkgs/by-name/gs/gst123/package.nix
index c15f9ce7f108..fee84934bef3 100644
--- a/pkgs/by-name/gs/gst123/package.nix
+++ b/pkgs/by-name/gs/gst123/package.nix
@@ -5,7 +5,12 @@
   autoreconfHook,
   pkg-config,
   wrapGAppsHook3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   ncurses,
 }:
@@ -31,14 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     ncurses
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index e484ddddb869..2b01e183b5e5 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -34,7 +34,11 @@
   vulkan-headers,
   spirv-headers,
   shaderc,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   glib-networking,
   libx11,
   pipewire,
@@ -49,16 +53,13 @@
   openssl,
 }:
 let
-  gstPlugins = lib.optionals stdenv.hostPlatform.isLinux (
-    with gst_all_1;
-    [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-    ]
-  );
+  gstPlugins = lib.optionals stdenv.hostPlatform.isLinux [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+  ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "handy";
diff --git a/pkgs/by-name/he/headlines/package.nix b/pkgs/by-name/he/headlines/package.nix
index a94589b95c30..6e58b02fa9bb 100644
--- a/pkgs/by-name/he/headlines/package.nix
+++ b/pkgs/by-name/he/headlines/package.nix
@@ -8,7 +8,11 @@
   openssl,
   jsoncpp,
   libxml2,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   boost,
   websocketpp,
   libadwaita,
@@ -50,13 +54,13 @@ stdenv.mkDerivation rec {
     gtkmm4
     libsecret
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-libav
     gst-plugins-base
     (gst-plugins-good.override { gtkSupport = true; })
     gst-plugins-bad
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index cf8fd3e526af..b9afd720c759 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -10,7 +10,10 @@
   desktop-file-utils,
   libadwaita,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libsecret,
   libportal,
   alsa-utils,
@@ -45,13 +48,13 @@ python313Packages.buildPythonApplication (finalAttrs: {
     libportal
     pipewire # provides a gstreamer plugin for pipewiresink
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     libsecret
-  ]);
+  ];
 
   dependencies = [
     alsa-utils
diff --git a/pkgs/by-name/hq/hqplayerd/rygel.nix b/pkgs/by-name/hq/hqplayerd/rygel.nix
index d17cd9ad9cd5..6d3fe765eed2 100644
--- a/pkgs/by-name/hq/hqplayerd/rygel.nix
+++ b/pkgs/by-name/hq/hqplayerd/rygel.nix
@@ -16,7 +16,12 @@
   # gupnp,
   gupnp-av,
   gupnp-dlna,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-editing-services,
   libgee,
   # libsoup_2_4,
   gtk3,
@@ -74,14 +79,14 @@ stdenv.mkDerivation rec {
     tinysparql
     shared-mime-info
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-editing-services
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   mesonFlags = [
     "-Dsystemd-user-units-dir=${placeholder "out"}/lib/systemd/user"
diff --git a/pkgs/by-name/id/idescriptor/package.nix b/pkgs/by-name/id/idescriptor/package.nix
index dd710f154db3..d3bbb63d122f 100644
--- a/pkgs/by-name/id/idescriptor/package.nix
+++ b/pkgs/by-name/id/idescriptor/package.nix
@@ -12,6 +12,12 @@
   fuse3,
   glib,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   ifuse,
   libheif,
   libplist,
@@ -26,7 +32,7 @@ let
   gstPluginsGoodQt6 = gst_all_1.gst-plugins-good.override {
     qt6Support = true;
   };
-  gstPlugins = with gst_all_1; [
+  gstPlugins = [
     gstreamer
     gst-plugins-base
     gstPluginsGoodQt6
diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
index 781bc2446070..85c709a0b1e1 100644
--- a/pkgs/by-name/ka/kana/package.nix
+++ b/pkgs/by-name/ka/kana/package.nix
@@ -11,7 +11,10 @@
   wrapGAppsHook4,
   desktop-file-utils,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,12 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-bad
     gst-plugins-good
-  ]);
+  ];
 
   # Workaround for the gettext-sys issue
   # https://github.com/Koka/gettext-rs/issues/114
diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index b878da24fc4d..4a9f1047df35 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -14,7 +14,11 @@
   libadwaita,
   webkitgtk_6_0,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   nix-update-script,
 }:
 
@@ -53,13 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_6_0
     glib-networking
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-libav
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
diff --git a/pkgs/by-name/km/kmscube/package.nix b/pkgs/by-name/km/kmscube/package.nix
index 13eb95be5cfd..289fffe565ed 100644
--- a/pkgs/by-name/km/kmscube/package.nix
+++ b/pkgs/by-name/km/kmscube/package.nix
@@ -9,7 +9,8 @@
   libGL,
   libgbm,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
 }:
 
 stdenv.mkDerivation {
@@ -35,10 +36,10 @@ stdenv.mkDerivation {
     libGL
     libgbm
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
-  ]);
+  ];
 
   meta = {
     description = "Example OpenGL app using KMS/GBM";
diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 7c8f51c0aaad..71908abf7c8f 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -8,7 +8,8 @@
   gtk3-x11,
   gtkSupport ? null,
   libpulseaudio,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libvorbis,
   libcap,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
@@ -38,10 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libtool # in buildInputs rather than nativeBuildInputs since libltdl is used (not libtool itself)
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
-  ])
+  ]
   ++ lib.optional (gtkSupport == "gtk3") gtk3-x11
   ++ lib.optional stdenv.hostPlatform.isLinux libcap
   ++ lib.optional withSystemd systemdLibs
diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index dceceae34e96..f8d741f2f535 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -19,7 +19,10 @@
   libsoup_3,
   webkitgtk_6_0,
   json-glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libnotify,
   gtk4,
   gsettings-desktop-schemas,
@@ -68,12 +71,12 @@ stdenv.mkDerivation rec {
     glib-networking
     libnotify
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
index 30cd6714c488..e621338cd303 100644
--- a/pkgs/by-name/li/livekit-ingress/package.nix
+++ b/pkgs/by-name/li/livekit-ingress/package.nix
@@ -5,7 +5,12 @@
   pkg-config,
   makeWrapper,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
 }:
 
 buildGoModule (finalAttrs: {
@@ -33,7 +38,7 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     glib
     gstreamer
     gst-plugins-base
diff --git a/pkgs/by-name/lo/lollypop/package.nix b/pkgs/by-name/lo/lollypop/package.nix
index 789cc2de40da..cc4da3ec04cb 100644
--- a/pkgs/by-name/lo/lollypop/package.nix
+++ b/pkgs/by-name/lo/lollypop/package.nix
@@ -7,7 +7,12 @@
   pkg-config,
   python3,
   gtk3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libhandy,
   libsecret,
   libsoup_3,
@@ -51,27 +56,26 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     wrapGAppsHook3
   ];
 
-  buildInputs =
-    (with gst_all_1; [
-      gst-libav
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gstreamer
+  buildInputs = [
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
 
-    ])
-    ++ [
-      gdk-pixbuf
-      glib
-      glib-networking
-      gtk3
-      libhandy
-      libsoup_3
-      pango
-      totem-pl-parser
-    ]
-    ++ lib.optional lastFMSupport libsecret;
+  ]
+  ++ [
+    gdk-pixbuf
+    glib
+    glib-networking
+    gtk3
+    libhandy
+    libsoup_3
+    pango
+    totem-pl-parser
+  ]
+  ++ lib.optional lastFMSupport libsecret;
 
   propagatedBuildInputs =
     (with python3.pkgs; [
diff --git a/pkgs/by-name/lu/luakit/package.nix b/pkgs/by-name/lu/luakit/package.nix
index dd47bd2dd917..61b8cbd97faa 100644
--- a/pkgs/by-name/lu/luakit/package.nix
+++ b/pkgs/by-name/lu/luakit/package.nix
@@ -2,7 +2,12 @@
   lib,
   fetchFromGitHub,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   help2man,
   luajit,
@@ -41,14 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     webkitgtk_4_1
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index 774a056c2bd0..c8f50184876d 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -12,7 +12,12 @@
   glib-networking,
   gnome-desktop,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   libnotify,
   pango,
@@ -104,14 +109,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pango
     webkitgtk_4_1
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   # See `install_requires` in https://github.com/lutris/lutris/blob/master/setup.py
   dependencies = with python3Packages; [
diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index eb956ae26a84..ae00dbf3c6b8 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -3,7 +3,12 @@
   buildNpmPackage,
   fetchFromSourcehut,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   poppler-utils,
   python3Packages,
   lndir,
@@ -105,7 +110,7 @@ pythonPackages.buildPythonApplication rec {
     with pythonPackages;
     let
       # not really documented in python build system
-      gst = with gst_all_1; [
+      gst = [
         # https://git.sr.ht/~mediagoblin/mediagoblin/tree/bf61d38df21748aadb480c53fdd928647285e35f/item/.guix/modules/mediagoblin-package.scm#L122-127
         gst-libav
         gst-plugins-bad
diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 53a4a945e085..82a7f71d3d22 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -5,7 +5,9 @@
   wrapGAppsHook4,
   gobject-introspection,
   yt-dlp,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libadwaita,
   glib-networking,
   nix-update-script,
@@ -46,11 +48,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # needed for gstreamer https
     glib-networking
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-base
     gst-plugins-good
     gstreamer
-  ]);
+  ];
 
   postInstall = ''
     make install prefix=$out
diff --git a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
index 2ca4dce00f25..cbc84fefa9d4 100644
--- a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
+++ b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
@@ -14,7 +14,11 @@
   dbus,
   libadwaita,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libxml2,
 }:
 
@@ -58,13 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     glib-networking
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   meta = {
     description = "Rust + GTK based netease cloud music player";
diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 0d9b0912f0b9..a1dd0e075a8c 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -23,7 +23,10 @@
   sqlite,
   webkitgtk_6_0,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   nix-update-script,
 }:
 
@@ -85,13 +88,13 @@ stdenv.mkDerivation (finalAttrs: {
     # TLS support for loading external content in webkitgtk WebView
     glib-networking
   ]
-  ++ (with gst_all_1; [
+  ++ [
     # Audio & video support for webkitgtk WebView
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   # For https://gitlab.com/news-flash/news_flash_gtk/-/blob/v.4.2.1/src/meson.build#L48
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
index 49ad07072120..c3af3e91a9aa 100644
--- a/pkgs/by-name/ni/nice-dcv-client/package.nix
+++ b/pkgs/by-name/ni/nice-dcv-client/package.nix
@@ -13,6 +13,9 @@
   glib,
   glib-networking,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   libfido2,
   libva,
@@ -58,14 +61,11 @@ stdenv.mkDerivation {
 
   installPhase =
     let
-      gst_plugin_system_path = lib.makeSearchPath "lib/gstreamer-1.0/" (
-        with gst_all_1;
-        [
-          gstreamer
-          gst-plugins-base
-          gst-plugins-good
-        ]
-      );
+      gst_plugin_system_path = lib.makeSearchPath "lib/gstreamer-1.0/" [
+        gstreamer
+        gst-plugins-base
+        gst-plugins-good
+      ];
       fixPathsPatch = replaceVars ./fix-paths.patch {
         basedir = null;
         gio_extra_modules = "${glib-networking}/lib/gio/modules";
diff --git a/pkgs/by-name/nu/nulloy/package.nix b/pkgs/by-name/nu/nulloy/package.nix
index 87242233ac22..6deaa22fc63b 100644
--- a/pkgs/by-name/nu/nulloy/package.nix
+++ b/pkgs/by-name/nu/nulloy/package.nix
@@ -8,7 +8,11 @@
   imagemagick,
   qt5,
   taglib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,13 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qtsvg
     taglib
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   prefixKey = "--prefix ";
 
diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 9bd7be0b30e6..33e0e7d5cf36 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -13,7 +13,10 @@
   pkg-config,
   stdenv,
   vala,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   webkitgtk_6_0,
   wrapGAppsHook4,
 }:
@@ -51,12 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     webkitgtk_6_0
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/pi/pithos/package.nix b/pkgs/by-name/pi/pithos/package.nix
index 2920adc74793..22cff7e366df 100644
--- a/pkgs/by-name/pi/pithos/package.nix
+++ b/pkgs/by-name/pi/pithos/package.nix
@@ -14,7 +14,11 @@
   gobject-introspection,
   libnotify,
   libsecret,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -50,13 +54,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     libsecret
     glib
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gst-plugins-bad
-  ]);
+  ];
 
   propagatedBuildInputs = [
     adwaita-icon-theme
diff --git a/pkgs/by-name/pi/pitivi/package.nix b/pkgs/by-name/pi/pitivi/package.nix
index 12f9bc2dbfdf..996237aa3432 100644
--- a/pkgs/by-name/pi/pitivi/package.nix
+++ b/pkgs/by-name/pi/pitivi/package.nix
@@ -6,7 +6,14 @@
   itstool,
   python3,
   wrapGAppsHook3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
+  gst-editing-services,
+  gst-devtools,
   gtk3,
   gobject-introspection,
   libpeas,
@@ -57,7 +64,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gsettings-desktop-schemas
     libnotify
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-editing-services
     gst-plugins-base
@@ -66,7 +73,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gst-plugins-ugly
     gst-libav
     gst-devtools
-  ]);
+  ];
 
   pythonPath = with python3.pkgs; [
     pygobject3
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index 1a03d2059c1f..2912b8f458df 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -16,6 +16,11 @@
   libcddb,
   libcdio,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libsForQt5,
   withGstPlugins ? true,
   glyr,
@@ -64,38 +69,36 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.wrapQtAppsHook
   ];
 
-  buildInputs =
-    with gst_all_1;
-    [
-      dbus-glib
-      gstreamer
-      gst-plugins-base
-      gtk3
-      hicolor-icon-theme
-      libpeas
-      libsForQt5.qtbase
-      sqlite
-      taglib
-      zlib
-    ]
-    ++ lib.optionals withGstPlugins [
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-    ]
-    ++ lib.optionals withCD [
-      libcddb
-      libcdio
-      libcdio-paranoia
-    ]
-    ++ lib.optional withGudev libgudev
-    ++ lib.optional withKeybinder keybinder3
-    ++ lib.optional withLibnotify libnotify
-    ++ lib.optional withLastfm liblastfm-vambrose
-    ++ lib.optional withGlyr glyr
-    ++ lib.optional withMtp libmtp
-    ++ lib.optional withXfce4ui libxfce4ui
-    ++ lib.optional withTotemPlParser totem-pl-parser
+  buildInputs = [
+    dbus-glib
+    gstreamer
+    gst-plugins-base
+    gtk3
+    hicolor-icon-theme
+    libpeas
+    libsForQt5.qtbase
+    sqlite
+    taglib
+    zlib
+  ]
+  ++ lib.optionals withGstPlugins [
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+  ]
+  ++ lib.optionals withCD [
+    libcddb
+    libcdio
+    libcdio-paranoia
+  ]
+  ++ lib.optional withGudev libgudev
+  ++ lib.optional withKeybinder keybinder3
+  ++ lib.optional withLibnotify libnotify
+  ++ lib.optional withLastfm liblastfm-vambrose
+  ++ lib.optional withGlyr glyr
+  ++ lib.optional withMtp libmtp
+  ++ lib.optional withXfce4ui libxfce4ui
+  ++ lib.optional withTotemPlParser totem-pl-parser
   # ++ lib.optional withGrilo grilo
   # ++ lib.optional withRygel rygel
   ;
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index f9e26a72105d..75f1775666aa 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -4,7 +4,11 @@
   fetchFromGitHub,
   SDL2,
   libsForQt5,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   wayland,
   pkg-config,
   nix-update-script,
@@ -26,7 +30,7 @@ stdenv.mkDerivation rec {
     qtx11extras
   ];
 
-  gstInputs = with gst_all_1; [
+  gstInputs = [
     gstreamer
     gst-plugins-base
     (gst-plugins-good.override { qt5Support = true; })
diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index a45a0771b296..b4a91afaa583 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -7,7 +7,10 @@
   kdePackages,
   ctestCheckHook,
   withGstreamer ? true,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   withOmemo ? true,
   libomemo-c,
   withEncryption ? true,
@@ -34,15 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs =
-    lib.optionals withGstreamer (
-      with gst_all_1;
-      [
-        gstreamer
-        gst-plugins-bad
-        gst-plugins-base
-        gst-plugins-good
-      ]
-    )
+    lib.optionals withGstreamer [
+      gstreamer
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+    ]
     ++ lib.optionals withOmemo [
       kdePackages.qtbase
       kdePackages.qca
diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index 130d0637bbd5..ba6b07160161 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -21,7 +21,12 @@
   wxwidgets_3_2,
   # GStreamer
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   # User-agent info
   lsb-release,
   # rt2rtng
@@ -34,7 +39,7 @@
 }:
 
 let
-  gstInputs = with gst_all_1; [
+  gstInputs = [
     gstreamer
     gst-plugins-base
     gst-plugins-good
diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix
index aae0f4cfb418..72945e77d963 100644
--- a/pkgs/by-name/re/recordbox/package.nix
+++ b/pkgs/by-name/re/recordbox/package.nix
@@ -9,7 +9,13 @@
   fetchFromCodeberg,
   glib,
   glycin-loaders,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   hicolor-icon-theme,
   lcms2,
@@ -80,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     libseccomp
     sqlite
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-bad
     gst-plugins-base
@@ -88,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-rs
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   mesonBuildType = "release";
 
diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
index eb5d1fe8a4c9..8f68d4f92047 100644
--- a/pkgs/by-name/re/resonance/package.nix
+++ b/pkgs/by-name/re/resonance/package.nix
@@ -5,7 +5,12 @@
   desktop-file-utils,
   fetchFromGitHub,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   libadwaita,
   libxml2,
@@ -59,14 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     sqlite
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(--prefix PYTHONPATH : ${
diff --git a/pkgs/by-name/re/retrofe/package.nix b/pkgs/by-name/re/retrofe/package.nix
index 1b8a6716c725..2457404b20c2 100644
--- a/pkgs/by-name/re/retrofe/package.nix
+++ b/pkgs/by-name/re/retrofe/package.nix
@@ -5,6 +5,10 @@
   cmake,
   glib,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   makeWrapper,
   pkg-config,
   python3,
@@ -50,11 +54,11 @@ stdenv.mkDerivation {
     sqlite
     zlib
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-base
     gst-plugins-good
-  ]);
+  ];
 
   configurePhase = ''
     runHook preConfigure
diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index f0c4d30bbed3..d1c3ab1086e0 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -30,7 +30,13 @@
   wrapGAppsHook3,
   desktop-file-utils,
   gst_all_1,
-  gst_plugins ? with gst_all_1; [
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
+  gst_plugins ? [
     gst-plugins-good
     gst-plugins-ugly
   ],
diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index e2f5eaf5d3b3..c975669c4d9f 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -10,7 +10,12 @@
   glib,
   glib-networking,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   libadwaita,
   ninja,
@@ -59,14 +64,14 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     sqlite
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ];
 
   doCheck = false;
 
diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index a766c008134b..32a187389fab 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -21,7 +21,12 @@
   gupnp_1_6,
   gupnp-av,
   gupnp-dlna,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-editing-services,
   libgee,
   libsoup_3,
   libx11,
@@ -94,14 +99,14 @@ stdenv.mkDerivation (finalAttrs: {
     shared-mime-info
   ]
   ++ lib.optionals withGtk [ gtk4 ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-editing-services
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   mesonFlags = [
     "-Dsystemd-user-units-dir=${placeholder "out"}/lib/systemd/user"
diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
index ed4e6fcaf949..95fe9787c483 100644
--- a/pkgs/by-name/sa/sayonara/package.nix
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -4,6 +4,11 @@
   fetchFromGitLab,
   nix-update-script,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   lib,
   libpulseaudio,
   ninja,
@@ -47,13 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     py
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   # we carry the patched taglib 1.11.1 that doesn't break ogg but sayonara just
   # checks for the version
diff --git a/pkgs/by-name/sh/shortwave/package.nix b/pkgs/by-name/sh/shortwave/package.nix
index 7731d1444f5b..1e96f39da6fc 100644
--- a/pkgs/by-name/sh/shortwave/package.nix
+++ b/pkgs/by-name/sh/shortwave/package.nix
@@ -10,7 +10,10 @@
   gitMinimal,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   meson,
@@ -75,12 +78,12 @@ stdenv.mkDerivation rec {
     libxml2
     lcms2
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index 4767a6a74d23..c523406a6a56 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -10,7 +10,13 @@
   fftw,
   glib-networking,
   gnutls,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   kdsingleapplication,
   lib,
   libxdmcp,
@@ -95,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsepol
     p11-kit
   ]
-  ++ (with gst_all_1; [
+  ++ [
     glib-networking
     gst-libav
     gst-plugins-bad
@@ -104,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst-plugins-ugly
     gst-plugins-rs
     gstreamer
-  ]);
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/su/surf/package.nix b/pkgs/by-name/su/surf/package.nix
index 2ddb6426e004..b35de16b1aed 100644
--- a/pkgs/by-name/su/surf/package.nix
+++ b/pkgs/by-name/su/surf/package.nix
@@ -16,7 +16,10 @@
   findutils,
   gnused,
   coreutils,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   patches ? null,
 }:
 stdenv.mkDerivation {
@@ -43,13 +46,13 @@ stdenv.mkDerivation {
     gtk3
     webkitgtk_4_1
   ]
-  ++ (with gst_all_1; [
+  ++ [
     # Audio & video support for webkitgtk WebView
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   inherit patches;
 
diff --git a/pkgs/by-name/ta/tangram/package.nix b/pkgs/by-name/ta/tangram/package.nix
index 445ad09f958f..73ef66edcda5 100644
--- a/pkgs/by-name/ta/tangram/package.nix
+++ b/pkgs/by-name/ta/tangram/package.nix
@@ -13,7 +13,11 @@
   gsettings-desktop-schemas,
   gtk4,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   hicolor-icon-theme,
   meson,
   ninja,
@@ -61,13 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     webkitgtk_6_0
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-libav
     gst-plugins-base
     (gst-plugins-good.override { gtkSupport = true; })
     gst-plugins-bad
-  ]);
+  ];
 
   dontPatchShebangs = true;
 
diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index 3075a3e16f49..6bc618584430 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -11,7 +11,11 @@
   fontconfig,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk3,
   libsm,
   libx11,
@@ -40,7 +44,7 @@ stdenv.mkDerivation rec {
     wrapGAppsHook3
   ];
 
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
@@ -49,26 +53,24 @@ stdenv.mkDerivation rec {
 
   dontPatchELF = true;
 
-  libPath =
-    with gst_all_1;
-    lib.makeLibraryPath [
-      stdenv.cc.cc
-      glib
-      gtk3
-      atk
-      fontconfig
-      pango
-      cairo
-      gdk-pixbuf
-      alsa-lib
-      libx11
-      libxtst
-      libsm
-      libpng
-      gstreamer
-      gst-plugins-base
-      zlib
-    ];
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    glib
+    gtk3
+    atk
+    fontconfig
+    pango
+    cairo
+    gdk-pixbuf
+    alsa-lib
+    libx11
+    libxtst
+    libsm
+    libpng
+    gstreamer
+    gst-plugins-base
+    zlib
+  ];
 
   installPhase = ''
     mkdir -p $out/bin $out/libexec $out/share/doc
diff --git a/pkgs/by-name/ts/tsukimi/package.nix b/pkgs/by-name/ts/tsukimi/package.nix
index 611bee4b43cd..1b84863c622c 100644
--- a/pkgs/by-name/ts/tsukimi/package.nix
+++ b/pkgs/by-name/ts/tsukimi/package.nix
@@ -6,7 +6,12 @@
   mpv-unwrapped,
   ffmpeg,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   openssl,
   libepoxy,
   wrapGAppsHook4,
@@ -68,14 +73,14 @@ stdenv.mkDerivation (finalAttrs: {
     glycin-loaders
     aws-lc
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
     gst-libav
-  ]);
+  ];
 
   mesonFlags = [
     "-Drust-target=release"
diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index be19991b76b4..4005927bfb9c 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -28,7 +28,11 @@
   webkitgtk_6_0,
   webp-pixbuf-loader,
   icu,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   clapper-enhancers,
   clapper-unwrapped,
   clapperSupport ? true,
@@ -74,13 +78,13 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_6_0
     icu
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-libav
     gst-plugins-base
     (gst-plugins-good.override { gtkSupport = true; })
     gst-plugins-bad
-  ])
+  ]
   ++ lib.optionals clapperSupport [
     clapper-unwrapped
   ];
diff --git a/pkgs/by-name/ug/uget/package.nix b/pkgs/by-name/ug/uget/package.nix
index 6625f0dbb267..eb95b5d484ed 100644
--- a/pkgs/by-name/ug/uget/package.nix
+++ b/pkgs/by-name/ug/uget/package.nix
@@ -8,7 +8,9 @@
   curl,
   libnotify,
   libappindicator,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk3,
   dconf,
   wrapGAppsHook3,
@@ -54,11 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     (lib.getLib dconf)
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ])
+  ]
   ++ (lib.optional aria2Support aria2);
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 0202fe3d5263..5e82ff5144a3 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -5,7 +5,10 @@
   protobuf,
   glib,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   gtk4,
   gtk4-layer-shell,
   gdk-pixbuf,
@@ -48,12 +51,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pango
     poppler
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-libav
-  ]);
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index 3c01a820f00a..f78329f5dbbf 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -19,6 +19,11 @@
   libcamera,
   pipewire,
   gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   nix-update-script,
 }:
 
@@ -64,13 +69,13 @@ stdenv.mkDerivation rec {
     libcamera
     pipewire
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-bad
     gst-plugins-good # multifilesink
     gst-plugins-rs # gst-plugin-gtk4
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index 14bc7f5a0263..727618fa8805 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -10,7 +10,12 @@
   gnutls,
   aria2,
   steam,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   copyDesktopItems,
   makeDesktopItem,
   makeWrapper,
@@ -37,7 +42,7 @@ buildDotnetModule rec {
     makeWrapper
   ];
 
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     gstreamer
     gst-plugins-base
     gst-plugins-good
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 19ac2e071165..76f4b56992cd 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -15,7 +15,12 @@
   getopt,
   glib,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   libappindicator,
   libfakexinerama,
@@ -157,14 +162,14 @@ effectiveBuildPythonApplication (finalAttrs: {
     libxtst
     xorgproto
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-libav
     gst-plugins-ugly
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gstreamer
-  ])
+  ]
   ++ [
     atk.out
     cairo
diff --git a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
index feddcffdef3a..0e19cf987ed9 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-camera-app/default.nix
@@ -8,7 +8,11 @@
   ctestCheckHook,
   exiv2,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libusermetrics,
   lomiri-action-api,
   lomiri-content-hub,
@@ -77,14 +81,14 @@ stdenv.mkDerivation (finalAttrs: {
     qtpositioning
     qtsensors
   ]
-  ++ (with gst_all_1; [
+  ++ [
     # cannot create camera service, the 'camerabin' plugin is missing for GStreamer
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     gst-plugins-ugly
-  ]);
+  ];
 
   nativeCheckInputs = [
     ctestCheckHook
diff --git a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
index 7645169b1cb9..ca5e42f719b5 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
@@ -6,7 +6,10 @@
   nixosTests,
   cmake,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   lomiri-action-api,
   lomiri-content-hub,
   lomiri-ui-toolkit,
@@ -61,12 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     qtxmlpatterns
   ]
   # QtMultimedia playback support
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   nativeCheckInputs = [
     mesa.llvmpipeHook # ShapeMaterial needs an OpenGL context: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35
diff --git a/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
index 6771c1e29f7b..1b1020c7e514 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
@@ -6,7 +6,10 @@
   nixosTests,
   cmake,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libusermetrics,
   lomiri-content-hub,
   lomiri-thumbnailer,
@@ -61,12 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     qtsystems
   ]
   # QtMultimedia playback support
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
-  ]);
+  ];
 
   dontWrapGApps = true;
 
diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index 6038596ece4e..78b2f95719dc 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -9,7 +9,10 @@
   cmake,
   cmake-extras,
   doxygen,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gdk-pixbuf,
   gtest,
   makeFontsConf,
@@ -114,13 +117,13 @@ stdenv.mkDerivation (finalAttrs: {
     shared-mime-info
     taglib
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
     gst-plugins-bad
     # maybe add ugly to cover all kinds of formats?
-  ]);
+  ];
 
   nativeCheckInputs = [
     shared-mime-info
diff --git a/pkgs/desktops/lomiri/services/mediascanner2/default.nix b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
index 3a15ca477b7f..a8bc54637b4e 100644
--- a/pkgs/desktops/lomiri/services/mediascanner2/default.nix
+++ b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
@@ -13,6 +13,9 @@
   gdk-pixbuf,
   glib,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtest,
   libapparmor,
   libexif,
@@ -77,11 +80,11 @@ stdenv.mkDerivation (finalAttrs: {
     taglib
     udisks
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gstreamer
     gst-plugins-base
     gst-plugins-good
-  ]);
+  ];
 
   nativeCheckInputs = [ dbus ];
 
diff --git a/pkgs/desktops/pantheon/apps/elementary-music/default.nix b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
index 505e6fc7b7db..286761a68553 100644
--- a/pkgs/desktops/pantheon/apps/elementary-music/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
@@ -12,7 +12,11 @@
   elementary-icon-theme,
   glib,
   granite7,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
 }:
@@ -43,13 +47,13 @@ stdenv.mkDerivation rec {
     gtk4
     libadwaita
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
diff --git a/pkgs/desktops/pantheon/apps/elementary-photos/default.nix b/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
index e3df2f290cdc..902a75f88f62 100644
--- a/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-photos/default.nix
@@ -16,7 +16,11 @@
   gexiv2_0_16,
   libgphoto2,
   granite,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libgudev,
   libraw,
   sqlite,
@@ -58,13 +62,13 @@ stdenv.mkDerivation rec {
     libwebp
     sqlite
   ]
-  ++ (with gst_all_1; [
+  ++ [
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
     gstreamer
-  ]);
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/development/libraries/opencv/tests.nix b/pkgs/development/libraries/opencv/tests.nix
index fe9f73c42e83..caa02cefab47 100644
--- a/pkgs/development/libraries/opencv/tests.nix
+++ b/pkgs/development/libraries/opencv/tests.nix
@@ -1,7 +1,9 @@
 {
   enableGStreamer,
   enableGtk3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   lib,
   opencv4,
   runAccuracyTests,
@@ -25,14 +27,11 @@ runCommand "opencv4-tests"
     nativeBuildInputs = [
       writableTmpDirAsHomeHook
     ]
-    ++ optionals enableGStreamer (
-      with gst_all_1;
-      [
-        gstreamer
-        gst-plugins-base
-        gst-plugins-good
-      ]
-    );
+    ++ optionals enableGStreamer [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+    ];
 
     ignoredTests = [
       "AsyncAPICancelation/cancel*"
diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index f10ef301ebef..9ddf924f076a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -6,7 +6,8 @@
   qtdeclarative,
   pkg-config,
   alsa-lib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libpulseaudio,
   wayland,
 }:
@@ -18,18 +19,16 @@ qtModule {
     qtdeclarative
   ];
   nativeBuildInputs = [ pkg-config ];
-  buildInputs =
-    with gst_all_1;
-    [
-      gstreamer
-      gst-plugins-base
-    ]
-    # https://github.com/NixOS/nixpkgs/pull/169336 regarding libpulseaudio
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libpulseaudio
-      alsa-lib
-      wayland
-    ];
+  buildInputs = [
+    gstreamer
+    gst-plugins-base
+  ]
+  # https://github.com/NixOS/nixpkgs/pull/169336 regarding libpulseaudio
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libpulseaudio
+    alsa-lib
+    wayland
+  ];
   outputs = [
     "bin"
     "dev"
diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 90f39311dae3..28044211a5c1 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -52,7 +52,10 @@
   gobject-introspection,
 
   # buildInputs
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
 
   # plugin deps
   aacgain,
@@ -158,7 +161,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ extraNativeBuildInputs;
 
-  buildInputs = with gst_all_1; [
+  buildInputs = [
     gst-plugins-base
     gst-plugins-good
     gst-plugins-ugly
diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 6599cf34feb7..75a138d9dbde 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -18,7 +18,10 @@
   SDL2_mixer,
   angle,
   withGstreamer ? true,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   pygments,
   requests,
   filetype,
@@ -71,16 +74,13 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     angle
   ]
-  ++ lib.optionals withGstreamer (
-    with gst_all_1;
-    [
-      # NOTE: The degree to which gstreamer actually works is unclear
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-    ]
-  );
+  ++ lib.optionals withGstreamer [
+    # NOTE: The degree to which gstreamer actually works is unclear
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ];
 
   dependencies = [
     kivy-garden
