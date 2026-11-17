From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: rename sox to sox_ng and update dependents
Date: Tue, 17 Nov 2026 05:55:09 +0000
Message-ID: <589343.patch.c80d3bc545f7@nixpkgs.nixlore.dev>
In-Reply-To: <589343@nixpkgs.nixlore.dev>
References: <589343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589343/commits/c80d3bc545f7c803ccde17f247b4a7b136100c4a
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sox is now an alias to sox_ng for backwards compatibility. All
dependents, including the NixOS modules/tests and the Haskell soxlib
package, now reference sox_ng directly.
---
 nixos/modules/services/web-apps/rutorrent.nix |  2 +-
 nixos/tests/pulseaudio.nix                    | 10 +-
 pkgs/by-name/an/animeko/package.nix           |  4 +-
 pkgs/by-name/bp/bpm-tools/package.nix         |  4 +-
 pkgs/by-name/ca/caudec/package.nix            |  4 +-
 pkgs/by-name/cr/crip/package.nix              |  4 +-
 pkgs/by-name/dv/dvd-slideshow/package.nix     |  4 +-
 pkgs/by-name/es/espeakedit/package.nix        |  4 +-
 pkgs/by-name/fl/flacon/package.nix            |  4 +-
 pkgs/by-name/fl/flowblade/package.nix         |  4 +-
 pkgs/by-name/gs/gspeech/package.nix           |  6 +-
 pkgs/by-name/im/imagination/package.nix       |  6 +-
 pkgs/by-name/lp/lpcnet/package.nix            |  4 +-
 pkgs/by-name/ly/lyrebird/package.nix          |  6 +-
 pkgs/by-name/mi/mimir-sleep/package.nix       |  4 +-
 pkgs/by-name/mk/mkchromecast/package.nix      |  4 +-
 pkgs/by-name/ml/mlt/package.nix               |  4 +-
 pkgs/by-name/mu/multimon-ng/package.nix       |  4 +-
 pkgs/by-name/op/openwebrx/package.nix         |  4 +-
 pkgs/by-name/po/pocketsphinx/package.nix      |  4 +-
 pkgs/by-name/re/red-trul/package.nix          |  4 +-
 pkgs/by-name/re/redoflacs/package.nix         |  4 +-
 pkgs/by-name/ro/roc-toolkit/package.nix       |  4 +-
 pkgs/by-name/sl/slimserver/package.nix        |  4 +-
 pkgs/by-name/sm/smoked-salmon/package.nix     |  4 +-
 pkgs/by-name/sn/snis-unwrapped/package.nix    |  8 +-
 .../0001-musl-rewind-pipe-workaround.patch    | 24 -----
 pkgs/by-name/so/sox/package.nix               | 93 -------------------
 pkgs/by-name/tr/trunk-recorder/package.nix    |  4 +-
 pkgs/by-name/ua/uade/package.nix              |  6 +-
 pkgs/by-name/vo/vors/package.nix              |  6 +-
 pkgs/by-name/wh/whipper/package.nix           |  4 +-
 pkgs/by-name/zr/zrythm/package.nix            |  4 +-
 .../haskell-modules/hackage-packages.nix      |  2 +-
 pkgs/development/libraries/spandsp/common.nix |  4 +-
 .../python-modules/scapy/default.nix          |  4 +-
 .../python-modules/torchaudio/bin.nix         |  4 +-
 pkgs/kde/gear/k3b/default.nix                 |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 39 files changed, 81 insertions(+), 197 deletions(-)
 delete mode 100644 pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
 delete mode 100644 pkgs/by-name/so/sox/package.nix

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index f36c0341aa9b..ec3f418b6043 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -18,7 +18,7 @@ let
     ];
     rss = [ curl ];
     mediainfo = [ mediainfo ];
-    spectrogram = [ sox ];
+    spectrogram = [ sox_ng ];
     screenshots = [ ffmpeg ];
   };
 
diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index cb19a3436dc5..4f605afa014e 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -14,17 +14,17 @@ let
 
         makeTestPlay =
           key:
-          { sox, alsa-utils }:
+          { sox_ng, alsa-utils }:
           pkgs.writeScriptBin key ''
             set -euxo pipefail
-            ${sox}/bin/play ${testFile}
-            ${sox}/bin/sox ${testFile} -t wav - | ${alsa-utils}/bin/aplay
+            ${sox_ng}/bin/play ${testFile}
+            ${sox_ng}/bin/sox ${testFile} -t wav - | ${alsa-utils}/bin/aplay
             touch /tmp/${key}_success
           '';
 
         testers = builtins.mapAttrs makeTestPlay {
-          testPlay = { inherit (pkgs) sox alsa-utils; };
-          testPlay32 = { inherit (pkgs.pkgsi686Linux) sox alsa-utils; };
+          testPlay = { inherit (pkgs) sox_ng alsa-utils; };
+          testPlay32 = { inherit (pkgs.pkgsi686Linux) sox_ng alsa-utils; };
         };
       in
       {
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 5dd297d61972..94dabb06669e 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -59,7 +59,7 @@
   libmtp,
   speexdsp,
   libsamplerate,
-  sox,
+  sox_ng,
   libmad,
   libnotify,
   taglib_1,
@@ -210,7 +210,7 @@ stdenv.mkDerivation (finalAttrs: {
     libspatialaudio
     speexdsp
     libsamplerate
-    sox
+    sox_ng
     libmad
     libnotify
     zvbi
diff --git a/pkgs/by-name/bp/bpm-tools/package.nix b/pkgs/by-name/bp/bpm-tools/package.nix
index eb3cc603ac42..fef277514a40 100644
--- a/pkgs/by-name/bp/bpm-tools/package.nix
+++ b/pkgs/by-name/bp/bpm-tools/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchurl,
   gnuplot,
-  sox,
+  sox_ng,
   flac,
   id3v2,
   vorbis-tools,
@@ -13,7 +13,7 @@
 let
   path = lib.makeBinPath [
     gnuplot
-    sox
+    sox_ng
     flac
     id3v2
     vorbis-tools
diff --git a/pkgs/by-name/ca/caudec/package.nix b/pkgs/by-name/ca/caudec/package.nix
index 06b8c8622a28..21e4eea6aae7 100644
--- a/pkgs/by-name/ca/caudec/package.nix
+++ b/pkgs/by-name/ca/caudec/package.nix
@@ -9,7 +9,7 @@
   lame,
   opus-tools,
   procps,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           bc
           findutils
-          sox
+          sox_ng
           procps
           opus-tools
           lame
diff --git a/pkgs/by-name/cr/crip/package.nix b/pkgs/by-name/cr/crip/package.nix
index 49d04ef34b3c..3cd0044f343d 100644
--- a/pkgs/by-name/cr/crip/package.nix
+++ b/pkgs/by-name/cr/crip/package.nix
@@ -12,7 +12,7 @@
   flac,
   gnugrep,
   nano,
-  sox,
+  sox_ng,
   vorbis-tools,
   vorbisgain,
   which,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     eject
     flac
     gnugrep
-    sox
+    sox_ng
     vorbis-tools
     vorbisgain
     which
diff --git a/pkgs/by-name/dv/dvd-slideshow/package.nix b/pkgs/by-name/dv/dvd-slideshow/package.nix
index afa9376e32fb..ced9a56cf77b 100644
--- a/pkgs/by-name/dv/dvd-slideshow/package.nix
+++ b/pkgs/by-name/dv/dvd-slideshow/package.nix
@@ -9,7 +9,7 @@
   imagemagick,
   lame,
   mjpegtools,
-  sox,
+  sox_ng,
   vorbis-tools,
   runtimeShell,
 }:
@@ -22,7 +22,7 @@ let
     imagemagick
     lame
     mjpegtools
-    sox
+    sox_ng
     vorbis-tools
   ];
 
diff --git a/pkgs/by-name/es/espeakedit/package.nix b/pkgs/by-name/es/espeakedit/package.nix
index a0bc6e1d3b65..e0bcab408923 100644
--- a/pkgs/by-name/es/espeakedit/package.nix
+++ b/pkgs/by-name/es/espeakedit/package.nix
@@ -6,7 +6,7 @@
   unzip,
   portaudio,
   wxwidgets_3_2,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fixup paths (file names from above espeak-configurable* patches)
     for file in src/compiledata.cpp src/readclause.cpp src/speech.h; do
-        sed -e "s|@sox@|${sox}/bin/sox|" \
+        sed -e "s|@sox@|${sox_ng}/bin/sox|" \
             -e "s|@prefix@|$out|" \
             -i "$file"
     done
diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
index 2040c46baca1..98ed2ec59f0f 100644
--- a/pkgs/by-name/fl/flacon/package.nix
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -15,7 +15,7 @@
   wavpack,
   vorbisgain,
   monkeys-audio,
-  sox,
+  sox_ng,
   gtk3,
   qt6,
   ttaenc,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       wavpack
       monkeys-audio
       vorbisgain
-      sox
+      sox_ng
     ]
     ++ lib.optional withFaac faac
   );
diff --git a/pkgs/by-name/fl/flowblade/package.nix b/pkgs/by-name/fl/flowblade/package.nix
index 344a23a7c4c6..008ad618a61e 100644
--- a/pkgs/by-name/fl/flowblade/package.nix
+++ b/pkgs/by-name/fl/flowblade/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   ffmpeg,
   frei0r,
-  sox,
+  sox_ng,
   gtk3,
   python3,
   ladspaPlugins,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ffmpeg
     frei0r
-    sox
+    sox_ng
     gtk3
     ladspaPlugins
     (python3.withPackages (
diff --git a/pkgs/by-name/gs/gspeech/package.nix b/pkgs/by-name/gs/gspeech/package.nix
index 38ee7d01a748..f3d331c9be85 100644
--- a/pkgs/by-name/gs/gspeech/package.nix
+++ b/pkgs/by-name/gs/gspeech/package.nix
@@ -16,7 +16,7 @@
   gst_all_1,
   makeWrapper,
   picotts,
-  sox,
+  sox_ng,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -66,13 +66,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     wrapProgram $out/bin/gspeech --prefix PATH : ${
       lib.makeBinPath [
         picotts
-        sox
+        sox_ng
       ]
     }
     wrapProgram $out/bin/gspeech-cli --prefix PATH : ${
       lib.makeBinPath [
         picotts
-        sox
+        sox_ng
       ]
     }
   '';
diff --git a/pkgs/by-name/im/imagination/package.nix b/pkgs/by-name/im/imagination/package.nix
index 3f11a82fedb1..575b1692d658 100644
--- a/pkgs/by-name/im/imagination/package.nix
+++ b/pkgs/by-name/im/imagination/package.nix
@@ -10,7 +10,7 @@
   intltool,
   libxslt,
   pkg-config,
-  sox,
+  sox_ng,
   wrapGAppsHook3,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg-full
     glib
     gtk3
-    sox
+    sox_ng
   ];
 
   preBuild = ''
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
        --prefix PATH : "${
          lib.makeBinPath [
            ffmpeg-full
-           sox
+           sox_ng
          ]
        }"
     )
diff --git a/pkgs/by-name/lp/lpcnet/package.nix b/pkgs/by-name/lp/lpcnet/package.nix
index 995976616ca1..5b988a417e32 100644
--- a/pkgs/by-name/lp/lpcnet/package.nix
+++ b/pkgs/by-name/lp/lpcnet/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   cmake,
   codec2,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     # not on aarch64-linux, although the relevant test is not enabled
     # conditionally, see:
     # https://github.com/drowe67/LPCNet/blob/c8e51ac5e2fe674849cb53e7da44689b572cc246/CMakeLists.txt#L220-L225
-    sox
+    sox_ng
   ];
 
   meta = {
diff --git a/pkgs/by-name/ly/lyrebird/package.nix b/pkgs/by-name/ly/lyrebird/package.nix
index 264cdc3df79a..0d2ef4db0029 100644
--- a/pkgs/by-name/ly/lyrebird/package.nix
+++ b/pkgs/by-name/ly/lyrebird/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   gobject-introspection,
   copyDesktopItems,
-  sox,
+  sox_ng,
   pulseaudio,
 }:
 
@@ -38,7 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     gtk3
-    sox
+    sox_ng
   ];
 
   dontWrapGApps = true;
@@ -46,7 +46,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=(
       '--prefix' 'PATH' ':' '${
         lib.makeBinPath [
-          sox
+          sox_ng
           pulseaudio
         ]
       }'
diff --git a/pkgs/by-name/mi/mimir-sleep/package.nix b/pkgs/by-name/mi/mimir-sleep/package.nix
index 2dc556daa1c2..27fbc3160640 100644
--- a/pkgs/by-name/mi/mimir-sleep/package.nix
+++ b/pkgs/by-name/mi/mimir-sleep/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
   bashNonInteractive,
   gawk,
-  sox,
+  sox_ng,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           gawk
-          sox
+          sox_ng
         ]
       }
 
diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
index acea546b56d8..9eaa1ec52558 100644
--- a/pkgs/by-name/mk/mkchromecast/package.nix
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
-  sox,
+  sox_ng,
   flac,
   lame,
   ffmpeg,
@@ -19,7 +19,7 @@
 let
   packages = [
     vorbis-tools
-    sox
+    sox_ng
     flac
     lame
     opus-tools
diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index 3c69414ef42f..5b436315ab59 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -29,7 +29,7 @@
   rnnoise,
   rtaudio,
   rubberband,
-  sox,
+  sox_ng,
   vid-stab,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     rnnoise
     rtaudio
     rubberband
-    sox
+    sox_ng
     vid-stab
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/mu/multimon-ng/package.nix b/pkgs/by-name/mu/multimon-ng/package.nix
index 128c5e1977eb..66ad0ff82e80 100644
--- a/pkgs/by-name/mu/multimon-ng/package.nix
+++ b/pkgs/by-name/mu/multimon-ng/package.nix
@@ -6,7 +6,7 @@
   libpulseaudio,
   libx11,
   makeWrapper,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    wrapProgram $out/bin/multimon-ng --prefix PATH : "${lib.makeBinPath [ sox ]}"
+    wrapProgram $out/bin/multimon-ng --prefix PATH : "${lib.makeBinPath [ sox_ng ]}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
index 6ceb2dcb78e1..7e7b21937396 100644
--- a/pkgs/by-name/op/openwebrx/package.nix
+++ b/pkgs/by-name/op/openwebrx/package.nix
@@ -11,7 +11,7 @@
   soapysdr-with-plugins,
   csdr,
   direwolf,
-  sox,
+  sox_ng,
   wsjtx,
   codecserver,
   versionCheckHook,
@@ -111,7 +111,7 @@ python3Packages.buildPythonApplication rec {
       soapysdr-with-plugins
       owrx_connector
       direwolf
-      sox
+      sox_ng
       wsjtx
       codecserver
     ];
diff --git a/pkgs/by-name/po/pocketsphinx/package.nix b/pkgs/by-name/po/pocketsphinx/package.nix
index caa8e1f85b48..9f8bebdcd094 100644
--- a/pkgs/by-name/po/pocketsphinx/package.nix
+++ b/pkgs/by-name/po/pocketsphinx/package.nix
@@ -10,7 +10,7 @@
   perl,
   pkg-config,
   testers,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     perl
-    sox
+    sox_ng
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
diff --git a/pkgs/by-name/re/red-trul/package.nix b/pkgs/by-name/re/red-trul/package.nix
index 9fbe34d9d9f0..9bd7928d4593 100644
--- a/pkgs/by-name/re/red-trul/package.nix
+++ b/pkgs/by-name/re/red-trul/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   flac2mp3,
   ffmpeg,
-  sox,
+  sox_ng,
 }:
 
 let
   runtimeDeps = [
     ffmpeg
     flac2mp3
-    sox
+    sox_ng
   ];
 in
 buildNpmPackage (finalAttrs: {
diff --git a/pkgs/by-name/re/redoflacs/package.nix b/pkgs/by-name/re/redoflacs/package.nix
index c241bc75d670..a226cb42bd85 100644
--- a/pkgs/by-name/re/redoflacs/package.nix
+++ b/pkgs/by-name/re/redoflacs/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   installShellFiles,
   flac,
-  sox,
+  sox_ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           flac
-          sox
+          sox_ng
         ]
       }
   '';
diff --git a/pkgs/by-name/ro/roc-toolkit/package.nix b/pkgs/by-name/ro/roc-toolkit/package.nix
index 268ddd4bb1f6..40ee10c1fccb 100644
--- a/pkgs/by-name/ro/roc-toolkit/package.nix
+++ b/pkgs/by-name/ro/roc-toolkit/package.nix
@@ -17,7 +17,7 @@
   opensslSupport ? true,
   openssl,
   soxSupport ? true,
-  sox,
+  sox_ng,
   libsndfileSupport ? true,
   libsndfile,
 }:
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libunwindSupport libunwind
   ++ lib.optional pulseaudioSupport libpulseaudio
   ++ lib.optional opensslSupport openssl
-  ++ lib.optional soxSupport sox
+  ++ lib.optional soxSupport sox_ng
   ++ lib.optional libsndfileSupport libsndfile;
 
   sconsFlags =
diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index c75292630cd8..c198b312f639 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -9,7 +9,7 @@
   nix-update-script,
   nixosTests,
   perlPackages,
-  sox,
+  sox_ng,
   stdenv,
   wavpack,
   zlib,
@@ -22,7 +22,7 @@ let
       lame
       flac
       faad2
-      sox
+      sox_ng
       wavpack
     ]
     ++ (lib.optional stdenv.hostPlatform.isLinux monkeys-audio)
diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index 20b951190ae2..f2fff114e03d 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -6,7 +6,7 @@
   lame,
   mp3val,
   python3Packages,
-  sox,
+  sox_ng,
 }:
 let
   runtimeDeps = [
@@ -14,7 +14,7 @@ let
     flac
     lame
     mp3val
-    sox
+    sox_ng
   ];
 in
 python3Packages.buildPythonApplication (finalAttrs: {
diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index e92f139dfafe..3ef1412c9ee2 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -17,7 +17,7 @@
   picotts,
   alsa-utils,
   espeak-classic,
-  sox,
+  sox_ng,
   libopus,
   openscad,
   libxcrypt-legacy,
@@ -43,10 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
       --replace-fail "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
     substituteInPlace snis_text_to_speech.sh \
-      --replace-fail "pico2wave" "${sox}/bin/pico2wave" \
+      --replace-fail "pico2wave" "${sox_ng}/bin/pico2wave" \
       --replace-fail "espeak" "${espeak-classic}/bin/espeak" \
       --replace-fail "aplay" "${alsa-utils}/bin/aplay" \
-      --replace-fail "play" "${sox}/bin/play" \
+      --replace-fail "play" "${sox_ng}/bin/play" \
       --replace-fail "/bin/rm" "${coreutils}/bin/rm"
   '';
 
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     glew
     openssl
     picotts
-    sox
+    sox_ng
     alsa-utils
     libopus
     libxcrypt-legacy
diff --git a/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch b/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
deleted file mode 100644
index 6aacbcc65bcb..000000000000
--- a/pkgs/by-name/so/sox/0001-musl-rewind-pipe-workaround.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From e7446c9bcb47674c9d0ee3b5bab129e9b86eb1c9 Mon Sep 17 00:00:00 2001
-From: Walter Franzini <walter.franzini@gmail.com>
-Date: Fri, 7 Jun 2019 17:57:11 +0200
-Subject: [PATCH] musl does not support rewind pipe, make it build anyway
-
----
- src/formats.c | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/src/formats.c b/src/formats.c
-index f3efe764..477bf451 100644
---- a/src/formats.c
-+++ b/src/formats.c
-@@ -424,7 +424,6 @@ static void UNUSED rewind_pipe(FILE * fp)
-   /* To fix this #error, either simply remove the #error line and live without
-    * file-type detection with pipes, or add support for your compiler in the
-    * lines above.  Test with cat monkey.wav | ./sox --info - */
--  #error FIX NEEDED HERE
-   #define NO_REWIND_PIPE
-   (void)fp;
- #endif
--- 
-2.19.2
-
diff --git a/pkgs/by-name/so/sox/package.nix b/pkgs/by-name/so/sox/package.nix
deleted file mode 100644
index b85d62ad34a2..000000000000
--- a/pkgs/by-name/so/sox/package.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  autoconf-archive,
-  pkg-config,
-  enableAlsa ? true,
-  alsa-lib,
-  enableLibao ? true,
-  libao,
-  enableLame ? config.sox.enableLame or false,
-  lame,
-  enableLibmad ? true,
-  libmad,
-  enableLibogg ? true,
-  libogg,
-  libvorbis,
-  enableOpusfile ? true,
-  opusfile,
-  enableFLAC ? true,
-  flac,
-  enablePNG ? true,
-  libpng,
-  enableLibsndfile ? true,
-  libsndfile,
-  enableWavpack ? true,
-  wavpack,
-  # amrnb and amrwb are unfree, disabled by default
-  enableAMR ? false,
-  amrnb,
-  amrwb,
-  enableLibpulseaudio ?
-    stdenv.hostPlatform.isLinux && lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
-  libpulseaudio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sox";
-  version = "14.4.2-unstable-2021-05-09";
-
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/sox/code";
-    rev = "42b3557e13e0fe01a83465b672d89faddbe65f49";
-    hash = "sha256-9cpOwio69GvzVeDq79BSmJgds9WU5kA/KUlAkHcpN5c=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-    "man"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-  ];
-
-  patches = [ ./0001-musl-rewind-pipe-workaround.patch ];
-
-  buildInputs =
-    lib.optional (enableAlsa && stdenv.hostPlatform.isLinux) alsa-lib
-    ++ lib.optional enableLibao libao
-    ++ lib.optional enableLame lame
-    ++ lib.optional enableLibmad libmad
-    ++ lib.optionals enableLibogg [
-      libogg
-      libvorbis
-    ]
-    ++ lib.optional enableOpusfile opusfile
-    ++ lib.optional enableFLAC flac
-    ++ lib.optional enablePNG libpng
-    ++ lib.optional enableLibsndfile libsndfile
-    ++ lib.optional enableWavpack wavpack
-    ++ lib.optionals enableAMR [
-      amrnb
-      amrwb
-    ]
-    ++ lib.optional enableLibpulseaudio libpulseaudio;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Sample Rate Converter for audio";
-    homepage = "https://sox.sourceforge.net/";
-    maintainers = [ ];
-    license = if enableAMR then lib.licenses.unfree else lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
index 54bf736a73c0..01b3a3d64e35 100644
--- a/pkgs/by-name/tr/trunk-recorder/package.nix
+++ b/pkgs/by-name/tr/trunk-recorder/package.nix
@@ -19,7 +19,7 @@
   uhd,
   volk,
   fdk-aac-encoder,
-  sox,
+  sox_ng,
   hackrfSupport ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/trunk-recorder --prefix PATH : ${
       lib.makeBinPath [
-        sox
+        sox_ng
         fdk-aac-encoder
       ]
     }
diff --git a/pkgs/by-name/ua/uade/package.nix b/pkgs/by-name/ua/uade/package.nix
index 8b539d25056a..862dcdbfb393 100644
--- a/pkgs/by-name/ua/uade/package.nix
+++ b/pkgs/by-name/ua/uade/package.nix
@@ -11,7 +11,7 @@
   makeWrapper,
   python3,
   pkg-config,
-  sox,
+  sox_ng,
   vorbis-tools,
   which,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     lame
     libao
     libzakalwe
-    sox
+    sox_ng
     vorbis-tools
   ];
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           flac
           lame
-          sox
+          sox_ng
           vorbis-tools
         ]
       }
diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index c5b8cbcb9774..e85f10c72b05 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -7,7 +7,7 @@
   # buildInputs
   libogg,
   opusfile,
-  sox,
+  sox_ng,
 
   # nativeBuildInputs
   makeWrapper,
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     libogg
     opusfile
-    sox
+    sox_ng
   ];
 
   nativeBuildInputs = [
@@ -69,7 +69,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     wrapProgram "$out"/bin/vors-client \
-        --prefix PATH : ${lib.makeBinPath [ sox ]}
+        --prefix PATH : ${lib.makeBinPath [ sox_ng ]}
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/wh/whipper/package.nix b/pkgs/by-name/wh/whipper/package.nix
index 3be265b22e1e..4805c797175c 100644
--- a/pkgs/by-name/wh/whipper/package.nix
+++ b/pkgs/by-name/wh/whipper/package.nix
@@ -11,7 +11,7 @@
   libsndfile,
   glib,
   flac,
-  sox,
+  sox_ng,
   util-linux,
   testers,
   whipper,
@@ -22,7 +22,7 @@ let
     libcdio-paranoia
     cdrdao
     flac
-    sox
+    sox_ng
     util-linux
   ];
 in
diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
index d25877263252..34300f8d90ee 100644
--- a/pkgs/by-name/zr/zrythm/package.nix
+++ b/pkgs/by-name/zr/zrythm/package.nix
@@ -49,7 +49,7 @@
   sassc,
   serd,
   sord,
-  sox,
+  sox_ng,
   soxr,
   sratom,
   texi2html,
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     rtaudio_6
     rtmidi
     rubberband
-    sox
+    sox_ng
     soxr
     vamp-plugin-sdk
     xdg-utils
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0ac94ab08cc0..04fcd82b8501 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -648649,7 +648649,7 @@ self: {
       license = lib.licenses.bsd3;
       maintainers = [ lib.maintainers.thielema ];
     }
-  ) { inherit (pkgs) sox; };
+  ) { sox = pkgs.sox_ng; };
 
   soyuz = callPackage (
     {
diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 8ceab5257191..ebe403b7bbe0 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -13,7 +13,7 @@
   libtool,
   libxml2,
   netpbm,
-  sox,
+  sox_ng,
   util-linux,
   which,
 }:
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     libtiff
     netpbm
-    sox
+    sox_ng
   ];
 
   checkInputs = [
diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
index f3691ed00b81..8e404276f987 100644
--- a/pkgs/development/python-modules/scapy/default.nix
+++ b/pkgs/development/python-modules/scapy/default.nix
@@ -10,7 +10,7 @@
   ipython,
   cryptography,
   withVoipSupport ? true,
-  sox,
+  sox_ng,
   matplotlib,
   pyx,
   withManufDb ? false,
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     substituteInPlace scapy/data.py --replace "/opt/wireshark" "${wireshark}"
   '';
 
-  buildInputs = lib.optional withVoipSupport sox;
+  buildInputs = lib.optional withVoipSupport sox_ng;
 
   optional-dependencies = {
     all = [
diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
index af057e2313a4..2fce65af49f9 100644
--- a/pkgs/development/python-modules/torchaudio/bin.nix
+++ b/pkgs/development/python-modules/torchaudio/bin.nix
@@ -9,7 +9,7 @@
   # buildInputs
   cudaPackages,
   ffmpeg_6,
-  sox,
+  sox_ng,
 
   # nativeBuildInputs
   addDriverRunpath,
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     # We need to patch lib/torio/_torio_ffmpeg6
     ffmpeg_6.dev
-    sox
+    sox_ng
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
     with cudaPackages;
diff --git a/pkgs/kde/gear/k3b/default.nix b/pkgs/kde/gear/k3b/default.nix
index aa6b9f043b52..3e0bdaf4647b 100644
--- a/pkgs/kde/gear/k3b/default.nix
+++ b/pkgs/kde/gear/k3b/default.nix
@@ -18,7 +18,7 @@
   libburn,
   libdvdcss,
   normalize,
-  sox,
+  sox_ng,
   vcdimager,
 }:
 mkKdeDerivation {
@@ -52,7 +52,7 @@ mkKdeDerivation {
         dvdplusrwtools
         libburn
         normalize
-        sox
+        sox_ng
         vcdimager
         flac
       ]
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91a556381151..c36c04768dca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2579,6 +2579,7 @@ mapAliases {
   sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHighlight = warnAlias "'sourceHighlight' has been renamed to/replaced by 'source-highlight'" source-highlight; # Added 2026-10-14
   sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
+  sox = sox_ng; # Added 2026-11-17
   SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
   space-station-14-launcher = warnAlias "'space-station-14-launcher' has been renamed to 'ss14-launcher'" ss14-launcher; # Added 2026-10-21
