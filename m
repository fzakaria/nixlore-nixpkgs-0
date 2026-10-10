From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: drop references to config.pulseaudio
Date: Sat, 10 Oct 2026 18:16:12 +0000
Message-ID: <572569.patch.d1a831e0a48c@nixpkgs.nixlore.dev>
In-Reply-To: <572569@nixpkgs.nixlore.dev>
References: <572569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572569/commits/d1a831e0a48cf16ac750546d44205eb16c1eb0b5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a poorly defined (and untyped!) nixpkgs config option that is
applied in a random assortment of places. it is inconsistent,
confusingly breaks caching, is untested in most of the packages it is
used in, and is just a weird and confusing footgun as a global property.
accordingly, we drop all references to it while attempting to preserve
all existing behavior. this should be no rebuilds.

(frankly, many of these packages have a pile of override options that
seem utterly useless and and needlessly configurable, but here we just
aim to eradicate config.pulseaudio.)
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 pkgs/applications/video/obs-studio/default.nix            | 2 +-
 pkgs/applications/virtualization/virtualbox/default.nix   | 2 +-
 pkgs/by-name/ae/aegisub/package.nix                       | 3 +--
 pkgs/by-name/bl/blueman/package.nix                       | 3 +--
 pkgs/by-name/cm/cmus/package.nix                          | 3 +--
 pkgs/by-name/de/deadbeef/package.nix                      | 3 +--
 pkgs/by-name/gu/guvcview/package.nix                      | 3 +--
 pkgs/by-name/ke/kew/package.nix                           | 3 +--
 pkgs/by-name/li/libao/package.nix                         | 3 +--
 pkgs/by-name/li/libmatemixer/package.nix                  | 3 +--
 pkgs/by-name/li/libopenmpt/package.nix                    | 3 +--
 pkgs/by-name/li/librespot/package.nix                     | 3 +--
 pkgs/by-name/ma/mate-settings-daemon/package.nix          | 7 +++----
 pkgs/by-name/mi/mimic/package.nix                         | 6 +-----
 pkgs/by-name/mp/mplayer/package.nix                       | 2 +-
 pkgs/by-name/mp/mpv-unwrapped/package.nix                 | 3 +--
 pkgs/by-name/nc/ncspot/package.nix                        | 3 +--
 pkgs/by-name/ow/owntone/package.nix                       | 2 +-
 pkgs/by-name/pc/pcaudiolib/package.nix                    | 3 +--
 pkgs/by-name/po/polybar/package.nix                       | 3 +--
 pkgs/by-name/re/reaper/package.nix                        | 3 +--
 pkgs/by-name/rt/rtaudio_5/package.nix                     | 3 +--
 pkgs/by-name/rt/rtaudio_6/package.nix                     | 3 +--
 pkgs/by-name/sc/scream/package.nix                        | 3 +--
 pkgs/by-name/sd/sdl3/package.nix                          | 4 +---
 pkgs/by-name/sn/snapcast/package.nix                      | 3 +--
 pkgs/by-name/sp/space-station-14-launcher/package.nix     | 3 +--
 pkgs/by-name/sp/spotifyd/package.nix                      | 3 +--
 pkgs/os-specific/linux/conky/default.nix                  | 3 +--
 pkgs/top-level/all-packages.nix                           | 2 +-
 pkgs/top-level/wine-packages.nix                          | 2 +-
 32 files changed, 34 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a5cdba78de1a..531a99487c85 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -136,7 +136,7 @@ let
           alsa-lib
           zlib
         ]
-        ++ lib.optional (config.pulseaudio or (!isDarwin)) libpulseaudio
+        ++ lib.optional (!isDarwin) libpulseaudio
         ++ lib.optional withALSA alsa-lib
         ++ lib.optional withSndio sndio
         ++ lib.optional withJACK libjack2
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index a4c44e3fd0a3..6e5a8610d5c5 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -37,7 +37,7 @@
   python3,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   browserSupport ? true,
   cef-binary,
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 90c46104925e..09a245f9fe1d 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -55,7 +55,7 @@
   python3,
   extensionPack ? null,
   fakeroot,
-  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   enableHardening ? false,
   headless ? false,
diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 1db59dc618fa..825bb3107630 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -3,7 +3,6 @@
   alsa-lib,
   boost,
   meson,
-  config,
   expat,
   fetchFromGitHub,
   ffmpeg,
@@ -35,7 +34,7 @@
   alsaSupport ? stdenv.hostPlatform.isLinux,
   openalSupport ? true,
   portaudioSupport ? true,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   spellcheckSupport ? true,
   useBundledLuaJIT ? false,
 }:
diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index 04c99c31bff2..9a3eeae334e4 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   stdenv,
   lib,
   fetchurl,
@@ -18,7 +17,7 @@
   wrapGAppsHook3,
   gobject-introspection,
   networkmanager,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withPulseAudio ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   procps,
 }:
diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
index 233094059e51..ab1d92cca55f 100644
--- a/pkgs/by-name/cm/cmus/package.nix
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -18,7 +17,7 @@
   libsamplerate ? null,
   ossSupport ? false,
   alsa-oss ? null,
-  pulseaudioSupport ? config.pulseaudio or false,
+  pulseaudioSupport ? false,
   libpulseaudio ? null,
   sndioSupport ? false,
   sndio ? null,
diff --git a/pkgs/by-name/de/deadbeef/package.nix b/pkgs/by-name/de/deadbeef/package.nix
index 919017ab9d6b..031cf0431c4c 100644
--- a/pkgs/by-name/de/deadbeef/package.nix
+++ b/pkgs/by-name/de/deadbeef/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  config,
   clangStdenv,
   fetchFromGitHub,
   autoreconfHook,
@@ -46,7 +45,7 @@
   # output plugins
   alsaSupport ? true,
   alsa-lib,
-  pulseSupport ? config.pulseaudio or true,
+  pulseSupport ? true,
   libpulseaudio,
   pipewireSupport ? true,
   pipewire,
diff --git a/pkgs/by-name/gu/guvcview/package.nix b/pkgs/by-name/gu/guvcview/package.nix
index 2457a0b0c224..4ed10d297773 100644
--- a/pkgs/by-name/gu/guvcview/package.nix
+++ b/pkgs/by-name/gu/guvcview/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchurl,
@@ -16,7 +15,7 @@
   gsl,
   libpng,
   sfml_2,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   useQt ? false,
   libsForQt5,
diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index d2ac899b0c5a..e6e768716170 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   alsa-lib,
@@ -24,7 +23,7 @@
 
   withALSA ? stdenv.hostPlatform.isLinux,
   withJACK ? false,
-  withPulseaudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withPulseaudio ? stdenv.hostPlatform.isLinux,
 }:
 
 let
diff --git a/pkgs/by-name/li/libao/package.nix b/pkgs/by-name/li/libao/package.nix
index 5f719fa6a9d8..847a6db4abf3 100644
--- a/pkgs/by-name/li/libao/package.nix
+++ b/pkgs/by-name/li/libao/package.nix
@@ -8,8 +8,7 @@
   libpulseaudio,
   alsa-lib,
   libcap,
-  config,
-  usePulseAudio ? config.pulseaudio or (lib.meta.availableOn stdenv.hostPlatform libpulseaudio),
+  usePulseAudio ? lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/li/libmatemixer/package.nix b/pkgs/by-name/li/libmatemixer/package.nix
index b0484fb9ed54..b0d00693b6f5 100644
--- a/pkgs/by-name/li/libmatemixer/package.nix
+++ b/pkgs/by-name/li/libmatemixer/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchurl,
@@ -9,7 +8,7 @@
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
   udev,
-  pulseaudioSupport ? config.pulseaudio or true,
+  pulseaudioSupport ? true,
   libpulseaudio,
   ossSupport ? false,
   gitUpdater,
diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 9a86591884f4..3c8a02b43eeb 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchurl,
@@ -11,7 +10,7 @@
   portaudio,
   libsndfile,
   flac,
-  usePulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  usePulseAudio ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
 }:
 
diff --git a/pkgs/by-name/li/librespot/package.nix b/pkgs/by-name/li/librespot/package.nix
index 8c4a3e7f498f..34702a242f25 100644
--- a/pkgs/by-name/li/librespot/package.nix
+++ b/pkgs/by-name/li/librespot/package.nix
@@ -11,9 +11,8 @@
   alsa-plugins,
   withPortAudio ? stdenv.hostPlatform.isDarwin,
   portaudio,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withPulseAudio ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
-  config,
   withRodio ? true,
   withAvahi ? false,
   withMDNS ? true,
diff --git a/pkgs/by-name/ma/mate-settings-daemon/package.nix b/pkgs/by-name/ma/mate-settings-daemon/package.nix
index d7083fc8ab21..fb85bdf3875c 100644
--- a/pkgs/by-name/ma/mate-settings-daemon/package.nix
+++ b/pkgs/by-name/ma/mate-settings-daemon/package.nix
@@ -15,7 +15,6 @@
   dconf,
   gtk3,
   mate-desktop,
-  pulseaudioSupport ? stdenv.config.pulseaudio or true,
   libpulseaudio,
   wrapGAppsHook3,
   gitUpdater,
@@ -53,10 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     dconf
     mate-desktop
-  ]
-  ++ lib.optional pulseaudioSupport libpulseaudio;
+    libpulseaudio
+  ];
 
-  configureFlags = lib.optional pulseaudioSupport "--enable-pulse";
+  configureFlags = [ "--enable-pulse" ];
 
   env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
diff --git a/pkgs/by-name/mi/mimic/package.nix b/pkgs/by-name/mi/mimic/package.nix
index 943961ba334f..dd572a43ffba 100644
--- a/pkgs/by-name/mi/mimic/package.nix
+++ b/pkgs/by-name/mi/mimic/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   autoreconfHook,
@@ -12,8 +11,6 @@
   libtool,
   icu,
   pcre2,
-  pulseaudioSupport ? config.pulseaudio or false,
-  libpulseaudio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,8 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     icu
     pcre2
-  ]
-  ++ lib.optional pulseaudioSupport libpulseaudio;
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString [
     # Needed with GCC 12
diff --git a/pkgs/by-name/mp/mplayer/package.nix b/pkgs/by-name/mp/mplayer/package.nix
index 85571913e788..9d201f53d441 100644
--- a/pkgs/by-name/mp/mplayer/package.nix
+++ b/pkgs/by-name/mp/mplayer/package.nix
@@ -53,7 +53,7 @@
   x264,
   jackaudioSupport ? config.mplayer.jackaudioSupport or false,
   libjack2,
-  pulseSupport ? config.pulseaudio or false,
+  pulseSupport ? config.mplayer.pulseSupport or false,
   libpulseaudio,
   bs2bSupport ? config.mplayer.bs2bSupport or false,
   libbs2b,
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index ffa66bb6174d..08d2c7e05857 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -5,7 +5,6 @@
   alsa-lib,
   bash,
   buildPackages,
-  config,
   docutils,
   fetchFromGitHub,
   ffmpeg,
@@ -75,7 +74,7 @@
   javascriptSupport ? true,
   openalSupport ? true,
   pipewireSupport ? !stdenv.hostPlatform.isDarwin,
-  pulseSupport ? config.pulseaudio or (!stdenv.hostPlatform.isDarwin),
+  pulseSupport ? !stdenv.hostPlatform.isDarwin,
   rubberbandSupport ? true,
   sdl2Support ? false,
   sixelSupport ? false,
diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index b8f05cbfa193..5d7a2f0e2b7a 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   alsa-lib,
-  config,
   dbus,
   fetchFromGitHub,
   libpulseaudio,
@@ -24,7 +23,7 @@
   withNotify ? true,
   withPancurses ? false,
   withPortAudio ? stdenv.hostPlatform.isDarwin,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withPulseAudio ? stdenv.hostPlatform.isLinux,
   withRodio ? false,
   withShareSelection ? false,
   withTermion ? false,
diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
index d603323fe55a..c369553262e3 100644
--- a/pkgs/by-name/ow/owntone/package.nix
+++ b/pkgs/by-name/ow/owntone/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 
   chromecastSupport ? config.chromecast or stdenv.hostPlatform.isLinux,
-  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseSupport ? stdenv.hostPlatform.isLinux,
 
   avahi,
   curl,
diff --git a/pkgs/by-name/pc/pcaudiolib/package.nix b/pkgs/by-name/pc/pcaudiolib/package.nix
index 2b4c092eec1d..7601dc433f4d 100644
--- a/pkgs/by-name/pc/pcaudiolib/package.nix
+++ b/pkgs/by-name/pc/pcaudiolib/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -11,7 +10,7 @@
   pkg-config,
   portaudio,
   which,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index acf7844ef769..b170de53c6f6 100644
--- a/pkgs/by-name/po/polybar/package.nix
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   cairo,
   cmake,
   fetchFromGitHub,
@@ -35,7 +34,7 @@
   alsaSupport ? true,
   githubSupport ? false,
   mpdSupport ? false,
-  pulseSupport ? config.pulseaudio or false,
+  pulseSupport ? false,
   iwSupport ? false,
   nlSupport ? true,
   i3Support ? false,
diff --git a/pkgs/by-name/re/reaper/package.nix b/pkgs/by-name/re/reaper/package.nix
index 1f4ecf15feec..80861aef06f8 100644
--- a/pkgs/by-name/re/reaper/package.nix
+++ b/pkgs/by-name/re/reaper/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchurl,
@@ -22,7 +21,7 @@
 
   jackSupport ? stdenv.hostPlatform.isLinux,
   jackLibrary ? libjack2, # Another option is "pipewire.jack"
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
 }:
 
diff --git a/pkgs/by-name/rt/rtaudio_5/package.nix b/pkgs/by-name/rt/rtaudio_5/package.nix
index 54fdcb5fb57d..7fdb086856ba 100644
--- a/pkgs/by-name/rt/rtaudio_5/package.nix
+++ b/pkgs/by-name/rt/rtaudio_5/package.nix
@@ -1,13 +1,12 @@
 {
   stdenv,
   lib,
-  config,
   fetchFromGitHub,
   cmake,
   pkg-config,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   jackSupport ? true,
   libjack2,
diff --git a/pkgs/by-name/rt/rtaudio_6/package.nix b/pkgs/by-name/rt/rtaudio_6/package.nix
index b1da7ea2825a..7518d8e3360b 100644
--- a/pkgs/by-name/rt/rtaudio_6/package.nix
+++ b/pkgs/by-name/rt/rtaudio_6/package.nix
@@ -1,14 +1,13 @@
 {
   stdenv,
   lib,
-  config,
   fetchFromGitHub,
   testers,
   cmake,
   pkg-config,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   jackSupport ? true,
   libjack2,
diff --git a/pkgs/by-name/sc/scream/package.nix b/pkgs/by-name/sc/scream/package.nix
index f65485c7f68c..7a6eb8ab24b3 100644
--- a/pkgs/by-name/sc/scream/package.nix
+++ b/pkgs/by-name/sc/scream/package.nix
@@ -1,13 +1,12 @@
 {
   stdenv,
   lib,
-  config,
   fetchFromGitHub,
   cmake,
   pkg-config,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  pulseSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   jackSupport ? false,
   libjack2,
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 17ff96986f99..4192c0d785a0 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  config,
   alsa-lib,
   cmake,
   dbus,
@@ -54,8 +53,7 @@
   libusbSupport ? stdenv.hostPlatform.isLinux,
   openglSupport ? lib.meta.availableOn stdenv.hostPlatform libGL,
   pipewireSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
-  pulseaudioSupport ?
-    config.pulseaudio or stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
   sndioSupport ? false,
   traySupport ? true,
   vulkanSupport ? true,
diff --git a/pkgs/by-name/sn/snapcast/package.nix b/pkgs/by-name/sn/snapcast/package.nix
index aeb8f11e5209..c2d723fc17d5 100644
--- a/pkgs/by-name/sn/snapcast/package.nix
+++ b/pkgs/by-name/sn/snapcast/package.nix
@@ -16,8 +16,7 @@
   soxr,
   aixlog,
   popl,
-  config,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   pipewire,
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 5f835da1aa7b..e0767cfe90fb 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  config,
   nix-update-script,
   buildDotnetModule,
   dotnetCorePackages,
@@ -32,7 +31,7 @@
   alsaSupport ? stdenv.hostPlatform.isLinux,
   jackSupport ? stdenv.hostPlatform.isLinux,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
   soundfont-fluid,
 
   # Path to set ROBUST_SOUNDFONT_OVERRIDE to, essentially the default soundfont used.
diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index 295b34fcda6f..28cc2ea67296 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  config,
   alsa-lib,
   cmake,
   dbus,
@@ -18,7 +17,7 @@
   withJack ? stdenv.hostPlatform.isLinux,
   withMpris ? stdenv.hostPlatform.isLinux,
   withPortAudio ? stdenv.hostPlatform.isDarwin,
-  withPulseAudio ? config.pulseaudio or stdenv.hostPlatform.isLinux,
+  withPulseAudio ? stdenv.hostPlatform.isLinux,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 04e634739465..cd6f2ae76bba 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -56,7 +55,7 @@
   wirelesstools ? null,
   nvidiaSupport ? false,
   libXNVCtrl ? null,
-  pulseSupport ? config.pulseaudio or false,
+  pulseSupport ? false,
   libpulseaudio ? null,
 
   curlSupport ? true,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2365d6f1aadd..35279e518ce3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8818,7 +8818,7 @@ with pkgs;
   murmur =
     (callPackages ../applications/networking/mumble {
       avahi = avahi-compat;
-      pulseSupport = config.pulseaudio or false;
+      pulseSupport = false;
       iceSupport = config.murmur.iceSupport or true;
     }).murmur;
 
diff --git a/pkgs/top-level/wine-packages.nix b/pkgs/top-level/wine-packages.nix
index 4c47e4443850..7a7cd07cf97f 100644
--- a/pkgs/top-level/wine-packages.nix
+++ b/pkgs/top-level/wine-packages.nix
@@ -34,7 +34,7 @@ lib.makeExtensible (
       cairoSupport = stdenv.hostPlatform.isLinux;
       cursesSupport = true;
       saneSupport = stdenv.hostPlatform.isLinux;
-      pulseaudioSupport = config.pulseaudio or stdenv.hostPlatform.isLinux;
+      pulseaudioSupport = stdenv.hostPlatform.isLinux;
       udevSupport = stdenv.hostPlatform.isLinux;
       xineramaSupport = stdenv.hostPlatform.isLinux;
       sdlSupport = true;
