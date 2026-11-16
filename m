From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] treewide: remove most occurences of `gst_all_1.*`
Date: Mon, 16 Nov 2026 03:03:02 +0000
Message-ID: <588864.patch.3dbf094db90f@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/3dbf094db90f0f62711d68b3e118d7d4191f22ad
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

for file in (rg gst_all_1, pkgs --files-with-matches)
    # skip problematic files
    if echo $file | rg '/(dino|ocaml-modules)/'
        continue
    end
    for pkg in $gstpackages
        sd gst_all_1.$pkg $pkg $file
        if rg -q $pkg $file && ! rg -qU ",\s*$pkg," $file
            sd gst_all_1, "gst_all_1, $pkg," $file
        end
    end
    if ! rg -q 'gst_all_1[^,]' $file
        sd gst_all_1, '' $file
    end
    nixfmt $file
end

nix fmt
```

this shouldn't create any rebuilds
---
 .../applications/office/softmaker/generic.nix |  7 ++--
 .../phosh/phosh-mobile-settings.nix           |  4 +--
 .../by-name/al/alarm-clock-applet/package.nix |  7 ++--
 pkgs/by-name/al/alfaview/package.nix          | 10 +++---
 pkgs/by-name/ap/appflowy/package.nix          |  7 ++--
 pkgs/by-name/as/ashpd-demo/package.nix        |  7 ++--
 pkgs/by-name/au/audio-sharing/package.nix     | 13 +++++---
 pkgs/by-name/au/authenticator/package.nix     | 18 +++++++----
 pkgs/by-name/ba/bambu-studio/package.nix      | 13 +++++---
 pkgs/by-name/ba/baresip/package.nix           |  4 +--
 pkgs/by-name/be/beamerpresenter/package.nix   | 10 +++---
 pkgs/by-name/bl/blanket/package.nix           | 13 +++++---
 pkgs/by-name/br/brasero-unwrapped/package.nix | 19 +++++++----
 pkgs/by-name/br/brickstore/package.nix        | 19 +++++++----
 pkgs/by-name/bu/bubblemail/package.nix        | 13 +++++---
 .../bu/budgie-control-center/package.nix      |  4 +--
 pkgs/by-name/bu/budgie-desktop/package.nix    |  7 ++--
 pkgs/by-name/bu/buzztrax/package.nix          | 16 ++++++----
 pkgs/by-name/ca/caja-extensions/package.nix   | 10 +++---
 pkgs/by-name/ca/calls/package.nix             | 16 ++++++----
 pkgs/by-name/ca/cargo-tauri/gst-plugin.nix    |  7 ++--
 pkgs/by-name/ca/cassette/package.nix          | 13 +++++---
 pkgs/by-name/ca/cavalcade/package.nix         |  4 +--
 pkgs/by-name/ca/cavasik/package.nix           |  4 +--
 pkgs/by-name/ch/chatty/package.nix            |  4 +--
 pkgs/by-name/ch/cheese/package.nix            | 15 +++++----
 pkgs/by-name/ci/cinnamon/package.nix          |  4 +--
 pkgs/by-name/ci/cinny-desktop/package.nix     | 19 +++++++----
 pkgs/by-name/ci/citrix-workspace/package.nix  | 19 +++++++----
 pkgs/by-name/cl/clapper-enhancers/package.nix | 16 ++++++----
 pkgs/by-name/cl/clapper-unwrapped/package.nix | 16 ++++++----
 pkgs/by-name/cl/clementine/package.nix        |  8 ++---
 pkgs/by-name/cl/clutter-gst/package.nix       |  7 ++--
 pkgs/by-name/co/cobang/package.nix            | 10 +++---
 pkgs/by-name/co/codex/package.nix             | 32 ++++++++++---------
 pkgs/by-name/co/cogl/package.nix              |  7 ++--
 pkgs/by-name/co/convey/package.nix            |  7 ++--
 .../cosmic-ext-applet-mare-player/package.nix | 16 ++++++----
 pkgs/by-name/co/cosmic-player/package.nix     | 13 +++++---
 pkgs/by-name/da/daikhan/package.nix           | 19 +++++++----
 .../de/deadlock-mod-manager/package.nix       | 13 +++++---
 pkgs/by-name/de/decibels/package.nix          | 16 ++++++----
 pkgs/by-name/de/deltachat-tauri/package.nix   | 16 ++++++----
 pkgs/by-name/di/dialect/package.nix           | 10 +++---
 pkgs/by-name/di/dissent/package.nix           | 16 ++++++----
 pkgs/by-name/do/dorion/package.nix            | 16 ++++++----
 pkgs/by-name/en/en-croissant/package.nix      | 13 +++++---
 pkgs/by-name/en/entangle/package.nix          |  7 ++--
 pkgs/by-name/ep/epiphany/package.nix          | 19 +++++++----
 .../eu/euro-office-desktopeditors/package.nix |  7 ++--
 pkgs/by-name/ev/evolution/package.nix         |  7 ++--
 pkgs/by-name/ex/exercise-timer/package.nix    | 10 +++---
 pkgs/by-name/fa/faad2/package.nix             |  1 +
 pkgs/by-name/fl/flare-signal/package.nix      | 13 +++++---
 .../fl/flet-client-flutter/package.nix        | 13 +++++---
 pkgs/by-name/fo/footage/package.nix           |  4 +--
 pkgs/by-name/ga/gajim/package.nix             |  4 +++
 pkgs/by-name/ge/gelly/package.nix             | 19 +++++++----
 pkgs/by-name/gh/ghostty/package.nix           | 10 +++---
 .../by-name/gl/glide-media-player/package.nix | 13 +++++---
 .../by-name/gm/gmrender-resurrect/package.nix |  6 ++++
 pkgs/by-name/gn/gnome-contacts/package.nix    | 10 +++---
 .../gn/gnome-control-center/package.nix       |  7 ++--
 pkgs/by-name/gn/gnome-decoder/package.nix     | 18 +++++++----
 pkgs/by-name/gn/gnome-frog/package.nix        |  4 +--
 pkgs/by-name/gn/gnome-inform7/package.nix     | 13 +++++---
 pkgs/by-name/gn/gnome-keysign/package.nix     | 13 +++++---
 .../gn/gnome-network-displays/package.nix     | 20 ++++++++----
 pkgs/by-name/gn/gnome-podcasts/package.nix    | 13 +++++---
 pkgs/by-name/gn/gnome-pomodoro/package.nix    | 10 +++---
 pkgs/by-name/gn/gnome-robots/package.nix      | 10 +++---
 pkgs/by-name/gn/gnome-shell/package.nix       | 10 +++---
 pkgs/by-name/gn/gnome-software/package.nix    |  7 ++--
 pkgs/by-name/gn/gnome-solanum/package.nix     | 10 +++---
 pkgs/by-name/go/googleearth-pro/package.nix   |  7 ++--
 pkgs/by-name/gr/grilo-plugins/package.nix     |  4 +--
 pkgs/by-name/gs/gspeech/package.nix           | 10 +++---
 pkgs/by-name/gs/gst-thumbnailers/package.nix  | 13 +++++---
 pkgs/by-name/gt/gthumb/package.nix            | 16 ++++++----
 pkgs/by-name/gt/gtk4/package.nix              |  7 ++--
 pkgs/by-name/gt/gtkd/package.nix              |  3 ++
 pkgs/by-name/gu/gupnp-dlna/package.nix        |  4 +--
 pkgs/by-name/ha/handbrake/package.nix         | 16 ++++++----
 pkgs/by-name/ho/hotdoc/package.nix            |  2 ++
 pkgs/by-name/ia/iagno/package.nix             | 10 +++---
 pkgs/by-name/id/identity/package.nix          | 16 ++++++----
 pkgs/by-name/id/idescriptor/package.nix       |  4 +--
 pkgs/by-name/il/iloader/package.nix           |  7 ++--
 pkgs/by-name/in/inkycap/package.nix           | 13 +++++---
 pkgs/by-name/ip/ipu6-camera-hal/package.nix   |  7 ++--
 pkgs/by-name/ip/ipu7x-camera-hal/package.nix  |  7 ++--
 pkgs/by-name/ja/jamesdsp/package.nix          | 10 +++---
 pkgs/by-name/ka/kaidan/package.nix            | 13 +++++---
 pkgs/by-name/ka/kazam/package.nix             | 10 +++---
 pkgs/by-name/ka/kazumi/package.nix            | 16 ++++++----
 pkgs/by-name/ke/kelivo/package.nix            |  7 ++--
 pkgs/by-name/ko/kodelife/package.nix          |  7 ++--
 pkgs/by-name/ko/kooha/package.nix             | 13 +++++---
 pkgs/by-name/li/libcamera/package.nix         |  7 ++--
 pkgs/by-name/li/libde265/package.nix          |  1 +
 pkgs/by-name/li/libdmapsharing/package.nix    |  7 ++--
 pkgs/by-name/li/libextractor/package.nix      |  5 ++-
 pkgs/by-name/li/libnice/package.nix           |  7 ++--
 pkgs/by-name/li/libsndfile/package.nix        |  1 +
 pkgs/by-name/li/libvpx/package.nix            |  1 +
 pkgs/by-name/li/livi/package.nix              | 13 +++++---
 pkgs/by-name/lo/lookout/package.nix           | 16 ++++++----
 pkgs/by-name/ls/lsp-plugins/package.nix       |  7 ++--
 pkgs/by-name/me/mediaharbor/package.nix       | 13 +++++---
 pkgs/by-name/me/metronome/package.nix         | 10 +++---
 pkgs/by-name/mi/miraclecast/package.nix       | 18 +++++++----
 pkgs/by-name/mk/mkchromecast/package.nix      |  4 +--
 pkgs/by-name/mo/monado/package.nix            |  7 ++--
 pkgs/by-name/mo/mousai/package.nix            | 13 +++++---
 pkgs/by-name/mu/museeks/package.nix           | 13 +++++---
 .../mu/music-assistant-desktop/package.nix    | 10 +++---
 pkgs/by-name/mu/musicus/package.nix           | 13 +++++---
 pkgs/by-name/na/nautilus/package.nix          |  4 +--
 pkgs/by-name/nh/nheko/package.nix             | 13 +++++---
 pkgs/by-name/ni/nice-dcv-client/package.nix   |  8 ++---
 pkgs/by-name/no/nocturne/package.nix          | 13 +++++---
 pkgs/by-name/nx/nxwitness-client/package.nix  |  7 ++--
 pkgs/by-name/ny/nyxt/package.nix              | 19 +++++++----
 .../on/onlyoffice-desktopeditors/package.nix  |  7 ++--
 pkgs/by-name/or/orc/package.nix               |  4 +++
 pkgs/by-name/or/orca-slicer/package.nix       | 13 +++++---
 pkgs/by-name/or/orca/package.nix              | 10 +++---
 pkgs/by-name/pa/parlatype/package.nix         | 19 +++++++----
 pkgs/by-name/pa/parole/package.nix            | 13 +++++---
 pkgs/by-name/pa/pawn-appetit/package.nix      | 13 +++++---
 pkgs/by-name/pd/pdfpc/package.nix             |  4 +++
 pkgs/by-name/pe/peek/package.nix              | 10 +++---
 pkgs/by-name/pi/picard/package.nix            | 13 +++++---
 pkgs/by-name/pi/pied/package.nix              | 10 +++---
 pkgs/by-name/pi/pipeline/package.nix          | 19 +++++++----
 pkgs/by-name/pi/pipewire/package.nix          |  7 ++--
 pkgs/by-name/pi/pix/package.nix               | 16 ++++++----
 pkgs/by-name/pl/planify/package.nix           |  7 ++--
 pkgs/by-name/po/pocketsphinx/package.nix      |  4 +--
 pkgs/by-name/po/pomodoro-gtk/package.nix      |  4 +--
 pkgs/by-name/pr/pragha/package.nix            |  4 +--
 pkgs/by-name/pr/project-graph/package.nix     |  7 ++--
 pkgs/by-name/ps/psi-plus/package.nix          |  7 ++--
 pkgs/by-name/pu/pulseaudio/package.nix        |  4 +++
 .../pu/pulseeffects-legacy/package.nix        | 13 +++++---
 pkgs/by-name/py/pychess/package.nix           |  4 +--
 pkgs/by-name/py/pympress/package.nix          | 19 +++++++----
 pkgs/by-name/qu/quantframe/package.nix        | 10 +++---
 .../ra/rapid-photo-downloader/package.nix     | 15 +++++----
 pkgs/by-name/re/reco/package.nix              | 13 +++++---
 pkgs/by-name/re/regreet/package.nix           | 10 +++---
 pkgs/by-name/re/retrofe/package.nix           |  4 +--
 pkgs/by-name/rh/rhythmbox/package.nix         | 14 ++++----
 pkgs/by-name/rn/rnote/package.nix             |  4 +--
 pkgs/by-name/rp/rpiplay/package.nix           | 16 ++++++----
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  7 ++--
 pkgs/by-name/ru/rustdesk/package.nix          |  7 ++--
 pkgs/by-name/sa/saber/package.nix             |  7 ++--
 pkgs/by-name/sa/sayonara/package.nix          |  4 +--
 pkgs/by-name/se/servo/package.nix             | 16 ++++++----
 pkgs/by-name/sh/shotwell/package.nix          | 13 +++++---
 pkgs/by-name/sh/showtime/package.nix          | 22 ++++++++-----
 pkgs/by-name/sn/snapshot/package.nix          | 18 +++++++----
 pkgs/by-name/so/sone/package.nix              | 16 ++++++----
 pkgs/by-name/so/sound-juicer/package.nix      | 16 ++++++----
 pkgs/by-name/so/soundconverter/package.nix    | 16 ++++++----
 pkgs/by-name/sp/spacedrive/package.nix        | 13 +++++---
 pkgs/by-name/sp/spice-glib/package.nix        |  7 ++--
 pkgs/by-name/sp/spice/package.nix             |  5 +--
 pkgs/by-name/sp/spot/package.nix              |  7 ++--
 pkgs/by-name/sp/spotify-player/package.nix    | 13 +++++---
 pkgs/by-name/st/stamp/package.nix             |  4 +--
 pkgs/by-name/st/sticky-notes/package.nix      | 10 +++---
 pkgs/by-name/su/subtitleeditor/package.nix    | 22 ++++++++-----
 pkgs/by-name/su/sushi/package.nix             | 16 ++++++----
 pkgs/by-name/te/televido/package.nix          | 13 +++++---
 pkgs/by-name/te/termusic/package.nix          |  4 +--
 pkgs/by-name/ti/tiscamera/package.nix         | 16 ++++++----
 pkgs/by-name/to/tonearm/package.nix           | 13 +++++---
 pkgs/by-name/to/totem/package.nix             | 21 +++++++-----
 pkgs/by-name/tu/tumbler/package.nix           |  4 +--
 pkgs/by-name/tu/tuner/package.nix             | 16 ++++++----
 pkgs/by-name/un/unsloth-desktop/package.nix   | 13 +++++---
 pkgs/by-name/us/usbkvm/package.nix            | 10 +++---
 pkgs/by-name/ux/uxplay/package.nix            | 19 +++++++----
 pkgs/by-name/v4/v4l2-relayd/package.nix       |  7 ++--
 pkgs/by-name/va/valent/package.nix            |  7 ++--
 pkgs/by-name/va/valuta/package.nix            |  4 +--
 pkgs/by-name/vi/viber/package.nix             | 13 +++++---
 pkgs/by-name/vi/video-trimmer/package.nix     | 13 +++++---
 pkgs/by-name/vi/virt-viewer/package.nix       |  7 ++--
 pkgs/by-name/vo/vokoscreen-ng/package.nix     | 16 ++++++----
 pkgs/by-name/wa/warp/package.nix              |  4 +--
 pkgs/by-name/wa/wayfarer/package.nix          | 13 +++++---
 pkgs/by-name/we/webcamoid/package.nix         |  7 ++--
 pkgs/by-name/we/webkitgtk_6_0/package.nix     |  7 ++--
 pkgs/by-name/we/weston/package.nix            |  7 ++--
 pkgs/by-name/we/weylus/package.nix            |  7 ++--
 pkgs/by-name/wi/windterm/package.nix          |  4 +--
 pkgs/by-name/wo/workrave/package.nix          | 10 +++---
 pkgs/by-name/wx/wxwidgets_3_1/package.nix     |  7 ++--
 pkgs/by-name/wx/wxwidgets_3_2/package.nix     |  7 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix     |  7 ++--
 .../xd/xdg-desktop-portal-cosmic/package.nix  |  4 +--
 .../by-name/xd/xdg-desktop-portal/package.nix | 10 +++---
 pkgs/by-name/xf/xfburn/package.nix            |  7 ++--
 pkgs/desktops/enlightenment/efl/default.nix   | 13 +++++---
 pkgs/desktops/enlightenment/rage/default.nix  | 16 ++++++----
 .../lomiri/services/mediascanner2/default.nix |  4 +--
 .../apps/elementary-camera/default.nix        | 19 +++++++----
 .../apps/elementary-videos/default.nix        | 22 ++++++++-----
 .../cuda-modules/packages/nsight_compute.nix  |  7 ++--
 .../cuda-modules/packages/nsight_systems.nix  | 10 +++---
 .../gstreamer/icamerasrc/default.nix          | 12 ++++---
 .../libraries/nvidia-vaapi-driver/default.nix |  7 ++--
 pkgs/development/libraries/opencv/4.x.nix     | 10 ++++--
 pkgs/development/libraries/qt-6/default.nix   |  5 +++
 .../python-modules/gst-python/default.nix     | 15 +++++----
 .../python-modules/wxpython/4.2.nix           |  7 ++--
 .../python-modules/wxpython/4.3.nix           |  7 ++--
 pkgs/development/web/playwright/webkit.nix    | 10 +++---
 pkgs/kde/gear/kamoso/default.nix              | 10 +++---
 .../package-management/packagekit/default.nix |  7 ++--
 223 files changed, 1412 insertions(+), 909 deletions(-)

diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index fbde47cb85c3..c42366515927 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -9,7 +9,8 @@
   # Dynamic Libraries
   curl,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libGL,
   libx11,
   libxext,
@@ -57,8 +58,8 @@ stdenv.mkDerivation {
   buildInputs = [
     curl
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libGL
     libx11
     libxext
diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index fe228d20af6c..72b1f51aafa6 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -30,7 +30,7 @@
   modemmanager,
   gobject-introspection,
   appstream,
-  gst_all_1,
+  gst-plugins-base,
 }:
 
 let
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
     libyaml
     mobile-broadband-provider-info
     modemmanager
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/al/alarm-clock-applet/package.nix b/pkgs/by-name/al/alarm-clock-applet/package.nix
index 325da1c7b54f..ad6a34d10b6f 100644
--- a/pkgs/by-name/al/alarm-clock-applet/package.nix
+++ b/pkgs/by-name/al/alarm-clock-applet/package.nix
@@ -6,7 +6,8 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libnotify,
   libayatana-appindicator,
 }:
@@ -40,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libnotify
     libayatana-appindicator
   ];
diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index 404fb22e4bc2..5796997cb2bb 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -11,7 +11,9 @@
   fontconfig,
   freetype,
   glib,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libGL,
   libinput,
   libpulseaudio,
@@ -51,9 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     glib
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
+    gst-plugins-base
     libGL
     libinput
     libpulseaudio
diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index e51d6f36e041..e8f07f4e3ab2 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -9,7 +9,8 @@
   gtk3,
   xdg-user-dirs,
   keybinder3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libgbm,
   lz4,
   vulkan-loader,
@@ -51,8 +52,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     gtk3
     keybinder3
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libgbm
     lz4
     vulkan-loader
diff --git a/pkgs/by-name/as/ashpd-demo/package.nix b/pkgs/by-name/as/ashpd-demo/package.nix
index d4db568701ff..ba00bd3e2b1b 100644
--- a/pkgs/by-name/as/ashpd-demo/package.nix
+++ b/pkgs/by-name/as/ashpd-demo/package.nix
@@ -10,7 +10,8 @@
   pkg-config,
   glib,
   libshumate,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk4,
   libadwaita,
   pipewire,
@@ -54,8 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk4
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libadwaita
     pipewire
     wayland
diff --git a/pkgs/by-name/au/audio-sharing/package.nix b/pkgs/by-name/au/audio-sharing/package.nix
index e7ad08950c18..8b1522e6534d 100644
--- a/pkgs/by-name/au/audio-sharing/package.nix
+++ b/pkgs/by-name/au/audio-sharing/package.nix
@@ -6,7 +6,10 @@
   fetchFromGitLab,
   git,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-rtsp-server,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   lib,
   libadwaita,
@@ -55,10 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good # pulsesrc
-    gst_all_1.gst-rtsp-server
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-good # pulsesrc
+    gst-rtsp-server
+    gstreamer
     gtk4
     libadwaita
     dbus
diff --git a/pkgs/by-name/au/authenticator/package.nix b/pkgs/by-name/au/authenticator/package.nix
index d17ae0756f47..31ce36a9fc09 100644
--- a/pkgs/by-name/au/authenticator/package.nix
+++ b/pkgs/by-name/au/authenticator/package.nix
@@ -13,7 +13,11 @@
   wrapGAppsHook4,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   openssl,
@@ -59,11 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gdk-pixbuf
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-bad.override { enableZbar = true; })
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-rs
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-bad.override { enableZbar = true; })
+    gst-plugins-good
+    gst-plugins-rs
     gtk4
     libadwaita
     openssl
@@ -76,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       # vp8enc preset
-      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
     )
   '';
 
diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 83bd5fcbc75b..eba6c065aceb 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -21,7 +21,10 @@
   glib,
   glib-networking,
   gmp,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtest,
   gtk3,
   hicolor-icon-theme,
@@ -100,10 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gmp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
     gtk3
     hicolor-icon-theme
     libpng
diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index a4c0557dda54..efed8347ddd9 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -8,7 +8,7 @@
   ffmpeg,
   glib,
   gsm,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dre_DIR=${libre}/include/re"
     "-DGL_INCLUDE_DIRS=${lib.getDev glib}/include/glib-2.0"
     "-DGLIB_INCLUDE_DIRS=${glib.out}/lib/glib-2.0/include"
-    "-DGST_INCLUDE_DIRS=${lib.getDev gst_all_1.gstreamer}/include/gstreamer-1.0"
+    "-DGST_INCLUDE_DIRS=${lib.getDev gstreamer}/include/gstreamer-1.0"
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/be/beamerpresenter/package.nix b/pkgs/by-name/be/beamerpresenter/package.nix
index 365984034f72..a336298c81c7 100644
--- a/pkgs/by-name/be/beamerpresenter/package.nix
+++ b/pkgs/by-name/be/beamerpresenter/package.nix
@@ -5,7 +5,9 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   zlib,
   qt6,
   qt6Packages,
@@ -42,9 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
 
   buildInputs = [
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
     zlib
     qt6.qtbase
     qt6.qtsvg
diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
index 86b46bd50696..2507fddee422 100644
--- a/pkgs/by-name/bl/blanket/package.nix
+++ b/pkgs/by-name/bl/blanket/package.nix
@@ -12,7 +12,10 @@
   gtk4,
   libadwaita,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   nix-update-script,
 }:
 
@@ -41,10 +44,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     glib
     gtk4
     libadwaita
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   propagatedBuildInputs = with python3Packages; [ pygobject3 ];
diff --git a/pkgs/by-name/br/brasero-unwrapped/package.nix b/pkgs/by-name/br/brasero-unwrapped/package.nix
index c3de9670b44a..e34092b9aec9 100644
--- a/pkgs/by-name/br/brasero-unwrapped/package.nix
+++ b/pkgs/by-name/br/brasero-unwrapped/package.nix
@@ -5,7 +5,12 @@
   pkg-config,
   gtk3,
   itstool,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libxml2,
   libnotify,
   libcanberra-gtk3,
@@ -51,12 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
     libburn
     libisofs
     hicolor-icon-theme
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
   ];
 
   # brasero checks that the applications it uses aren't symlinks, but this
diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
index 356f8e607eb4..ca38bbae505e 100644
--- a/pkgs/by-name/br/brickstore/package.nix
+++ b/pkgs/by-name/br/brickstore/package.nix
@@ -4,7 +4,12 @@
   qt6,
   qt6Packages,
   fetchFromGitHub,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   cmake,
   libglvnd,
   onetbb,
@@ -53,12 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${
         lib.makeLibraryPath [
-          gst_all_1.gstreamer
-          gst_all_1.gst-plugins-base
-          gst_all_1.gst-plugins-good
-          gst_all_1.gst-plugins-bad
-          gst_all_1.gst-plugins-ugly
-          gst_all_1.gst-libav
+          gstreamer
+          gst-plugins-base
+          gst-plugins-good
+          gst-plugins-bad
+          gst-plugins-ugly
+          gst-libav
         ]
       }
     ''
diff --git a/pkgs/by-name/bu/bubblemail/package.nix b/pkgs/by-name/bu/bubblemail/package.nix
index f6d948997644..dea6edf23eee 100644
--- a/pkgs/by-name/bu/bubblemail/package.nix
+++ b/pkgs/by-name/bu/bubblemail/package.nix
@@ -6,7 +6,10 @@
   python3Packages,
   gdk-pixbuf,
   libnotify,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libsecret,
   wrapGAppsHook3,
   gsettings-desktop-schemas,
@@ -35,10 +38,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gdk-pixbuf
     glib
     libnotify
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     libsecret
     gnome-online-accounts
     folks
diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 3ff07ac6650b..7d4a4e15e05b 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -17,7 +17,7 @@
   glib-networking,
   glibc,
   gnome,
-  gst_all_1,
+  gstreamer,
   gnome-desktop,
   gnome-settings-daemon,
   gnome-tecla,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     gnome-desktop
     gnome-tecla
-    gst_all_1.gstreamer
+    gstreamer
     gnome-settings-daemon
     gsettings-desktop-schemas
     gsound
diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 4296bd46504a..7694fd716210 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -11,7 +11,8 @@
   gnome-desktop,
   gnome-settings-daemon,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk-doc,
   gtk3,
   gtk-layer-shell,
@@ -90,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gnome-desktop
     gnome-settings-daemon
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     gtk3
     gtk-layer-shell
     libcanberra-gtk3
diff --git a/pkgs/by-name/bu/buzztrax/package.nix b/pkgs/by-name/bu/buzztrax/package.nix
index e028a0e9b3b9..810bd214dadb 100644
--- a/pkgs/by-name/bu/buzztrax/package.nix
+++ b/pkgs/by-name/bu/buzztrax/package.nix
@@ -11,7 +11,11 @@
   wrapGAppsHook3,
   yelp-tools,
   clutter-gtk,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   glib,
   gtk3,
   libgsf,
@@ -48,17 +52,17 @@ stdenv.mkDerivation {
 
   buildInputs = [
     clutter-gtk
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     glib
     gtk3
     libgsf
     libxml2
     # optional packages
     fluidsynth
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-bad
+    gst-plugins-ugly
     orc
   ];
 
diff --git a/pkgs/by-name/ca/caja-extensions/package.nix b/pkgs/by-name/ca/caja-extensions/package.nix
index 1f1b13e5f8d8..8793ab84a61e 100644
--- a/pkgs/by-name/ca/caja-extensions/package.nix
+++ b/pkgs/by-name/ca/caja-extensions/package.nix
@@ -6,7 +6,9 @@
   gettext,
   caja,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk3,
   gupnp_1_6,
   imagemagick,
@@ -33,9 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     caja
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     gtk3
     gupnp_1_6
     imagemagick
diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index 0f3fe64f91f7..1810cb75bf46 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -31,7 +31,11 @@
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   docutils,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   shared-mime-info,
   sofia_sip,
   writeShellScriptBin,
@@ -78,11 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
     folks
     gom
     gsound
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
     feedbackd
     callaudiod
     gtk4
diff --git a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
index eab075081b9a..225b522a1a06 100644
--- a/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
+++ b/pkgs/by-name/ca/cargo-tauri/gst-plugin.nix
@@ -3,7 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,8 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
index 2f3a85ca628a..9077484077da 100644
--- a/pkgs/by-name/ca/cassette/package.nix
+++ b/pkgs/by-name/ca/cassette/package.nix
@@ -10,7 +10,10 @@
   vala,
   wrapGAppsHook4,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   json-glib,
   libadwaita,
@@ -45,10 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib-networking
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk4
     json-glib
     libadwaita
diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
index 409572deb6a7..0ff7382cd4bb 100644
--- a/pkgs/by-name/ca/cavalcade/package.nix
+++ b/pkgs/by-name/ca/cavalcade/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   gtk3,
   cava,
-  gst_all_1,
+  gstreamer,
   gobject-introspection,
   wrapGAppsHook3,
   copyDesktopItems,
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     wrapGAppsHook3
     copyDesktopItems
     gobject-introspection
-    gst_all_1.gstreamer
+    gstreamer
   ];
 
   buildInputs = [ gtk3 ];
diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
index 6e55cee0ad52..216d5e6be3fa 100644
--- a/pkgs/by-name/ca/cavasik/package.nix
+++ b/pkgs/by-name/ca/cavasik/package.nix
@@ -3,7 +3,7 @@
   desktop-file-utils,
   fetchFromGitHub,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
   gtk4,
   lib,
   libadwaita,
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
+    gstreamer
     gtk4
     libadwaita
   ];
diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
index 44501db47199..d6a3e5d9ac8e 100644
--- a/pkgs/by-name/ch/chatty/package.nix
+++ b/pkgs/by-name/ch/chatty/package.nix
@@ -17,7 +17,7 @@
   gspell,
   gtk4,
   gtksourceview5,
-  gst_all_1,
+  gstreamer,
   libcmatrix,
   libadwaita,
   libphonenumber,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     gspell
     gtk4
     gtksourceview5
-    gst_all_1.gstreamer
+    gstreamer
     libcmatrix
     libadwaita
     libphonenumber
diff --git a/pkgs/by-name/ch/cheese/package.nix b/pkgs/by-name/ch/cheese/package.nix
index fa7535f31756..04f3506666f0 100644
--- a/pkgs/by-name/ch/cheese/package.nix
+++ b/pkgs/by-name/ch/cheese/package.nix
@@ -11,7 +11,10 @@
   glib,
   clutter-gtk,
   clutter-gst,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   itstool,
   vala,
   docbook_xml_dtd_43,
@@ -70,9 +73,9 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     gnome-desktop
     gnome-video-effects
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
     gtk3
     libcanberra-gtk3
     librsvg
@@ -83,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     clutter-gtk
     gdk-pixbuf
     glib
-    gst_all_1.gstreamer
+    gstreamer
   ];
 
   preFixup = ''
@@ -91,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Effects
       --prefix XDG_DATA_DIRS : "${gnome-video-effects}/share"
       # vp8enc preset
-      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
       # Thumbnailers
       --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
       --prefix XDG_DATA_DIRS : "${totem}/share"
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index ded5937f3f62..1e221898f144 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -51,7 +51,7 @@
   libnma,
   meson,
   ninja,
-  gst_all_1,
+  gstreamer,
   perl,
 }:
 
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     pythonEnv
     libxml2
     libgnomekbd
-    gst_all_1.gstreamer
+    gstreamer
 
     # bindings
     cairo
diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 430a0fa02492..38e72b210bd4 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -12,7 +12,12 @@
   openssl,
   glib-networking,
   webkitgtk_4_1,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   jq,
   moreutils,
   nix-update-script,
@@ -76,12 +81,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib-networking
     openssl
     webkitgtk_4_1
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
   ];
 
   buildNoDefaultFeatures = true;
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 62bce3387729..b5eb214576d8 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -18,7 +18,12 @@
   gdk-pixbuf,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   harfbuzzFull,
   heimdal,
@@ -79,12 +84,12 @@
 
 let
   gstPackages = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   gstPluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPackages;
diff --git a/pkgs/by-name/cl/clapper-enhancers/package.nix b/pkgs/by-name/cl/clapper-enhancers/package.nix
index 3a3feb421334..338ff9d3510d 100644
--- a/pkgs/by-name/cl/clapper-enhancers/package.nix
+++ b/pkgs/by-name/cl/clapper-enhancers/package.nix
@@ -13,7 +13,11 @@
   sqlite,
   glib,
   clapper-unwrapped,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   python3Packages,
 }:
 
@@ -45,11 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite # for feature "recall"
     glib
     clapper-unwrapped
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   pythonPath = with python3Packages; [
diff --git a/pkgs/by-name/cl/clapper-unwrapped/package.nix b/pkgs/by-name/cl/clapper-unwrapped/package.nix
index 5e10fd2d4077..8988626658ad 100644
--- a/pkgs/by-name/cl/clapper-unwrapped/package.nix
+++ b/pkgs/by-name/cl/clapper-unwrapped/package.nix
@@ -9,7 +9,11 @@
   shared-mime-info,
   meson,
   gtk4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libGL,
   libadwaita,
   libsoup_3,
@@ -51,11 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
     glib-networking # for TLS support
     gtk4
     libGL
diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index a1c112ff0339..7d16727092ed 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -6,7 +6,7 @@
   cmake,
   chromaprint,
   gettext,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -82,9 +82,9 @@ stdenv.mkDerivation (finalAttrs: {
     fftw
     gettext
     glew
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gstreamer
     gvfs
     libsForQt5.liblastfm
     libpulseaudio
diff --git a/pkgs/by-name/cl/clutter-gst/package.nix b/pkgs/by-name/cl/clutter-gst/package.nix
index c9329b10f4d0..e082d7b10971 100644
--- a/pkgs/by-name/cl/clutter-gst/package.nix
+++ b/pkgs/by-name/cl/clutter-gst/package.nix
@@ -11,7 +11,8 @@
   gnome,
   gdk-pixbuf,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,8 +51,8 @@ stdenv.mkDerivation rec {
     glib
     cogl
     gdk-pixbuf
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   postBuild = "rm -rf $out/share/gtk-doc";
diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 4f0681192a14..38fa79d2d38d 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -4,7 +4,9 @@
   blueprint-compiler,
   desktop-file-utils,
   fetchFromGitHub,
-  gst_all_1,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
   gobject-introspection,
   libadwaita,
   libportal-gtk4,
@@ -40,11 +42,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     # Requires v4l2src
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+    (gst-plugins-good.override { gtkSupport = true; })
     # gtk4paintablesink
-    gst_all_1.gst-plugins-rs
+    gst-plugins-rs
     libadwaita
     libportal-gtk4
     networkmanager
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 90a2533e780b..072cb6e08154 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -11,7 +11,9 @@
   clang,
   cmake,
   gitMinimal,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libcap,
   libclang,
   libopus,
@@ -41,9 +43,9 @@ let
   supportsVoice =
     stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu);
   voiceRuntimeRoots = [
-    (lib.getLib gst_all_1.gstreamer)
-    (lib.getLib gst_all_1.gst-plugins-base)
-    (lib.getLib gst_all_1.gst-plugins-good)
+    (lib.getLib gstreamer)
+    (lib.getLib gst-plugins-base)
+    (lib.getLib gst-plugins-good)
   ];
   # Voice loads a fixed package-relative runtime, ignoring GStreamer discovery.
   voiceRuntime =
@@ -58,16 +60,16 @@ let
     in
     linkFarm "codex-voice-runtime" [
       {
-        path = "${lib.getLib gst_all_1.gstreamer}/lib/libgstreamer-1.0.${coreSuffix}";
+        path = "${lib.getLib gstreamer}/lib/libgstreamer-1.0.${coreSuffix}";
         name = "lib/libgstreamer-1.0.${coreSuffix}";
       }
-      (plugin gst_all_1.gstreamer "coreelements")
-      (plugin gst_all_1.gst-plugins-base "app")
-      (plugin gst_all_1.gst-plugins-base "audioconvert")
-      (plugin gst_all_1.gst-plugins-base "audioresample")
-      (plugin gst_all_1.gst-plugins-base "opus")
-      (plugin gst_all_1.gst-plugins-good "rtp")
-      (plugin gst_all_1.gst-plugins-good "rtpmanager")
+      (plugin gstreamer "coreelements")
+      (plugin gst-plugins-base "app")
+      (plugin gst-plugins-base "audioconvert")
+      (plugin gst-plugins-base "audioresample")
+      (plugin gst-plugins-base "opus")
+      (plugin gst-plugins-good "rtp")
+      (plugin gst-plugins-good "rtpmanager")
     ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -176,9 +178,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ]
   ++ lib.optionals supportsVoice [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     libopus
   ]
   ++ lib.optionals (supportsVoice && stdenv.hostPlatform.isLinux) [
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index 95421d038559..397bd33b4e0d 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -22,7 +22,8 @@
   automake,
   autoconf,
   gstreamerSupport ? false,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   harfbuzz,
 }:
 
@@ -96,8 +97,8 @@ stdenv.mkDerivation rec {
     libxdamage
   ]
   ++ lib.optionals gstreamerSupport [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   buildInputs = lib.optionals pangoSupport [
diff --git a/pkgs/by-name/co/convey/package.nix b/pkgs/by-name/co/convey/package.nix
index fd018e275da2..cc34b019c93a 100644
--- a/pkgs/by-name/co/convey/package.nix
+++ b/pkgs/by-name/co/convey/package.nix
@@ -46,7 +46,8 @@
   gcr_4,
   libspelling,
   libadwaita,
-  gst_all_1,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -90,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     gsound
     gspell
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-base
     gtk4
     ibus
     icu
diff --git a/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix b/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
index b77a18a22dbd..e378256ce0ab 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-mare-player/package.nix
@@ -10,7 +10,11 @@
   dbus,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   nix-update-script,
 }:
 
@@ -52,11 +56,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     glib
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
   ];
 
   dontUseJustBuild = true;
diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 7cb14e90b067..892ff89f55a2 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -13,7 +13,10 @@
   alsa-lib,
   ffmpeg,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libglvnd,
   libgbm,
   nix-update-script,
@@ -50,10 +53,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     ffmpeg
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     libgbm
     libglvnd
   ];
diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index 25bed309522d..31c981c8cadf 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -13,7 +13,12 @@
   wrapGAppsHook4,
   libadwaita,
   libgee,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   sqlite,
   xxhash,
 }:
@@ -50,12 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
     libgee
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-plugins-rs
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-plugins-rs
     sqlite
     xxhash
   ];
diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 1411d8e1682f..39fed35d5033 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -41,7 +41,10 @@
   autoPatchelfHook,
   webkitgtk_4_1,
   libsoup_3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   # Use upstream's CEF runtime instead of WebKitGTK
   withCef ? false,
 }:
@@ -153,10 +156,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       [
         webkitgtk_4_1
         libsoup_3
-        gst_all_1.gstreamer
-        gst_all_1.gst-plugins-base
-        gst_all_1.gst-plugins-good
-        gst_all_1.gst-plugins-bad
+        gstreamer
+        gst-plugins-base
+        gst-plugins-good
+        gst-plugins-bad
       ]
   );
 
diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
index 3aa36bb076fe..c3abbe98e03c 100644
--- a/pkgs/by-name/de/decibels/package.nix
+++ b/pkgs/by-name/de/decibels/package.nix
@@ -6,7 +6,11 @@
   blueprint-compiler,
   desktop-file-utils,
   gjs,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libadwaita,
   meson,
   ninja,
@@ -37,11 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gjs
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base # for GstVideo
-    gst_all_1.gst-plugins-bad # for GstPlay
-    gst_all_1.gst-plugins-good # for scaletempo
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base # for GstVideo
+    gst-plugins-bad # for GstPlay
+    gst-plugins-good # for scaletempo
+    gst-libav
     libadwaita
   ];
 
diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
index 06ddc1f521f6..0070ae95ffef 100644
--- a/pkgs/by-name/de/deltachat-tauri/package.nix
+++ b/pkgs/by-name/de/deltachat-tauri/package.nix
@@ -4,7 +4,11 @@
   darwin,
   fetchFromGitHub,
   fetchPnpmDeps,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   lib,
   libayatana-appindicator,
   nodejs,
@@ -68,11 +72,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      gst_all_1.gst-libav
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-      gst_all_1.gst-plugins-bad
-      gst_all_1.gstreamer
+      gst-libav
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gstreamer
       libayatana-appindicator
       openssl
       webkitgtk_4_1
diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
index 0efa9746fe28..d1bf6f402de1 100644
--- a/pkgs/by-name/di/dialect/package.nix
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -11,7 +11,9 @@
   glib,
   gtk4,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libsoup_3,
   glib-networking,
   libadwaita,
@@ -46,9 +48,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   buildInputs = [
     gtk4
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     libsoup_3
     glib-networking
     libadwaita
diff --git a/pkgs/by-name/di/dissent/package.nix b/pkgs/by-name/di/dissent/package.nix
index 7d6efc31d8f4..7016f0d1573a 100644
--- a/pkgs/by-name/di/dissent/package.nix
+++ b/pkgs/by-name/di/dissent/package.nix
@@ -2,7 +2,11 @@
   buildGoModule,
   fetchFromGitHub,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   lib,
   libadwaita,
   libcanberra-gtk3,
@@ -32,11 +36,11 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     # Optional according to upstream but required for sound and video
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
     libadwaita
     libcanberra-gtk3
     sound-theme-freedesktop
diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
index b70bf0c500aa..a74bbbd12b6a 100644
--- a/pkgs/by-name/do/dorion/package.nix
+++ b/pkgs/by-name/do/dorion/package.nix
@@ -8,7 +8,11 @@
   makeBinaryWrapper,
   wrapGAppsHook4,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libsysprof-capture,
   libayatana-appindicator,
   nodejs,
@@ -91,11 +95,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1'
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-rs
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
+    gst-plugins-rs
     glib-networking
     libsysprof-capture
     libayatana-appindicator
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index f6e88e45cbb3..dca91663e79a 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -17,7 +17,10 @@
 
   openssl,
   webkitgtk_4_1,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   zstd,
 
   nix-update-script,
@@ -83,10 +86,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     webkitgtk_4_1
 
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   # vite resolves localhost during the frontend build
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index bc3bd580cc2d..4b8cf1eab1d0 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -18,7 +18,8 @@
   gexiv2_0_10,
   glib,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   lcms2,
   libdatrie,
@@ -90,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
     gexiv2_0_10
     glib
     lerc
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     gtk3
     lcms2
     libdatrie
diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 4961bce40968..7586d40ea6e2 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -29,7 +29,12 @@
   docutils,
   nettle,
   gdk-pixbuf,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   json-glib,
   libadwaita,
   libpwquality,
@@ -67,12 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gnome-desktop
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
     gtk4
     icu
     isocodes
diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 04709cff0eee..80eebb2aaedf 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -21,7 +21,8 @@
   glib,
   glibc,
   gsettings-desktop-schemas,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libdrm,
@@ -124,8 +125,8 @@ let
       gdk-pixbuf
       glib
       gsettings-desktop-schemas
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
+      gst-plugins-base
+      gstreamer
       gtk3
       libdrm
       libgbm
diff --git a/pkgs/by-name/ev/evolution/package.nix b/pkgs/by-name/ev/evolution/package.nix
index dc044755a25b..519ca0f55a79 100644
--- a/pkgs/by-name/ev/evolution/package.nix
+++ b/pkgs/by-name/ev/evolution/package.nix
@@ -37,7 +37,8 @@
   geocode-glib_2,
   cmark,
   bogofilter,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   procps,
   p11-kit,
   openldap,
@@ -81,8 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     gnome-desktop
     gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     gtk3
     gspell
     highlight
diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
index 08afdd270a82..7b11f63608ab 100644
--- a/pkgs/by-name/ex/exercise-timer/package.nix
+++ b/pkgs/by-name/ex/exercise-timer/package.nix
@@ -6,7 +6,9 @@
   desktop-file-utils,
   fetchFromGitLab,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   json-glib,
   libadwaita,
@@ -44,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     json-glib
     libadwaita
   ];
diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index e6b17601fe0a..c6c47d91641a 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -6,6 +6,7 @@
 
   # for passthru.tests
   gst_all_1,
+  gst-plugins-bad,
   mpd,
   ocamlPackages,
   vlc,
diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 530ea5bf6239..0c9af501ea9e 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -7,7 +7,10 @@
   ninja,
   perl,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   openssl,
   protobuf,
   libspelling,
@@ -70,10 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
 
     # To reproduce audio messages
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   meta = {
diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 7733ee43da04..acdba0c26dba 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -3,7 +3,10 @@
   fetchFromGitHub,
   pkg-config,
   flutter338,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libunwind,
   makeWrapper,
   mimalloc,
@@ -49,10 +52,10 @@ flutter338.buildFlutterApplication rec {
 
   buildInputs = [
     mpv-unwrapped
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-bad
+    gstreamer
     libunwind
     orc
     mimalloc
diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
index 673ae5566e99..b8b5952e210d 100644
--- a/pkgs/by-name/fo/footage/package.nix
+++ b/pkgs/by-name/fo/footage/package.nix
@@ -10,7 +10,7 @@
   desktop-file-utils,
   gettext,
   glib,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-rs,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ gst_all_1.gstreamer ]}"
+      --prefix PATH : "${lib.makeBinPath [ gstreamer ]}"
     )
   '';
 
diff --git a/pkgs/by-name/ga/gajim/package.nix b/pkgs/by-name/ga/gajim/package.nix
index 29ba04d1806a..a02a038a769d 100644
--- a/pkgs/by-name/ga/gajim/package.nix
+++ b/pkgs/by-name/ga/gajim/package.nix
@@ -17,6 +17,10 @@
   enableJingle ? true,
   farstream,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   libnice,
   enableSecrets ? true,
   libsecret,
diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
index a14f7454ff44..3983c89ac58e 100644
--- a/pkgs/by-name/ge/gelly/package.nix
+++ b/pkgs/by-name/ge/gelly/package.nix
@@ -7,7 +7,12 @@
   glib,
   wrapGAppsHook4,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   libseccomp,
@@ -41,12 +46,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     # Very important, so that gstreamer supports TLS
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-plugins-rs
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-plugins-rs
     gtk4
     libadwaita
     libseccomp
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 70a3fc20e7e7..69fddc88d7a9 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -10,7 +10,9 @@
   freetype,
   glib,
   glslang,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4-layer-shell,
   harfbuzz,
   libadwaita,
@@ -78,9 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
     libadwaita
     libx11
     gtk4-layer-shell
-    gst_all_1.gstreamer # Used for playing audio, e.g. audible bells
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-base
+    gstreamer # Used for playing audio, e.g. audible bells
+    gst-plugins-good
+    gst-plugins-base
 
     # OpenGL renderer
     glslang
diff --git a/pkgs/by-name/gl/glide-media-player/package.nix b/pkgs/by-name/gl/glide-media-player/package.nix
index 73576c51d564..ec9a14823d2d 100644
--- a/pkgs/by-name/gl/glide-media-player/package.nix
+++ b/pkgs/by-name/gl/glide-media-player/package.nix
@@ -12,7 +12,10 @@
   python3,
   libadwaita,
   graphene,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   glib-networking,
 }:
 
@@ -56,10 +59,10 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libadwaita
     graphene
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
     glib-networking
   ];
 
diff --git a/pkgs/by-name/gm/gmrender-resurrect/package.nix b/pkgs/by-name/gm/gmrender-resurrect/package.nix
index cff98c690b52..883a8cd4d9bc 100644
--- a/pkgs/by-name/gm/gmrender-resurrect/package.nix
+++ b/pkgs/by-name/gm/gmrender-resurrect/package.nix
@@ -6,6 +6,12 @@
   pkg-config,
   makeWrapper,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libupnp,
 }:
 
diff --git a/pkgs/by-name/gn/gnome-contacts/package.nix b/pkgs/by-name/gn/gnome-contacts/package.nix
index b38dee575b1d..f5b23e0d899b 100644
--- a/pkgs/by-name/gn/gnome-contacts/package.nix
+++ b/pkgs/by-name/gn/gnome-contacts/package.nix
@@ -27,7 +27,9 @@
   libglycin-gtk4,
   glycin-loaders,
   gsettings-desktop-schemas,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-base,
   pipewire,
 }:
 
@@ -55,9 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-rs # GTK4 sink & paintable
+    gstreamer
+    gst-plugins-base
+    gst-plugins-rs # GTK4 sink & paintable
     pipewire # pipewiresrc
     gtk4
     glib
diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 51dfb24785d1..bc105d06463a 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -29,7 +29,8 @@
   gnome,
   gsettings-desktop-schemas,
   gsound,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk3,
   gtk4,
   ibus,
@@ -157,8 +158,8 @@ stdenv.mkDerivation (finalAttrs: {
     udisks
     upower
     # For animations in Mouse panel.
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/gn/gnome-decoder/package.nix b/pkgs/by-name/gn/gnome-decoder/package.nix
index e231ff41a817..e0186857917b 100644
--- a/pkgs/by-name/gn/gnome-decoder/package.nix
+++ b/pkgs/by-name/gn/gnome-decoder/package.nix
@@ -14,7 +14,11 @@
   sqlite,
   openssl,
   pipewire,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   wrapGAppsHook4,
   appstream-glib,
   desktop-file-utils,
@@ -60,17 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     openssl
     pipewire
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-rs # for gtk4paintablesink
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
+    gst-plugins-rs # for gtk4paintablesink
   ];
 
   # Adds vp8enc preset for camera enablement
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
     )
   '';
 
diff --git a/pkgs/by-name/gn/gnome-frog/package.nix b/pkgs/by-name/gn/gnome-frog/package.nix
index 3ec0ef9257dc..b1a9ce5949a2 100644
--- a/pkgs/by-name/gn/gnome-frog/package.nix
+++ b/pkgs/by-name/gn/gnome-frog/package.nix
@@ -19,7 +19,7 @@
   librsvg,
   tesseract5,
   zbar,
-  gst_all_1,
+  gstreamer,
 }:
 
 let
@@ -73,7 +73,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     libportal
     zbar
     tesseract5
-    gst_all_1.gstreamer
+    gstreamer
   ];
 
   propagatedBuildInputs = with pythonPackages; [
diff --git a/pkgs/by-name/gn/gnome-inform7/package.nix b/pkgs/by-name/gn/gnome-inform7/package.nix
index 0c6ad70c2cc0..efeb1389cdb4 100644
--- a/pkgs/by-name/gn/gnome-inform7/package.nix
+++ b/pkgs/by-name/gn/gnome-inform7/package.nix
@@ -27,7 +27,10 @@
   goocanvas_2,
   libplist,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 # Neither gnome-inform7 nor its dependencies ratify and chimara have tagged releases in the GTK3 branch yet.
@@ -86,10 +89,10 @@ let
         gtk3
         vala
         gtk-doc
-        gst_all_1.gstreamer
-        gst_all_1.gst-plugins-base
-        gst_all_1.gst-plugins-good
-        gst_all_1.gst-plugins-bad
+        gstreamer
+        gst-plugins-base
+        gst-plugins-good
+        gst-plugins-bad
         glib
       ];
       preConfigure = ''
diff --git a/pkgs/by-name/gn/gnome-keysign/package.nix b/pkgs/by-name/gn/gnome-keysign/package.nix
index 4788899abe4e..ed08b0e3d244 100644
--- a/pkgs/by-name/gn/gnome-keysign/package.nix
+++ b/pkgs/by-name/gn/gnome-keysign/package.nix
@@ -7,7 +7,10 @@
   gobject-introspection,
   gtk3,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -44,10 +47,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # TODO: add avahi support
     gtk3
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    (gst_all_1.gst-plugins-bad.override { enableZbar = true; }) # for zbar plug-in
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    (gst-plugins-bad.override { enableZbar = true; }) # for zbar plug-in
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/gn/gnome-network-displays/package.nix b/pkgs/by-name/gn/gnome-network-displays/package.nix
index 0da97b37e2d9..e5499222cd7b 100644
--- a/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ b/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -13,6 +13,12 @@
   python3,
   # Not native
   gst_all_1,
+  gstreamer,
+  gst-rtsp-server,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gsettings-desktop-schemas,
   gtk4,
   avahi,
@@ -53,12 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     glib
     gsettings-desktop-schemas
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-rtsp-server
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-rtsp-server
     pipewire
     networkmanager
     json-glib
@@ -82,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     Hence, this is not necessarily an upstream issue, but could be something
     wrong with how our gst_all_1 depend on each other.
   */
-  env.CFLAGS = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
+  env.CFLAGS = "-I${gst-plugins-base.dev}/include/gstreamer-1.0";
 
   preConfigure = ''
     patchShebangs ./build-aux/meson/postinstall.py
diff --git a/pkgs/by-name/gn/gnome-podcasts/package.nix b/pkgs/by-name/gn/gnome-podcasts/package.nix
index 8db622714de6..2afd85a34ef2 100644
--- a/pkgs/by-name/gn/gnome-podcasts/package.nix
+++ b/pkgs/by-name/gn/gnome-podcasts/package.nix
@@ -18,7 +18,10 @@
   openssl,
   glib-networking,
   sqlite,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   wrapGAppsHook4,
   nix-update-script,
 }:
@@ -61,10 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     glib-networking
     sqlite
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
   ];
 
   # tests require network
diff --git a/pkgs/by-name/gn/gnome-pomodoro/package.nix b/pkgs/by-name/gn/gnome-pomodoro/package.nix
index 9ecc2e4d1e63..1396901fe481 100644
--- a/pkgs/by-name/gn/gnome-pomodoro/package.nix
+++ b/pkgs/by-name/gn/gnome-pomodoro/package.nix
@@ -9,7 +9,9 @@
   wrapGAppsHook3,
   desktop-file-utils,
   libcanberra,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   vala,
   gtk3,
   gom,
@@ -64,9 +66,9 @@ stdenv.mkDerivation rec {
     glib
     gom
     gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk3
     json-glib
     libcanberra
diff --git a/pkgs/by-name/gn/gnome-robots/package.nix b/pkgs/by-name/gn/gnome-robots/package.nix
index 0f00003fedd7..1930f706c5e9 100644
--- a/pkgs/by-name/gn/gnome-robots/package.nix
+++ b/pkgs/by-name/gn/gnome-robots/package.nix
@@ -11,7 +11,9 @@
   libadwaita,
   libglycin,
   libglycin-gtk4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   meson,
   ninja,
   pkg-config,
@@ -56,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin
     libglycin-gtk4
     # Sound playback, not checked at build time.
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index c7c76bbde594..5bbcebb60f4c 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -47,7 +47,9 @@
   systemdLibs,
   pipewire,
   libgudev,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   adwaita-icon-theme,
   glycin-loaders,
   gnome-bluetooth,
@@ -164,9 +166,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # recording
     pipewire
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
 
     # not declared at build time, but typelib is needed at runtime
     libgudev
diff --git a/pkgs/by-name/gn/gnome-software/package.nix b/pkgs/by-name/gn/gnome-software/package.nix
index 75ccce9aec17..1391c30d8d03 100644
--- a/pkgs/by-name/gn/gnome-software/package.nix
+++ b/pkgs/by-name/gn/gnome-software/package.nix
@@ -40,7 +40,8 @@
   gtk-doc,
   desktop-file-utils,
   libsysprof-capture,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
 }:
 
 let
@@ -101,8 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     malcontent
     libsysprof-capture
     # For video screenshots
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
   ]
   ++ lib.optionals withFwupd [ fwupd ];
 
diff --git a/pkgs/by-name/gn/gnome-solanum/package.nix b/pkgs/by-name/gn/gnome-solanum/package.nix
index a5561b944388..94de5bd238c7 100644
--- a/pkgs/by-name/gn/gnome-solanum/package.nix
+++ b/pkgs/by-name/gn/gnome-solanum/package.nix
@@ -16,7 +16,9 @@
   git,
   glib,
   gtk4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   libadwaita,
   nix-update-script,
 }:
@@ -61,9 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk4
     libadwaita
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
   ];
 
   passthru = {
diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
index f2cc60a9e9d7..2fb21b2f0bea 100644
--- a/pkgs/by-name/go/googleearth-pro/package.nix
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -20,7 +20,8 @@
   dpkg,
   libproxy,
   libxml2_13,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   dbus,
   makeWrapper,
 
@@ -60,8 +61,8 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libGL
     libGLU
     libsm
diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
index 5f12f4e8eb95..7d60da84feaf 100644
--- a/pkgs/by-name/gr/grilo-plugins/package.nix
+++ b/pkgs/by-name/gr/grilo-plugins/package.nix
@@ -21,7 +21,7 @@
   liboauth,
   libmediaart,
   grilo,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-base,
   gst-plugins-bad,
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
     libmediaart
     tinysparql
     dleyna
-    gst_all_1.gstreamer
+    gstreamer
   ];
 
   passthru = {
diff --git a/pkgs/by-name/gs/gspeech/package.nix b/pkgs/by-name/gs/gspeech/package.nix
index 38ee7d01a748..4bdab24fb4e4 100644
--- a/pkgs/by-name/gs/gspeech/package.nix
+++ b/pkgs/by-name/gs/gspeech/package.nix
@@ -13,7 +13,9 @@
   atk,
   libnotify,
   libappindicator,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   makeWrapper,
   picotts,
   sox,
@@ -40,9 +42,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gettext
     libnotify
     libappindicator
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     makeWrapper
   ];
 
diff --git a/pkgs/by-name/gs/gst-thumbnailers/package.nix b/pkgs/by-name/gs/gst-thumbnailers/package.nix
index cc3015ca39f3..d0f1971bd970 100644
--- a/pkgs/by-name/gs/gst-thumbnailers/package.nix
+++ b/pkgs/by-name/gs/gst-thumbnailers/package.nix
@@ -9,7 +9,10 @@
   cargo,
   rustc,
   wrapGAppsNoGuiHook,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   fontconfig,
   libglycin,
   glycin-loaders,
@@ -47,10 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
     fontconfig
     libglycin
     glycin-loaders
diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index 6afe699257fc..f5273bdb902b 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -11,7 +11,11 @@
   libjpeg,
   libtiff,
   libadwaita,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libraw,
   glib,
   gtk4,
@@ -55,11 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     exiv2
     glib
     gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-ugly
     gtk4
     lcms2
     libadwaita
diff --git a/pkgs/by-name/gt/gtk4/package.nix b/pkgs/by-name/gt/gtk4/package.nix
index 64c588032d5f..7893e2eb6e79 100644
--- a/pkgs/by-name/gt/gtk4/package.nix
+++ b/pkgs/by-name/gt/gtk4/package.nix
@@ -39,7 +39,8 @@
   libxml2,
   gnome,
   gsettings-desktop-schemas,
-  gst_all_1,
+  gst-plugins-base,
+  gst-plugins-bad,
   sassc,
   trackerSupport ? stdenv.hostPlatform.isLinux,
   tinysparql,
@@ -136,8 +137,8 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
   ]
   ++ [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-bad
     fribidi
     harfbuzz
     libice
diff --git a/pkgs/by-name/gt/gtkd/package.nix b/pkgs/by-name/gt/gtkd/package.nix
index cea854b2e38d..da57b294d2b6 100644
--- a/pkgs/by-name/gt/gtkd/package.nix
+++ b/pkgs/by-name/gt/gtkd/package.nix
@@ -8,6 +8,9 @@
   dcompiler ? ldc,
   gdk-pixbuf,
   gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   ldc,
   librsvg,
   glib,
diff --git a/pkgs/by-name/gu/gupnp-dlna/package.nix b/pkgs/by-name/gu/gupnp-dlna/package.nix
index 715430362dc5..a68242fe277f 100644
--- a/pkgs/by-name/gu/gupnp-dlna/package.nix
+++ b/pkgs/by-name/gu/gupnp-dlna/package.nix
@@ -11,7 +11,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_412,
   libxml2,
-  gst_all_1,
+  gst-plugins-base,
   gnome,
 }:
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxml2
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 3168578f6116..551b47d8a0f2 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -77,7 +77,11 @@
   gtk4,
   libappindicator,
   libnotify,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   dbus-glib,
   udev,
   libgudev,
@@ -302,11 +306,11 @@ let
     ++ optionals useGtk [
       dbus-glib
       glib
-      gst_all_1.gst-libav
-      gst_all_1.gst-plugins-bad
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-      gst_all_1.gstreamer
+      gst-libav
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gstreamer
       gtk4
       hicolor-icon-theme
       libappindicator
diff --git a/pkgs/by-name/ho/hotdoc/package.nix b/pkgs/by-name/ho/hotdoc/package.nix
index 26576ee89438..a90cc8440840 100644
--- a/pkgs/by-name/ho/hotdoc/package.nix
+++ b/pkgs/by-name/ho/hotdoc/package.nix
@@ -13,6 +13,8 @@
   libxml2,
   llvmPackages,
   gst_all_1,
+  gstreamer,
+  gst-plugins-base,
 }:
 
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/by-name/ia/iagno/package.nix b/pkgs/by-name/ia/iagno/package.nix
index 5d42e02585e9..d69dfece35f6 100644
--- a/pkgs/by-name/ia/iagno/package.nix
+++ b/pkgs/by-name/ia/iagno/package.nix
@@ -5,7 +5,9 @@
   desktop-file-utils,
   glycin-loaders,
   gnome,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   itstool,
   libadwaita,
@@ -44,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glycin-loaders
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     gtk4
     libadwaita
     libglycin
diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index b4b95c6ebedb..6c5abcd25f5e 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -9,7 +9,11 @@
   fetchFromGitLab,
   glib,
   glycin-loaders,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   lcms,
   libadwaita,
@@ -70,11 +74,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dav1d
     glycin-loaders
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk4
     lcms
     libadwaita
diff --git a/pkgs/by-name/id/idescriptor/package.nix b/pkgs/by-name/id/idescriptor/package.nix
index d3bbb63d122f..eb8b5ad8dc8f 100644
--- a/pkgs/by-name/id/idescriptor/package.nix
+++ b/pkgs/by-name/id/idescriptor/package.nix
@@ -11,7 +11,7 @@
   ffmpeg,
   fuse3,
   glib,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -29,7 +29,7 @@
 }:
 
 let
-  gstPluginsGoodQt6 = gst_all_1.gst-plugins-good.override {
+  gstPluginsGoodQt6 = gst-plugins-good.override {
     qt6Support = true;
   };
   gstPlugins = [
diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index c2981072f98b..e383a2f5cd6a 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -13,7 +13,8 @@
   aws-lc,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   openssl,
   pkg-config,
   webkitgtk_4_1,
@@ -98,8 +99,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     webkitgtk_4_1
     glib
     glib-networking
diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
index 2327c3f8f566..c5740e5b0bc4 100644
--- a/pkgs/by-name/in/inkycap/package.nix
+++ b/pkgs/by-name/in/inkycap/package.nix
@@ -6,7 +6,10 @@
   buildNpmPackage,
   cargo-tauri,
   glib-networking,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libayatana-appindicator,
   libsecret,
   perl,
@@ -55,10 +58,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     glib-networking
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-libav
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
+    gst-libav
     libayatana-appindicator
     libsecret
     webkitgtk_4_1
diff --git a/pkgs/by-name/ip/ipu6-camera-hal/package.nix b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
index b88c5f268d3c..78caf36be544 100644
--- a/pkgs/by-name/ip/ipu6-camera-hal/package.nix
+++ b/pkgs/by-name/ip/ipu6-camera-hal/package.nix
@@ -11,7 +11,8 @@
   expat,
   ipu6-camera-bins,
   libtool,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libdrm,
 
   # Pick one of
@@ -65,8 +66,8 @@ stdenv.mkDerivation {
     expat
     ipu6-camera-bins
     libtool
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libdrm
   ];
 
diff --git a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
index b17ca4492245..ebe3c66db9de 100644
--- a/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
+++ b/pkgs/by-name/ip/ipu7x-camera-hal/package.nix
@@ -12,7 +12,8 @@
   ipu7-camera-bins,
   jsoncpp,
   libtool,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libdrm,
 
   # Pick one of
@@ -68,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
     ipu7-camera-bins
     jsoncpp
     libtool
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libdrm
   ];
 
diff --git a/pkgs/by-name/ja/jamesdsp/package.nix b/pkgs/by-name/ja/jamesdsp/package.nix
index e62bd1b98e3e..ee7fbff304b9 100644
--- a/pkgs/by-name/ja/jamesdsp/package.nix
+++ b/pkgs/by-name/ja/jamesdsp/package.nix
@@ -3,7 +3,9 @@
   fetchFromGitHub,
   fetchpatch,
   glibmm_2_4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   lib,
   libarchive,
   makeDesktopItem,
@@ -60,9 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals usePulseaudio [
     pulseaudio
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
   ];
 
   preFixup = lib.optionalString usePulseaudio ''
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index cc32550f666f..c26f477c7687 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -12,7 +12,10 @@
   writableTmpDirAsHomeHook,
 
   # runtime
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   kdsingleapplication,
   qxmpp,
   zxing-cpp,
@@ -39,10 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    (gst-plugins-good.override { qt6Support = true; })
+    gst-plugins-bad
+    gst-plugins-base
+    gstreamer
     kdePackages.kio
     kdePackages.kirigami
     kdePackages.kirigami-addons
diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index 7ea3ed84dd4e..36597c81e439 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -3,7 +3,9 @@
   fetchFromGitHub,
   replaceVars,
   python3Packages,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   wrapGAppsHook3,
   gobject-introspection,
   gtk3,
@@ -35,9 +37,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     gtk3
     libwnck
     keybinder3
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 5a7cd24ac35c..1857bf253a0f 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -8,7 +8,11 @@
   alsa-lib,
   cacert,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libayatana-appindicator,
   mpv-unwrapped,
   webkitgtk_4_1,
@@ -62,11 +66,11 @@ flutter347.buildFlutterApplication {
     alsa-lib
     cacert
     glib-networking
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     libayatana-appindicator
     mpv-unwrapped
     webkitgtk_4_1
diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index d8c542f5c664..6866e7a4eb83 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -3,7 +3,8 @@
   fetchFromGitHub,
   flutter344,
   orc,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libunwind,
   keybinder3,
   libayatana-appindicator,
@@ -34,8 +35,8 @@ flutter344.buildFlutterApplication (finalAttrs: {
 
   buildInputs = [
     orc
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libunwind
     keybinder3
     libayatana-appindicator
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index aea9552ba359..4c03eb2771ce 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -8,7 +8,8 @@
   alsa-lib,
   curl,
   avahi,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libxcb,
   libx11,
   libxcursor,
@@ -77,8 +78,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
     alsa-lib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ko/kooha/package.nix b/pkgs/by-name/ko/kooha/package.nix
index 0052bd59d35c..02d98a6a7935 100644
--- a/pkgs/by-name/ko/kooha/package.nix
+++ b/pkgs/by-name/ko/kooha/package.nix
@@ -6,7 +6,10 @@
   cargo,
   desktop-file-utils,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
   pipewire,
   gtk4,
   libadwaita,
@@ -51,10 +54,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-good
+    gst-plugins-base
+    gst-plugins-ugly
     gtk4
     libadwaita
     libpulseaudio
diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index fcb7280a45e4..04f899fdbf2d 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -13,7 +13,8 @@
   libevent,
   libyaml,
   libyuv,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtest,
   python3,
   python3Packages,
@@ -81,8 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
 
     # gstreamer integration
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
 
     # cam integration
     libevent
diff --git a/pkgs/by-name/li/libde265/package.nix b/pkgs/by-name/li/libde265/package.nix
index f2acd36086bf..9b2c41cf3f27 100644
--- a/pkgs/by-name/li/libde265/package.nix
+++ b/pkgs/by-name/li/libde265/package.nix
@@ -12,6 +12,7 @@
   libheif,
   imlib2Full,
   gst_all_1,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/li/libdmapsharing/package.nix b/pkgs/by-name/li/libdmapsharing/package.nix
index 3d14d274086c..c959e985b28a 100644
--- a/pkgs/by-name/li/libdmapsharing/package.nix
+++ b/pkgs/by-name/li/libdmapsharing/package.nix
@@ -9,7 +9,8 @@
   vala,
   avahi,
   gdk-pixbuf,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   glib,
   gtk-doc,
   docbook-xsl-nons,
@@ -60,8 +61,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     avahi
     gdk-pixbuf
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ]
   ++ lib.optionals withGtkDoc [
     gtk-doc
diff --git a/pkgs/by-name/li/libextractor/package.nix b/pkgs/by-name/li/libextractor/package.nix
index 7490d918fe36..365ddcb7e723 100644
--- a/pkgs/by-name/li/libextractor/package.nix
+++ b/pkgs/by-name/li/libextractor/package.nix
@@ -17,6 +17,9 @@
   rpm,
   gstreamerSupport ? true,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   # ^ Needed e.g. for proper id3 and FLAC support.
   #   Set to `false` to decrease package closure size by about 87 MB (53%).
   gstPlugins ? (
@@ -85,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgsf
   ]
   ++ lib.optionals rpmSupport [ rpm ]
-  ++ lib.optionals gstreamerSupport ([ gst_all_1.gstreamer ] ++ gstPlugins gst_all_1)
+  ++ lib.optionals gstreamerSupport ([ gstreamer ] ++ gstPlugins gst_all_1)
   ++ lib.optionals gtkSupport [
     glib
     gtk3
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 8a162fcbeb4f..a287e4e52d3f 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -9,7 +9,8 @@
   pkg-config,
   glib,
   gupnp-igd,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gnutls,
   enableDocumentation ? stdenv.buildPlatform == stdenv.hostPlatform,
   gtk-doc,
@@ -84,8 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     gnutls
     gupnp-igd
   ];
diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index c8d8f217dcb0..b952b5918500 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -19,6 +19,7 @@
   audacity,
   freeswitch,
   gst_all_1,
+  gst-plugins-bad,
   libsamplerate,
   moc,
   pipewire,
diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 684c5244da60..73b036b5b7c7 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -47,6 +47,7 @@
   # for passthru.tests
   ffmpeg,
   gst_all_1,
+  gst-plugins-good,
 }:
 
 let
diff --git a/pkgs/by-name/li/livi/package.nix b/pkgs/by-name/li/livi/package.nix
index 58ec1c803f81..3686e50b335f 100644
--- a/pkgs/by-name/li/livi/package.nix
+++ b/pkgs/by-name/li/livi/package.nix
@@ -5,7 +5,10 @@
   meson,
   ninja,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   wrapGAppsHook4,
   appstream-glib,
   gtk4,
@@ -39,10 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     gtk4
     libadwaita
     libGL
diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
index 37802f9d6394..11bdd3adf6d5 100644
--- a/pkgs/by-name/lo/lookout/package.nix
+++ b/pkgs/by-name/lo/lookout/package.nix
@@ -4,7 +4,11 @@
   rustPlatform,
   fetchFromGitHub,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   gdk-pixbuf,
   libayatana-appindicator,
@@ -72,11 +76,11 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
     gtk3
     gdk-pixbuf
     libayatana-appindicator
diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index 880b93e8ee10..6c9eebfa07cf 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   cairo,
   fetchurl,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   jack2,
   ladspa-header,
   libGL,
@@ -66,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     jack2
     ladspa-header
     libGL
diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
index 80ca5ba8053b..39215fde955b 100644
--- a/pkgs/by-name/me/mediaharbor/package.nix
+++ b/pkgs/by-name/me/mediaharbor/package.nix
@@ -8,7 +8,10 @@
   ffmpeg,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk3,
   harfbuzz,
   lib,
@@ -68,10 +71,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ffmpeg
     gdk-pixbuf
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
     gtk3
     harfbuzz
     libgit2
diff --git a/pkgs/by-name/me/metronome/package.nix b/pkgs/by-name/me/metronome/package.nix
index 13edfb87a7d5..198d0f29db7e 100644
--- a/pkgs/by-name/me/metronome/package.nix
+++ b/pkgs/by-name/me/metronome/package.nix
@@ -11,7 +11,9 @@
   wrapGAppsHook4,
   desktop-file-utils,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,9 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libadwaita
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
   ];
 
   # Workaround for the gettext-sys issue
diff --git a/pkgs/by-name/mi/miraclecast/package.nix b/pkgs/by-name/mi/miraclecast/package.nix
index 5957ab85ff4d..5117c14a914b 100644
--- a/pkgs/by-name/mi/miraclecast/package.nix
+++ b/pkgs/by-name/mi/miraclecast/package.nix
@@ -14,7 +14,11 @@
   bashNonInteractive,
   coreutils,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   iproute2,
   procps,
@@ -55,7 +59,7 @@ stdenv.mkDerivation {
     substituteInPlace res/miracle-gst \
       --replace-fail \
         '/usr/bin/gst-launch-1.0' \
-        '${lib.getExe' gst_all_1.gstreamer "gst-launch-1.0"}'
+        '${lib.getExe' gstreamer "gst-launch-1.0"}'
     substituteInPlace res/uibc-viewer \
       --replace-fail 'ps -o' '${lib.getExe' procps "ps"} -o' \
       --replace-fail 'gstplayer $@' "$out/bin/gstplayer \$@" \
@@ -79,11 +83,11 @@ stdenv.mkDerivation {
   buildInputs = [
     bashNonInteractive
     glib
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk3
     pythonPath
     readline
diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
index acea546b56d8..d71809e7b22e 100644
--- a/pkgs/by-name/mk/mkchromecast/package.nix
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -12,7 +12,7 @@
   nodejs,
   yt-dlp,
   opus-tools,
-  gst_all_1,
+  gstreamer,
   enableSonos ? true,
   libsForQt5,
 }:
@@ -23,7 +23,7 @@ let
     flac
     lame
     opus-tools
-    gst_all_1.gstreamer
+    gstreamer
     nodejs
     ffmpeg
     yt-dlp
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 4f5cced5162d..8ed44e2bb481 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -13,7 +13,8 @@
   eigen,
   elfutils,
   glslang,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   hidapi,
   libbsd,
   libdrm,
@@ -104,8 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     eigen
     elfutils
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     hidapi
     libbsd
     libdrm
diff --git a/pkgs/by-name/mo/mousai/package.nix b/pkgs/by-name/mo/mousai/package.nix
index a803998693ff..4ca82934b2ec 100644
--- a/pkgs/by-name/mo/mousai/package.nix
+++ b/pkgs/by-name/mo/mousai/package.nix
@@ -8,7 +8,10 @@
   desktop-file-utils,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   libpulseaudio,
@@ -52,10 +55,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dbus
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     glib
     glib-networking
     gtk4
diff --git a/pkgs/by-name/mu/museeks/package.nix b/pkgs/by-name/mu/museeks/package.nix
index fa4ad79e3dff..b2e879fd76a5 100644
--- a/pkgs/by-name/mu/museeks/package.nix
+++ b/pkgs/by-name/mu/museeks/package.nix
@@ -13,7 +13,10 @@
   gdk-pixbuf,
   nix-update-script,
   wrapGAppsHook3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,10 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     glib
     (lib.getLib stdenv.cc.cc)
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 3750c921e282..490c7ecbb569 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -23,7 +23,9 @@
   atk,
   dbus,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libappindicator,
   llvmPackages,
   pulseaudio,
@@ -86,9 +88,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     atk
     dbus
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     libappindicator
     pulseaudio
     gtk3
diff --git a/pkgs/by-name/mu/musicus/package.nix b/pkgs/by-name/mu/musicus/package.nix
index fda320de1a16..d923356752be 100644
--- a/pkgs/by-name/mu/musicus/package.nix
+++ b/pkgs/by-name/mu/musicus/package.nix
@@ -14,7 +14,10 @@
   glib,
   libadwaita,
   sqlite,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   dbus,
   openssl,
   nix-update-script,
@@ -54,10 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     openssl
     sqlite
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index aee80e18b6e7..9b3a5d664d5b 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -37,7 +37,7 @@
   libcloudproviders,
   gdk-pixbuf,
   gnome-desktop,
-  gst_all_1,
+  gst-plugins-base,
   gsettings-desktop-schemas,
   gnome-user-share,
   gobject-introspection,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     gsettings-desktop-schemas
     gnome-user-share
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     gtk4
     libadwaita
     libportal-gtk4
diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 7ec43a36fed8..fc181b70616d 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -18,7 +18,10 @@
   olm,
   re2,
   spdlog,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libnice,
   qt6Packages,
   fetchpatch,
@@ -84,10 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtwayland
   ]
   ++ lib.optionals withVoipSupport [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { qt6Support = true; })
+    gst-plugins-bad
     libnice
   ];
 
diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
index c3af3e91a9aa..d1020fb9eccf 100644
--- a/pkgs/by-name/ni/nice-dcv-client/package.nix
+++ b/pkgs/by-name/ni/nice-dcv-client/package.nix
@@ -12,7 +12,7 @@
   gdk-pixbuf,
   glib,
   glib-networking,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
     lz4
     pcsclite
     protobufc
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   installPhase =
@@ -69,7 +69,7 @@ stdenv.mkDerivation {
       fixPathsPatch = replaceVars ./fix-paths.patch {
         basedir = null;
         gio_extra_modules = "${glib-networking}/lib/gio/modules";
-        gst_plugin_scanner = "${gst_all_1.gstreamer.out}/libexec/gstreamer-1.0/gst-plugin-scanner";
+        gst_plugin_scanner = "${gstreamer.out}/libexec/gstreamer-1.0/gst-plugin-scanner";
         gst_plugin_system_path = gst_plugin_system_path;
         dcv_sasl_plugin_dir = "${cyrus_sasl.out}/lib/sasl2";
       };
diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index 37b983bc0978..00b0c6e53046 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -21,7 +21,10 @@
   gobject-introspection,
   libglycin,
   libsecret,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   xdg-user-dirs,
   gnome,
   librsvg,
@@ -72,10 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     python3
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   pythonDependencies = [
diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index 419f8c7976a2..caf0b92949cd 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -6,7 +6,8 @@
   dpkg,
   fetchurl,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libGL,
   libgudev,
   libudev-zero,
@@ -28,8 +29,8 @@ let
 
   buildInputs = [
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libGL
     libgudev
     libudev-zero
diff --git a/pkgs/by-name/ny/nyxt/package.nix b/pkgs/by-name/ny/nyxt/package.nix
index b2139c51e34c..210985efa151 100644
--- a/pkgs/by-name/ny/nyxt/package.nix
+++ b/pkgs/by-name/ny/nyxt/package.nix
@@ -18,7 +18,12 @@
   webkitgtk_4_1,
   openssl,
   sqlite,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   xdg-utils,
   xclip,
   wl-clipboard,
@@ -48,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     glib-networking
     gtk3
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   # for cffi
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 2a7944459b09..e30ee963a2d4 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -13,7 +13,8 @@
   dpkg,
   gcc-unwrapped,
   glibc,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libGL,
   libnotify,
   libpulseaudio,
@@ -88,8 +89,8 @@ let
 
     buildInputs = [
       alsa-lib
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
+      gst-plugins-base
+      gstreamer
       libnotify
       libpulseaudio
       nspr
diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 9cd3a3cabdf3..c75eaf3cc9a5 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -16,6 +16,10 @@
   # for passthru.tests
   gnuradio,
   gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-bad,
   qt6,
   vips,
 }:
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 44a3ceb94b70..bc4ce366b2ac 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -21,7 +21,10 @@
   glib,
   glib-networking,
   gmp,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtest,
   gtk3,
   hicolor-icon-theme,
@@ -106,10 +109,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gmp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    (gst-plugins-good.override { gtkSupport = true; })
     gtk3
     hicolor-icon-theme
     libsecret
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 007a9676d271..30cd5a1cd8c1 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -27,7 +27,9 @@
   speechd-minimal,
   brltty,
   liblouis,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   common-updater-scripts,
   _experimental-update-script-combinators,
 }:
@@ -105,9 +107,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     at-spi2-core
     dbus
     gsettings-desktop-schemas
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   nativeCheckInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/pa/parlatype/package.nix b/pkgs/by-name/pa/parlatype/package.nix
index ecd3e8a1e231..40dd85aeca8f 100644
--- a/pkgs/by-name/pa/parlatype/package.nix
+++ b/pkgs/by-name/pa/parlatype/package.nix
@@ -7,7 +7,12 @@
   gettext,
   glib,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   hicolor-icon-theme,
   isocodes,
@@ -49,12 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gstreamer
     gtk4
     hicolor-icon-theme
     isocodes
diff --git a/pkgs/by-name/pa/parole/package.nix b/pkgs/by-name/pa/parole/package.nix
index 27de3d3d79d8..0eb4dffa1abd 100644
--- a/pkgs/by-name/pa/parole/package.nix
+++ b/pkgs/by-name/pa/parole/package.nix
@@ -8,7 +8,10 @@
   wrapGAppsHook3,
   dbus,
   dbus-glib,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   glib,
   gtk3,
   libnotify,
@@ -46,10 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dbus
     dbus-glib
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
     glib
     gtk3
     libnotify
diff --git a/pkgs/by-name/pa/pawn-appetit/package.nix b/pkgs/by-name/pa/pawn-appetit/package.nix
index 8643fdd4e4a3..8b18c06a1ebb 100644
--- a/pkgs/by-name/pa/pawn-appetit/package.nix
+++ b/pkgs/by-name/pa/pawn-appetit/package.nix
@@ -17,7 +17,10 @@
 
   openssl,
   webkitgtk_4_1,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   zstd,
 
   nix-update-script,
@@ -83,10 +86,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     webkitgtk_4_1
 
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   # vite resolves localhost during the frontend build
diff --git a/pkgs/by-name/pd/pdfpc/package.nix b/pkgs/by-name/pd/pdfpc/package.nix
index 2ed860b14977..a5daf64d01b5 100644
--- a/pkgs/by-name/pd/pdfpc/package.nix
+++ b/pkgs/by-name/pd/pdfpc/package.nix
@@ -10,6 +10,10 @@
   poppler,
   libpthread-stubs,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   gobject-introspection,
   wrapGAppsHook3,
   qrencode,
diff --git a/pkgs/by-name/pe/peek/package.nix b/pkgs/by-name/pe/peek/package.nix
index 8635fa6971bb..583e526eb03d 100644
--- a/pkgs/by-name/pe/peek/package.nix
+++ b/pkgs/by-name/pe/peek/package.nix
@@ -21,7 +21,9 @@
   ffmpeg-full,
   python3,
   libxml2,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
   which,
   gifski,
 }:
@@ -65,9 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gsettings-desktop-schemas
     gtk3
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-good
+    gst-plugins-ugly
     keybinder3
   ];
 
diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 4e21a9e7934e..e66b041e3cca 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -8,7 +8,10 @@
   qt6,
   wrapGAppsHook3,
 
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   chromaprint,
 
   writableTmpDirAsHomeHook,
@@ -37,10 +40,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     qt6.qtbase
     qt6.qtmultimedia
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform qt6.qtwayland) [
     qt6.qtwayland
diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
index ef1fbe58531b..b7f2ddbc71d0 100644
--- a/pkgs/by-name/pi/pied/package.nix
+++ b/pkgs/by-name/pi/pied/package.nix
@@ -2,7 +2,9 @@
   lib,
   fetchFromGitHub,
   flutter347,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 flutter347.buildFlutterApplication rec {
@@ -22,9 +24,9 @@ flutter347.buildFlutterApplication rec {
   strictDeps = true;
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 9b783d9919ba..b905036e4e48 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -20,7 +20,12 @@
   clapper-unwrapped,
   clapper-enhancers,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   glib-networking,
   gnome,
   libjxl,
@@ -68,12 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     clapper-unwrapped
     clapper-enhancers
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
     glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
   ];
 
diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index 1e6a30c41eec..8e322103221e 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -37,7 +37,8 @@
   valgrind,
   libcamera,
   libdrm,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   # ffmpeg depends on SDL2 which depends on pipewire by default.
   # Break the cycle by depending on ffmpeg-headless.
   # Pipewire only uses libavcodec (via an SPA plugin), which isn't
@@ -141,8 +142,8 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-headless
     fftwFloat
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libebur128
     libjack2
     libmysofa
diff --git a/pkgs/by-name/pi/pix/package.nix b/pkgs/by-name/pi/pix/package.nix
index 5b92feb67508..9a792509811c 100644
--- a/pkgs/by-name/pi/pix/package.nix
+++ b/pkgs/by-name/pi/pix/package.nix
@@ -12,7 +12,11 @@
   libjpeg,
   libjxl,
   libtiff,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libraw,
   libsecret,
   glib,
@@ -62,11 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
     exiv2
     glib
     gsettings-desktop-schemas
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-ugly
     gtk3
     lcms2
     libheif
diff --git a/pkgs/by-name/pl/planify/package.nix b/pkgs/by-name/pl/planify/package.nix
index 0920d9c47646..13114060aa2f 100644
--- a/pkgs/by-name/pl/planify/package.nix
+++ b/pkgs/by-name/pl/planify/package.nix
@@ -12,7 +12,8 @@
   glib,
   glib-networking,
   gnome-online-accounts,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   gtksourceview5,
   gxml,
@@ -60,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     gnome-online-accounts
     # Needed for GtkMediaStream creation with success.ogg, see #311295.
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
     gtk4
     gtksourceview5
     gxml
diff --git a/pkgs/by-name/po/pocketsphinx/package.nix b/pkgs/by-name/po/pocketsphinx/package.nix
index caa8e1f85b48..5f8067184bd9 100644
--- a/pkgs/by-name/po/pocketsphinx/package.nix
+++ b/pkgs/by-name/po/pocketsphinx/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   gitUpdater,
   graphviz,
-  gst_all_1,
+  gstreamer,
   perl,
   pkg-config,
   testers,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ gst_all_1.gstreamer ];
+  buildInputs = [ gstreamer ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
diff --git a/pkgs/by-name/po/pomodoro-gtk/package.nix b/pkgs/by-name/po/pomodoro-gtk/package.nix
index e31da5221375..4b5db0825414 100644
--- a/pkgs/by-name/po/pomodoro-gtk/package.nix
+++ b/pkgs/by-name/po/pomodoro-gtk/package.nix
@@ -13,7 +13,7 @@
   libadwaita,
   libgda6,
   gsound,
-  gst_all_1,
+  gst-plugins-base,
   libportal-gtk4,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libadwaita
     libgda6
     gsound
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     libportal-gtk4
   ];
 
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index 2912b8f458df..1ab1efccf987 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -15,7 +15,7 @@
   libpeas,
   libcddb,
   libcdio,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     CFLAGS = toString [ "-DHAVE_PARANOIA_NEW_INCLUDES" ];
-    NIX_CFLAGS_COMPILE = "-I${lib.getDev gst_all_1.gst-plugins-base}/include/gstreamer-1.0";
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev gst-plugins-base}/include/gstreamer-1.0";
   };
 
   postInstall = ''
diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
index 5d524c34ab55..63b65016642c 100644
--- a/pkgs/by-name/pr/project-graph/package.nix
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -17,7 +17,8 @@
   versionCheckHook,
   nix-update-script,
   libGL,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   qt6,
   writableTmpDirAsHomeHook,
 }:
@@ -82,8 +83,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     webkitgtk_4_1
     libGL
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
     qt6.qtbase
     qt6.qtwebengine
   ];
diff --git a/pkgs/by-name/ps/psi-plus/package.nix b/pkgs/by-name/ps/psi-plus/package.nix
index 2017bd7e1bd6..bbf89c0d066e 100644
--- a/pkgs/by-name/ps/psi-plus/package.nix
+++ b/pkgs/by-name/ps/psi-plus/package.nix
@@ -21,7 +21,8 @@
 
   # Voice messages
   voiceMessagesSupport ? true,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   enablePsiMedia ? false,
   pkg-config,
 
@@ -78,8 +79,8 @@ stdenv.mkDerivation rec {
     kdePackages.qtkeychain
   ]
   ++ lib.optionals voiceMessagesSupport [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
   ]
   ++ lib.optionals enablePlugins [
     html-tidy
diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index a25d261b3a88..4472652e6ea1 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -32,6 +32,10 @@
   systemdLibs,
   webrtc-audio-processing_1,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   check,
   libintl,
   meson,
diff --git a/pkgs/by-name/pu/pulseeffects-legacy/package.nix b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
index d69c55e0aed0..503174d6310f 100644
--- a/pkgs/by-name/pu/pulseeffects-legacy/package.nix
+++ b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
@@ -10,7 +10,10 @@
   libxml2,
   desktop-file-utils,
   wrapGAppsHook3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   pulseaudio,
   gtk3,
   glib,
@@ -74,10 +77,10 @@ stdenv.mkDerivation {
     glibmm_2_4
     gtk3
     gtkmm3
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base # gst-fft
-    gst_all_1.gst-plugins-good # pulsesrc
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base # gst-fft
+    gst-plugins-good # pulsesrc
+    gst-plugins-bad
     lilv
     lv2
     serd
diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index bfd3705196df..3108426c7245 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -6,7 +6,7 @@
   gobject-introspection,
   wrapGAppsHook3,
   gtk3,
-  gst_all_1,
+  gst-plugins-base,
   writableTmpDirAsHomeHook,
   gtksourceview4,
 }:
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk3
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     gtksourceview4
   ];
 
diff --git a/pkgs/by-name/py/pympress/package.nix b/pkgs/by-name/py/pympress/package.nix
index 55a6b40b82cb..983d7b83c2c6 100644
--- a/pkgs/by-name/py/pympress/package.nix
+++ b/pkgs/by-name/py/pympress/package.nix
@@ -9,7 +9,12 @@
   libcanberra-gtk3,
   poppler_gi,
   withGstreamer ? stdenv.hostPlatform.isLinux,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   withVLC ? stdenv.hostPlatform.isLinux,
 }:
 
@@ -50,12 +55,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals withGstreamer [
     libcanberra-gtk3
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-ugly
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-libav
   ];
 
   doCheck = false; # there are no tests
diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
index bd17ace34297..43a57dc45f76 100644
--- a/pkgs/by-name/qu/quantframe/package.nix
+++ b/pkgs/by-name/qu/quantframe/package.nix
@@ -15,7 +15,9 @@
   libsoup_3,
   libayatana-appindicator,
   gtk3,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   nix-update-script,
   sqlite,
 }:
@@ -72,9 +74,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     libayatana-appindicator
     webkitgtk_4_1
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     sqlite
   ];
 
diff --git a/pkgs/by-name/ra/rapid-photo-downloader/package.nix b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
index dc99ad510383..cafaa3d0e0c1 100644
--- a/pkgs/by-name/ra/rapid-photo-downloader/package.nix
+++ b/pkgs/by-name/ra/rapid-photo-downloader/package.nix
@@ -9,7 +9,10 @@
   libgudev,
   udisks,
   gexiv2_0_10,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   libnotify,
   ifuse,
   libimobiledevice,
@@ -74,11 +77,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     gdk-pixbuf
     gexiv2_0_10
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
-    gst_all_1.gstreamer.dev
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
+    gstreamer.dev
     libgudev
     libnotify
     udisks
diff --git a/pkgs/by-name/re/reco/package.nix b/pkgs/by-name/re/reco/package.nix
index 64efebe5a707..a1bff1063b91 100644
--- a/pkgs/by-name/re/reco/package.nix
+++ b/pkgs/by-name/re/reco/package.nix
@@ -12,7 +12,10 @@
   libgee,
   ryokucha,
   pantheon,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,10 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     libgee
     pantheon.live-chart
     ryokucha
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-libav
   ];
 
   mesonFlags = [ (lib.mesonBool "use_submodule" false) ];
diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 15ece70589e0..dc230143e7e2 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -7,7 +7,9 @@
   accountsservice,
   dbus,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   pango,
   librsvg,
@@ -37,9 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     glib
     gtk4
-    gst_all_1.gstreamer # Used for animated wallpapers or video playback
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-base
+    gstreamer # Used for animated wallpapers or video playback
+    gst-plugins-good
+    gst-plugins-base
     pango
     librsvg
     libseccomp
diff --git a/pkgs/by-name/re/retrofe/package.nix b/pkgs/by-name/re/retrofe/package.nix
index 2457404b20c2..32c2d7ca7c8b 100644
--- a/pkgs/by-name/re/retrofe/package.nix
+++ b/pkgs/by-name/re/retrofe/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   glib,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     glib
-    gst_all_1.gstreamer
+    gstreamer
     SDL2
     SDL2_image
     SDL2_mixer
diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index d1c3ab1086e0..50ddddd2e5fd 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -29,7 +29,7 @@
   itstool,
   wrapGAppsHook3,
   desktop-file-utils,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -84,12 +84,12 @@ stdenv.mkDerivation rec {
 
     python3.pkgs.pygobject3
 
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
 
     libdmapsharing # for daap support
     libsecret
diff --git a/pkgs/by-name/rn/rnote/package.nix b/pkgs/by-name/rn/rnote/package.nix
index 6c16651eea0d..a7d0aba93931 100644
--- a/pkgs/by-name/rn/rnote/package.nix
+++ b/pkgs/by-name/rn/rnote/package.nix
@@ -10,7 +10,7 @@
   desktop-file-utils,
   dos2unix,
   glib,
-  gst_all_1,
+  gstreamer,
   gtk4,
   libadwaita,
   libxml2,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     appstream
     glib
-    gst_all_1.gstreamer
+    gstreamer
     gtk4
     libadwaita
     libxml2
diff --git a/pkgs/by-name/rp/rpiplay/package.nix b/pkgs/by-name/rp/rpiplay/package.nix
index afc6189da9b4..2b090de8b244 100644
--- a/pkgs/by-name/rp/rpiplay/package.nix
+++ b/pkgs/by-name/rp/rpiplay/package.nix
@@ -9,7 +9,11 @@
   avahi,
   avahi-compat,
   openssl,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libplist,
 }:
 
@@ -45,11 +49,11 @@ stdenv.mkDerivation {
   buildInputs = [
     avahi
     avahi-compat
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d1fc06b2bb1d..f0a26afb441b 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -6,7 +6,8 @@
   fetchFromGitHub,
   flutter329,
   ffmpeg_7,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   fuse3,
   libxtst,
   libaom,
@@ -136,8 +137,8 @@ flutter329.buildFlutterApplication rec {
   buildInputs = [
     ffmpeg_7
     fuse3
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libxtst
     libaom
     libopus
diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index 78f5129adaba..81c8f3622937 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -10,7 +10,8 @@
   dbus,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libayatana-appindicator,
   libgit2,
@@ -88,8 +89,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     gdk-pixbuf
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     gtk3
     libgit2
     libpulseaudio
diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index 975a24e829fe..a7f3dfaa9c0b 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -2,7 +2,8 @@
   lib,
   flutter344,
   fetchFromGitHub,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libunwind,
   orc,
   webkitgtk_4_1,
@@ -44,8 +45,8 @@ flutter344.buildFlutterApplication {
   nativeBuildInputs = [ autoPatchelfHook ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     libunwind
     orc
     webkitgtk_4_1
diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
index 95fe9787c483..8c2aaf63b510 100644
--- a/pkgs/by-name/sa/sayonara/package.nix
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -3,7 +3,7 @@
   cmake,
   fetchFromGitLab,
   nix-update-script,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-ugly,
   gst-plugins-good,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # gstreamer cannot otherwise be found
-  env.NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
+  env.NIX_CFLAGS_COMPILE = "-I${gst-plugins-base.dev}/include/gstreamer-1.0";
 
   postInstall = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 3b5cbddc92a5..37e3a4a7da24 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -27,7 +27,11 @@
   aws-lc,
   fontconfig,
   freetype,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   harfbuzz,
   libGL,
   libunwind,
@@ -151,11 +155,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     fontconfig
     freetype
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
     harfbuzz
     libunwind
     libGL
diff --git a/pkgs/by-name/sh/shotwell/package.nix b/pkgs/by-name/sh/shotwell/package.nix
index 1ac5aaa5a144..cd823da7f86d 100644
--- a/pkgs/by-name/sh/shotwell/package.nix
+++ b/pkgs/by-name/sh/shotwell/package.nix
@@ -15,7 +15,10 @@
   sqlite,
   pkg-config,
   gnome,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   libgudev,
   libraw,
   glib,
@@ -66,10 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_3
     libxml2
     sqlite
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
     libgee
     libgudev
     gexiv2_0_16
diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
index 7854618c8437..6030ae3c354e 100644
--- a/pkgs/by-name/sh/showtime/package.nix
+++ b/pkgs/by-name/sh/showtime/package.nix
@@ -7,7 +7,13 @@
   glib,
   gnome,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   libadwaita,
   meson,
@@ -45,13 +51,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-rs
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-rs
+    gst-plugins-ugly
+    gst-libav
+    gstreamer
     libadwaita
   ];
 
diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index d2f3edf3c486..c1ea50c70ced 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -14,7 +14,11 @@
   rustPlatform,
   wrapGAppsHook4,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   libcamera,
@@ -50,11 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin.setupHook
     libglycin-gtk4
     glycin-loaders
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-rs # for gtk4paintablesink
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-rs # for gtk4paintablesink
+    gstreamer
     gtk4
     libadwaita
     libcamera # for the gstreamer plugin
@@ -70,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       # vp8enc preset
-      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
+      --prefix GST_PRESET_PATH : "${gst-plugins-good}/share/gstreamer-1.0/presets"
     )
   '';
 
diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index 4e93de5e3164..36c9cb51a384 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -9,7 +9,11 @@
   cargo-tauri,
   dbus,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk3,
   librsvg,
   libsecret,
@@ -57,11 +61,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     dbus
     glib-networking
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk3
     librsvg
     libsecret
diff --git a/pkgs/by-name/so/sound-juicer/package.nix b/pkgs/by-name/so/sound-juicer/package.nix
index 3af64c653f28..88ee0ec6b2de 100644
--- a/pkgs/by-name/so/sound-juicer/package.nix
+++ b/pkgs/by-name/so/sound-juicer/package.nix
@@ -13,7 +13,11 @@
   libcanberra-gtk3,
   gnome,
   adwaita-icon-theme,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libmusicbrainz,
   libdiscid,
   isocodes,
@@ -49,11 +53,11 @@ stdenv.mkDerivation rec {
     libmusicbrainz
     libdiscid
     isocodes
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
   ];
 
   passthru = {
diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
index dba91f11b562..11dbf62b48f9 100644
--- a/pkgs/by-name/so/soundconverter/package.nix
+++ b/pkgs/by-name/so/soundconverter/package.nix
@@ -11,7 +11,11 @@
   intltool,
   xvfb-run,
   gobject-introspection,
-  gst_all_1,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   fdk-aac-encoder,
 }:
 
@@ -30,11 +34,11 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     gtk3
     fdk-aac-encoder
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
-    (gst_all_1.gst-plugins-bad.override { inherit faacSupport; })
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    (gst-plugins-bad.override { inherit faacSupport; })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
index 9abc044e017f..56e802babfef 100644
--- a/pkgs/by-name/sp/spacedrive/package.nix
+++ b/pkgs/by-name/sp/spacedrive/package.nix
@@ -9,7 +9,10 @@
   dpkg,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-base,
+  gst-plugins-bad,
   libsoup_3,
   webkitgtk_4_1,
   xdotool,
@@ -105,10 +108,10 @@ else
       libsoup_3
       webkitgtk_4_1
       gdk-pixbuf
-      gst_all_1.gst-plugins-ugly
-      gst_all_1.gst-plugins-bad
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
+      gst-plugins-ugly
+      gst-plugins-bad
+      gst-plugins-base
+      gstreamer
     ];
 
     installPhase = ''
diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
index 2824d3ff4e2a..be96ecba0e51 100644
--- a/pkgs/by-name/sp/spice-glib/package.nix
+++ b/pkgs/by-name/sp/spice-glib/package.nix
@@ -9,7 +9,8 @@
   gettext,
   gi-docgen,
   gobject-introspection,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk3,
   hwdata,
   json-glib,
@@ -128,8 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
     cyrus_sasl
     json-glib
     libcacard
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index da68b72128ec..7a58adfb5ddf 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -23,7 +23,8 @@
   libcacard,
   lz4,
   libopus,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   orc,
   gdk-pixbuf,
 }:
@@ -69,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cyrus_sasl
     glib
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     libxext
     libxfixes
     libxinerama
diff --git a/pkgs/by-name/sp/spot/package.nix b/pkgs/by-name/sp/spot/package.nix
index ade736ca8450..3132a7480fc6 100644
--- a/pkgs/by-name/sp/spot/package.nix
+++ b/pkgs/by-name/sp/spot/package.nix
@@ -9,7 +9,8 @@
   fetchFromGitHub,
   gettext,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk4,
   libadwaita,
   libhandy,
@@ -65,8 +66,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     alsa-lib
     glib
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     gtk4
     libadwaita
     libhandy
diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
index be0ba6711ad5..3c5536d707d2 100644
--- a/pkgs/by-name/sp/spotify-player/package.nix
+++ b/pkgs/by-name/sp/spotify-player/package.nix
@@ -14,7 +14,10 @@
   portaudio,
   libjack2,
   SDL2,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-devtools,
   dbus,
   fontconfig,
   libsixel,
@@ -89,10 +92,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals (withAudioBackend == "sdl") [ SDL2 ]
   ++ lib.optionals (withAudioBackend == "gstreamer") [
-    gst_all_1.gstreamer
-    gst_all_1.gst-devtools
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-devtools
+    gst-plugins-base
+    gst-plugins-good
   ];
 
   buildNoDefaultFeatures = true;
diff --git a/pkgs/by-name/st/stamp/package.nix b/pkgs/by-name/st/stamp/package.nix
index c0d76b604c16..98d8084947ec 100644
--- a/pkgs/by-name/st/stamp/package.nix
+++ b/pkgs/by-name/st/stamp/package.nix
@@ -13,7 +13,7 @@
   evolution-data-server-gtk4,
   glib-networking,
   gpgme,
-  gst_all_1,
+  gstreamer,
   libportal-gtk4,
   libpsl,
   nix-update-script,
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     evolution-data-server-gtk4
     glib-networking
     gpgme
-    gst_all_1.gstreamer
+    gstreamer
     libadwaita
     libportal-gtk4
     libpsl
diff --git a/pkgs/by-name/st/sticky-notes/package.nix b/pkgs/by-name/st/sticky-notes/package.nix
index abf20614b878..76eae5b68860 100644
--- a/pkgs/by-name/st/sticky-notes/package.nix
+++ b/pkgs/by-name/st/sticky-notes/package.nix
@@ -7,7 +7,9 @@
   gjs,
   glib-networking,
   gobject-introspection,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   libsoup_3,
@@ -47,9 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gjs
     glib-networking
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     gtk4
     libadwaita
     libsoup_3
diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index e037a189158d..f1da3b8dcd78 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -10,7 +10,13 @@
   enchant,
   gtk3,
   gtkmm3,
-  gst_all_1,
+  gstreamermm,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   hicolor-icon-theme,
   libsigcxx_2_0,
   libxmlxx,
@@ -43,13 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     enchant
     gtk3
     gtkmm3
-    gst_all_1.gstreamer
-    gst_all_1.gstreamermm
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gstreamermm
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
     hicolor-icon-theme
     libsigcxx_2_0
     libxmlxx
diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
index c189ce5c256f..9ae86ae7b5c8 100644
--- a/pkgs/by-name/su/sushi/package.nix
+++ b/pkgs/by-name/su/sushi/package.nix
@@ -14,7 +14,11 @@
   libsoup_3,
   webkitgtk_6_0,
   wrapGAppsHook4,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   harfbuzz,
@@ -62,11 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_6_0
     papers
     fribidi
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
index 5dc8490d45d9..624285ed2324 100644
--- a/pkgs/by-name/te/televido/package.nix
+++ b/pkgs/by-name/te/televido/package.nix
@@ -13,7 +13,10 @@
   libadwaita,
   desktop-file-utils,
   openssl,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   clapper-unwrapped,
 }:
 
@@ -49,10 +52,10 @@ stdenv.mkDerivation rec {
     libadwaita
     desktop-file-utils
     clapper-unwrapped
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-libav
+    gst-plugins-bad
   ];
 
   meta = {
diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
index a6ca387fb5db..796a712f4442 100644
--- a/pkgs/by-name/te/termusic/package.nix
+++ b/pkgs/by-name/te/termusic/package.nix
@@ -4,7 +4,7 @@
   dbus,
   fetchFromGitHub,
   glib,
-  gst_all_1,
+  gstreamer,
   lib,
   mpv-unwrapped,
   openssl,
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     dbus
     glib
-    gst_all_1.gstreamer
+    gstreamer
     mpv-unwrapped
     openssl
     sqlite
diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index c7e43f0dc201..82bb51165f7c 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -17,7 +17,11 @@
   zstd,
   glib,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   wrapGAppsHook3,
   # needs pkg_resources
   withDoc ? false,
@@ -79,11 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     orc
     zstd
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ]
   ++ lib.optionals withAravis [
     aravis
diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
index 342e5a40b13c..ea14177f0a96 100644
--- a/pkgs/by-name/to/tonearm/package.nix
+++ b/pkgs/by-name/to/tonearm/package.nix
@@ -8,7 +8,10 @@
   glib-networking,
   gobject-introspection,
   graphene,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   lib,
   libadwaita,
@@ -57,10 +60,10 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     glib-networking
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
     gtk4
     libsecret
   ];
diff --git a/pkgs/by-name/to/totem/package.nix b/pkgs/by-name/to/totem/package.nix
index 48da603890d7..739ae4d46b45 100644
--- a/pkgs/by-name/to/totem/package.nix
+++ b/pkgs/by-name/to/totem/package.nix
@@ -6,7 +6,12 @@
   meson,
   ninja,
   gettext,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   python3Packages,
   shared-mime-info,
   pkg-config,
@@ -60,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     itstool
     gobject-introspection
     wrapGAppsHook3
-    gst_all_1.gstreamer # gst-inspect-1.0
+    gstreamer # gst-inspect-1.0
   ];
 
   buildInputs = [
@@ -69,12 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
     grilo
     totem-pl-parser
     grilo-plugins
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
     libepoxy
     libpeas
     libportal-gtk3
diff --git a/pkgs/by-name/tu/tumbler/package.nix b/pkgs/by-name/tu/tumbler/package.nix
index ce59df57b018..bb2f211d9162 100644
--- a/pkgs/by-name/tu/tumbler/package.nix
+++ b/pkgs/by-name/tu/tumbler/package.nix
@@ -17,7 +17,7 @@
   libopenraw,
   librsvg,
   poppler,
-  gst_all_1,
+  gst-plugins-base,
   webp-pixbuf-loader,
   libxfce4util,
   gitUpdater,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     gdk-pixbuf
     glib
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     libgepub # optional EPUB thumbnailer support
     libgsf
     libopenraw
diff --git a/pkgs/by-name/tu/tuner/package.nix b/pkgs/by-name/tu/tuner/package.nix
index 0df353e02af7..5a8abd76e404 100644
--- a/pkgs/by-name/tu/tuner/package.nix
+++ b/pkgs/by-name/tu/tuner/package.nix
@@ -15,7 +15,11 @@
   libgee,
   gtk3,
   pantheon,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,11 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     pantheon.granite
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-good
+    gst-plugins-ugly
   ];
 
   meta = {
diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index 81ac2860fded..adb8c763456f 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -11,7 +11,10 @@
   fetchNpmDeps,
   nix-update-script,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libayatana-appindicator,
   nodejs_24,
   npmHooks,
@@ -56,10 +59,10 @@ let
 
     nativeBuildInputs = [
       cargo-tauri.hook
-      gst_all_1.gstreamer
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-      gst_all_1.gst-plugins-bad
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
       nodejs_24
       npmHooks.npmConfigHook
       pkg-config
diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
index c8f630572862..aa7a20184ce5 100644
--- a/pkgs/by-name/us/usbkvm/package.nix
+++ b/pkgs/by-name/us/usbkvm/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   buildGoModule,
   fetchzip,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   gtkmm3,
   hidapi,
   makeWrapper,
@@ -79,7 +81,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
+    gstreamer
     gtkmm3
     hidapi
   ];
@@ -92,8 +94,8 @@ stdenv.mkDerivation {
   postFixup =
     let
       GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-        gst_all_1.gst-plugins-base
-        (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+        gst-plugins-base
+        (gst-plugins-good.override { gtkSupport = true; })
       ];
     in
     lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/ux/uxplay/package.nix b/pkgs/by-name/ux/uxplay/package.nix
index a6a4702455e8..335ae62b0e00 100644
--- a/pkgs/by-name/ux/uxplay/package.nix
+++ b/pkgs/by-name/ux/uxplay/package.nix
@@ -7,7 +7,12 @@
   wrapGAppsHook3,
   avahi,
   avahi-compat,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libplist,
   openssl,
   nix-update-script,
@@ -40,12 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     avahi
     avahi-compat
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
     libplist
     openssl
   ];
diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
index b74a90c2e2a4..af4e81f5680b 100644
--- a/pkgs/by-name/v4/v4l2-relayd/package.nix
+++ b/pkgs/by-name/v4/v4l2-relayd/package.nix
@@ -4,7 +4,8 @@
   fetchgit,
   autoreconfHook,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libtool,
   pkg-config,
   which,
@@ -29,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ];
 
   preConfigure = "./autogen.sh --prefix=$out";
diff --git a/pkgs/by-name/va/valent/package.nix b/pkgs/by-name/va/valent/package.nix
index 4e8fee88a9cf..3e4bff2fd681 100644
--- a/pkgs/by-name/va/valent/package.nix
+++ b/pkgs/by-name/va/valent/package.nix
@@ -14,7 +14,8 @@
   glib,
   glib-networking,
   gnutls,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   json-glib,
   libadwaita,
   libglycin,
@@ -56,8 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gnutls
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     json-glib
     libadwaita
     libglycin
diff --git a/pkgs/by-name/va/valuta/package.nix b/pkgs/by-name/va/valuta/package.nix
index 1392e0f2f68f..5cc1eb1c1643 100644
--- a/pkgs/by-name/va/valuta/package.nix
+++ b/pkgs/by-name/va/valuta/package.nix
@@ -8,7 +8,7 @@
   blueprint-compiler,
   desktop-file-utils,
   gtk4,
-  gst_all_1,
+  gstreamer,
   libsoup_3,
   libadwaita,
   wrapGAppsHook4,
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk4
-    gst_all_1.gstreamer
+    gstreamer
     libsoup_3
     libadwaita
   ];
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index bbac9131d3fa..0144c701303a 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -20,7 +20,10 @@
   glib,
   gnutls,
   gsm,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk3,
   harfbuzz,
   jbigkit,
@@ -126,10 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gnutls
     gsm
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     gtk3
     harfbuzz
     jbigkit
diff --git a/pkgs/by-name/vi/video-trimmer/package.nix b/pkgs/by-name/vi/video-trimmer/package.nix
index f4056fa21d61..345fb7036baf 100644
--- a/pkgs/by-name/vi/video-trimmer/package.nix
+++ b/pkgs/by-name/vi/video-trimmer/package.nix
@@ -13,7 +13,10 @@
   ninja,
   gtk4,
   libadwaita,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   ffmpeg-headless,
   nix-update-script,
 }:
@@ -60,10 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good # for scaletempo and webm
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good # for scaletempo and webm
+    gst-plugins-bad
   ];
 
   # For https://gitlab.gnome.org/YaLTeR/video-trimmer/-/blob/cf64e8dea345bcd991db29a3f862a9277c71fe81/build-aux/cargo.sh#L19
diff --git a/pkgs/by-name/vi/virt-viewer/package.nix b/pkgs/by-name/vi/virt-viewer/package.nix
index c599d66504ed..8233615f0874 100644
--- a/pkgs/by-name/vi/virt-viewer/package.nix
+++ b/pkgs/by-name/vi/virt-viewer/package.nix
@@ -6,7 +6,8 @@
   fetchpatch,
   gdbm,
   glib,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
   gsettings-desktop-schemas,
   gtk-vnc,
   gtk3,
@@ -69,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gst-plugins-base
+    gst-plugins-good
     bash-completion
     glib
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/vo/vokoscreen-ng/package.nix b/pkgs/by-name/vo/vokoscreen-ng/package.nix
index bb0648a5574f..72cc85978472 100644
--- a/pkgs/by-name/vo/vokoscreen-ng/package.nix
+++ b/pkgs/by-name/vo/vokoscreen-ng/package.nix
@@ -3,7 +3,11 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   libx11,
   pipewire,
   pulseaudio,
@@ -32,17 +36,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
+    gstreamer
     libx11
     pulseaudio
     qt6.qtbase
     qt6.qtmultimedia
     wayland
     pipewire
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
   ];
 
   # TODO: translations don't get built by the qmake project
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index f78329f5dbbf..136bfdb93655 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -18,7 +18,7 @@
   libadwaita,
   libcamera,
   pipewire,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-rs,
   gst-plugins-good,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     gappsWrapperArgs+=(
       # vp8enc preset
-      --prefix GST_PRESET_PATH : ${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets
+      --prefix GST_PRESET_PATH : ${gst-plugins-good}/share/gstreamer-1.0/presets
     )
   '';
 
diff --git a/pkgs/by-name/wa/wayfarer/package.nix b/pkgs/by-name/wa/wayfarer/package.nix
index efc152887688..931f1aea1bd3 100644
--- a/pkgs/by-name/wa/wayfarer/package.nix
+++ b/pkgs/by-name/wa/wayfarer/package.nix
@@ -4,7 +4,10 @@
   fetchFromCodeberg,
   blueprint-compiler,
   desktop-file-utils,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-good,
+  gst-plugins-base,
   gtk4,
   libpulseaudio,
   meson,
@@ -45,10 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-ugly
+    gstreamer
+    gst-plugins-good
+    gst-plugins-base
+    gst-plugins-ugly
     gtk4
     libpulseaudio
     pipewire
diff --git a/pkgs/by-name/we/webcamoid/package.nix b/pkgs/by-name/we/webcamoid/package.nix
index f2a5527bcf57..ae6f7f738253 100644
--- a/pkgs/by-name/we/webcamoid/package.nix
+++ b/pkgs/by-name/we/webcamoid/package.nix
@@ -7,7 +7,8 @@
   cmake,
   qt6,
   ffmpeg,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libpulseaudio,
   alsa-lib,
   jack2,
@@ -31,8 +32,8 @@ stdenv.mkDerivation rec {
     qt6.qtdeclarative
     qt6.qtsvg
     ffmpeg
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     alsa-lib
     libpulseaudio
     jack2
diff --git a/pkgs/by-name/we/webkitgtk_6_0/package.nix b/pkgs/by-name/we/webkitgtk_6_0/package.nix
index e248510e3843..ef651ca267b1 100644
--- a/pkgs/by-name/we/webkitgtk_6_0/package.nix
+++ b/pkgs/by-name/we/webkitgtk_6_0/package.nix
@@ -59,7 +59,8 @@
   vulkan-headers,
   vulkan-volk,
   sqlite,
-  gst_all_1,
+  gst-plugins-base,
+  gst-plugins-bad,
   bubblewrap,
   libseccomp,
   libbacktrace,
@@ -156,8 +157,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     libepoxy
     libjxl
     gnutls
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
+    gst-plugins-bad
+    gst-plugins-base
     harfbuzzFull
     hyphen
     icu
diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 1a0bef5821f2..8f2c8ca4be20 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -36,7 +36,8 @@
   rdpSupport ? true,
   freerdp,
   remotingSupport ? false,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   vncSupport ? true,
   aml,
   neatvnc,
@@ -93,8 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional pipewireSupport pipewire
   ++ lib.optional rdpSupport freerdp
   ++ lib.optionals remotingSupport [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
   ]
   ++ lib.optionals vncSupport [
     aml
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 832605e21966..3b707392dc2e 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -8,7 +8,8 @@
   ffmpeg,
   x264,
   libva,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   libxv,
   libxtst,
   libxrender,
@@ -57,7 +58,7 @@ rustPlatform.buildRustPackage {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     libva
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     libxext
     libxft
     libxinerama
@@ -96,7 +97,7 @@ rustPlatform.buildRustPackage {
   postFixup =
     let
       GST_PLUGIN_PATH = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-        gst_all_1.gst-plugins-base
+        gst-plugins-base
         pipewire
       ];
     in
diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
index eb8f89de010e..4e016752bd7c 100644
--- a/pkgs/by-name/wi/windterm/package.nix
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -21,7 +21,7 @@
   pango,
   gdk-pixbuf,
   cairo,
-  gst_all_1,
+  gst-plugins-base,
   makeWrapper,
   libsForQt5,
   profiles ? {
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-render-util
     libsForQt5.qtbase
     libsForQt5.qtmultimedia
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     fontconfig
     freetype
     libGL
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 240d6f80ec65..bd86f991e432 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -25,7 +25,9 @@
   cairomm_1_0,
   dbus,
   dbus-glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libsigcxx_2_0,
   boost,
   python3Packages,
@@ -70,9 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     cairomm_1_0
     dbus
     dbus-glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
     libsigcxx_2_0
     boost
   ];
diff --git a/pkgs/by-name/wx/wxwidgets_3_1/package.nix b/pkgs/by-name/wx/wxwidgets_3_1/package.nix
index 17b1d60e360f..5e678019845a 100644
--- a/pkgs/by-name/wx/wxwidgets_3_1/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_1/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   curl,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libGLU,
@@ -48,8 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     gtk3
diff --git a/pkgs/by-name/wx/wxwidgets_3_2/package.nix b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
index f2dc04d136ba..5febd2f29c50 100644
--- a/pkgs/by-name/wx/wxwidgets_3_2/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_2/package.nix
@@ -5,7 +5,8 @@
   expat,
   fetchFromGitHub,
   gspell,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libGLU,
@@ -59,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libpng
     libtiff
     libjpeg_turbo
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 76464fbd982b..13b87f5a67be 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -5,7 +5,8 @@
   expat,
   fetchFromGitHub,
   gspell,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libGLU,
@@ -47,8 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libpng
     libtiff
     libjpeg_turbo
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 19fd271fefeb..55003f040519 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -11,7 +11,7 @@
   libgbm,
   pipewire,
   zstd,
-  gst_all_1,
+  gstreamer,
   cosmic-wallpapers,
   nix-update-script,
   nixosTests,
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  checkInputs = [ gst_all_1.gstreamer ];
+  checkInputs = [ gstreamer ];
 
   postPatch = ''
     substituteInPlace src/screenshot.rs src/widget/screenshot.rs \
diff --git a/pkgs/by-name/xd/xdg-desktop-portal/package.nix b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
index 04cf5343259d..db86c0069825 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal/package.nix
@@ -25,7 +25,9 @@
   wrapGAppsNoGuiHook,
   bash,
   dbus,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
   libgudev,
   umockdev,
   replaceVars,
@@ -100,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     json-glib
     pipewire
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     libgudev
 
     # For icon validator
@@ -118,8 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     dbus
     gdk-pixbuf
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-good
+    gstreamer
+    gst-plugins-good
     gobject-introspection
 
     # NB: this Python is used both for build-time tests
diff --git a/pkgs/by-name/xf/xfburn/package.nix b/pkgs/by-name/xf/xfburn/package.nix
index 75e0fb873755..4e5ee3466c0c 100644
--- a/pkgs/by-name/xf/xfburn/package.nix
+++ b/pkgs/by-name/xf/xfburn/package.nix
@@ -10,7 +10,8 @@
   pkg-config,
   wrapGAppsHook3,
   xfce4-exo,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libburn,
   libgudev,
@@ -47,8 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xfce4-exo
     glib
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     gtk3
     libburn
     libgudev
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 567e5e838eee..ef501f025d39 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -19,7 +19,10 @@
   ghostscript,
   giflib,
   glib,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-libav,
   gtk3,
   harfbuzz,
   hicolor-icon-theme,
@@ -103,10 +106,10 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     giflib
     glib
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-libav
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     ibus
     libGL
     libpng
diff --git a/pkgs/desktops/enlightenment/rage/default.nix b/pkgs/desktops/enlightenment/rage/default.nix
index c96e5e7f011a..c5c29b9b24d8 100644
--- a/pkgs/desktops/enlightenment/rage/default.nix
+++ b/pkgs/desktops/enlightenment/rage/default.nix
@@ -6,7 +6,11 @@
   ninja,
   pkg-config,
   efl,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   wrapGAppsHook3,
   directoryListingUpdater,
 }:
@@ -29,11 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     efl
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-libav
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
   ];
 
   passthru.updateScript = directoryListingUpdater { };
diff --git a/pkgs/desktops/lomiri/services/mediascanner2/default.nix b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
index a8bc54637b4e..f420e0ead9d1 100644
--- a/pkgs/desktops/lomiri/services/mediascanner2/default.nix
+++ b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
@@ -12,7 +12,7 @@
   dbus-cpp,
   gdk-pixbuf,
   glib,
-  gst_all_1,
+
   gstreamer,
   gst-plugins-good,
   gst-plugins-base,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    gst_all_1.gstreamer # GST_PLUGIN_SYSTEM_PATH_1_0 setup hook
+    gstreamer # GST_PLUGIN_SYSTEM_PATH_1_0 setup hook
     pkg-config
     wrapQtAppsHook
   ];
diff --git a/pkgs/desktops/pantheon/apps/elementary-camera/default.nix b/pkgs/desktops/pantheon/apps/elementary-camera/default.nix
index 1fc8a3d19f94..3e796cc756a2 100644
--- a/pkgs/desktops/pantheon/apps/elementary-camera/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-camera/default.nix
@@ -9,7 +9,12 @@
   wrapGAppsHook4,
   glib,
   granite7,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   gtk4,
   libadwaita,
   libcanberra,
@@ -39,12 +44,12 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     granite7
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-plugins-rs # GTK 4 sink
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
+    gst-plugins-bad
+    gst-plugins-base
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-plugins-rs # GTK 4 sink
+    gst-plugins-ugly
+    gstreamer
     gtk4
     libadwaita
     libcanberra
diff --git a/pkgs/desktops/pantheon/apps/elementary-videos/default.nix b/pkgs/desktops/pantheon/apps/elementary-videos/default.nix
index 2e0c9c2773de..c8cc85c5da03 100644
--- a/pkgs/desktops/pantheon/apps/elementary-videos/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-videos/default.nix
@@ -10,7 +10,13 @@
   wrapGAppsHook4,
   gdk-pixbuf,
   granite7,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   gtk4,
   libadwaita,
   libgee,
@@ -38,14 +44,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gdk-pixbuf
     granite7
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
+    gst-libav
+    gst-plugins-bad
+    gst-plugins-base
     # https://github.com/elementary/videos/issues/356
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gst_all_1.gst-plugins-rs # GTK 4 Sink
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
+    (gst-plugins-good.override { gtkSupport = true; })
+    gst-plugins-rs # GTK 4 Sink
+    gst-plugins-ugly
+    gstreamer
     gtk4
     libadwaita
     libgee
diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index a698bba65a8b..8d767456da3d 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -7,7 +7,8 @@
   e2fsprogs,
   elfutils,
   flags,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   lib,
   libjpeg8,
   qt5 ? null,
@@ -60,8 +61,8 @@ buildRedist (
       libjpeg8
     ]
     ++ lib.optionals (cudaAtLeast "12.1" && cudaOlder "12.4") [
-      gst_all_1.gstreamer
-      gst_all_1.gst-plugins-base
+      gstreamer
+      gst-plugins-base
     ]
     ++ lib.optionals (cudaAtLeast "12.0" && cudaOlder "12.7") [
       e2fsprogs
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index a3bf87c11e18..60b4d7398ffb 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -6,7 +6,9 @@
   buildRedist,
   cudaAtLeast,
   e2fsprogs,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   lib,
   nss,
   numactl,
@@ -121,8 +123,8 @@ buildRedist (
       qt6.qtwayland
       boost
       e2fsprogs
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
+      gst-plugins-base
+      gstreamer
       nss
       numactl
       pulseaudio
@@ -138,7 +140,7 @@ buildRedist (
     ]
     # NOTE(@connorbaker): Seems to be required only for aarch64-linux.
     ++ lib.optionals (backendStdenv.hostPlatform.isAarch64 && cudaAtLeast "11.8") [
-      gst_all_1.gst-plugins-bad
+      gst-plugins-bad
     ];
 
     postInstall = ''
diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index a80e83f3ac9a..8b325a5c071d 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   ipu6-camera-hal,
   ipu7x-camera-hal,
   ipuVariant ? "ipu6",
@@ -50,9 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
     ipu-camera-hal
     libdrm
     libva
@@ -64,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error"
     # gstcameradeinterlace.cpp:55:10: fatal error: gst/video/video.h: No such file or directory
-    "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
+    "-I${gst-plugins-base.dev}/include/gstreamer-1.0"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
index 8229bf24d429..853e7ff1b365 100644
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
@@ -7,7 +7,8 @@
   pkg-config,
   libdrm,
   libGL,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-bad,
   nv-codec-headers-11,
   libva,
   addDriverRunpath,
@@ -41,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libdrm
     libGL
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-bad
+    gstreamer
+    gst-plugins-bad
     nv-codec-headers-11
     libva
   ];
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 10af6fa5af42..1b36e23bdf67 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -64,6 +64,10 @@
   enableGStreamer ? true,
   elfutils,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   orc,
   libunwind,
   zstd,
@@ -399,9 +403,9 @@ effectiveStdenv.mkDerivation {
   ]
   ++ optionals (enableGStreamer && effectiveStdenv.hostPlatform.isLinux) [
     elfutils
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
     libunwind
     orc
     zstd
diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6f1489005a12..44b108bc0c73 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -11,6 +11,11 @@
   makeWrapper,
   runCommand,
   gst_all_1,
+  gstreamer,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-libav,
   libglvnd,
   darwin,
   apple-sdk_15,
diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index b981d8cb677f..0ad94ca4fe22 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -14,7 +14,10 @@
   python,
   pygobject3,
   gobject-introspection,
-  gst_all_1,
+  gstreamer,
+  gst-rtsp-server,
+  gst-plugins-base,
+  gst-plugins-bad,
   isPy3k,
   directoryListingUpdater,
 }:
@@ -50,21 +53,21 @@ buildPythonPackage rec {
     ninja
     pkg-config
     gobject-introspection
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
   ];
 
   buildInputs = [
     # for gstreamer-analytics-1.0
-    gst_all_1.gst-plugins-bad
+    gst-plugins-bad
   ];
 
   propagatedBuildInputs = [
-    gst_all_1.gst-plugins-base
+    gst-plugins-base
     pygobject3
   ];
 
   checkInputs = [
-    gst_all_1.gst-rtsp-server
+    gst-rtsp-server
   ];
 
   mesonFlags = [
@@ -91,7 +94,7 @@ buildPythonPackage rec {
   '';
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export DYLD_LIBRARY_PATH="${gst_all_1.gst-plugins-base}/lib"
+    export DYLD_LIBRARY_PATH="${gst-plugins-base}/lib"
   '';
 
   passthru = {
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 1e5cfaea6e75..9d5a6eea1304 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -21,7 +21,8 @@
 
   # runtime
   cairo,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libGLU,
@@ -91,8 +92,8 @@ buildPythonPackage (finalAttrs: {
     wxGTK
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libGL
     libGLU
     libsm
diff --git a/pkgs/development/python-modules/wxpython/4.3.nix b/pkgs/development/python-modules/wxpython/4.3.nix
index 89215dd3fb92..ca70e72972bc 100644
--- a/pkgs/development/python-modules/wxpython/4.3.nix
+++ b/pkgs/development/python-modules/wxpython/4.3.nix
@@ -15,7 +15,8 @@
 
   # runtime
   cairo,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   libGL,
   libGLU,
@@ -67,8 +68,8 @@ buildPythonPackage (finalAttrs: {
     wxwidgets_3_3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    gst-plugins-base
+    gstreamer
     libGL
     libGLU
     libsm
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index 5d252b40be05..d1f36a3a0c71 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -17,7 +17,9 @@
   freetype,
   glib,
   glib-networking,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
   harfbuzz,
   harfbuzzFull,
   hyphen,
@@ -151,9 +153,9 @@ let
       glib
       brotli
       libjxl'
-      gst_all_1.gst-plugins-bad
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
+      gst-plugins-bad
+      gst-plugins-base
+      gstreamer
       harfbuzz
       harfbuzzFull
       hyphen
diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index 7f4fa2cf75ce..c7a2c6c79bb6 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -2,7 +2,9 @@
   mkKdeDerivation,
   pkg-config,
   kirigami-addons,
-  gst_all_1,
+  gst-plugins-good,
+  gst-plugins-base,
+  gst-plugins-bad,
   frei0r,
 }:
 mkKdeDerivation {
@@ -11,9 +13,9 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     kirigami-addons
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
-    gst_all_1.gst-plugins-bad
+    gst-plugins-base
+    (gst-plugins-good.override { qt6Support = true; })
+    gst-plugins-bad
   ];
 
   qtWrapperArgs = [
diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index cf25e8d5ed1c..13ef52066fdc 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -20,7 +20,8 @@
   docbook-xsl-nons,
   docbook_xml_dtd_42,
   libxml2,
-  gst_all_1,
+  gstreamer,
+  gst-plugins-base,
   gtk3,
   enableCommandNotFound ? false,
   enableBashCompletion ? false,
@@ -51,8 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     polkit
     python3
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
+    gstreamer
+    gst-plugins-base
     gtk3
     jansson
     sqlite
