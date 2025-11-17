From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: migrate to pkgs/by-name, update dependencies
Date: Mon, 17 Nov 2025 01:26:59 +0000
Message-ID: <462434.patch.56632c0ad73c@nixpkgs.nixlore.dev>
In-Reply-To: <462434@nixpkgs.nixlore.dev>
References: <462434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462434/commits/56632c0ad73c4affd98e7f5b2498631026506aa3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Moved package from pkgs/applications/audio/cmus/default.nix
  to pkgs/by-name/cm/cmus/package.nix
- Switched to `libjack2` instead of `libjack`
- Updated ffmpeg input to `ffmpeg_7`
- Adopted `finalAttrs` style in stdenv.mkDerivation
- Adjusted `src` to use `tag` instead of `rev`
- Updated meta to reference `lib.licenses`, `lib.maintainers`, and `lib.platforms`
- Removed old cmus entry from all-packages.nix
---
 pkgs/applications/audio/cmus/default.nix | 173 -----------------------
 pkgs/by-name/cm/cmus/package.nix         | 173 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   5 -
 3 files changed, 173 insertions(+), 178 deletions(-)
 delete mode 100644 pkgs/applications/audio/cmus/default.nix
 create mode 100644 pkgs/by-name/cm/cmus/package.nix

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
deleted file mode 100644
index 2e6c5e0d92e0..000000000000
--- a/pkgs/applications/audio/cmus/default.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ncurses,
-  pkg-config,
-  libiconv,
-
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib ? null,
-  # simple fallback for everyone else
-  aoSupport ? !stdenv.hostPlatform.isLinux,
-  libao ? null,
-  jackSupport ? false,
-  libjack ? null,
-  samplerateSupport ? jackSupport,
-  libsamplerate ? null,
-  ossSupport ? false,
-  alsa-oss ? null,
-  pulseaudioSupport ? config.pulseaudio or false,
-  libpulseaudio ? null,
-  sndioSupport ? false,
-  sndio ? null,
-  mprisSupport ? stdenv.hostPlatform.isLinux,
-  systemd ? null,
-
-  # TODO: add these
-  #, artsSupport
-  #, roarSupport
-  #, sunSupport
-  #, waveoutSupport
-
-  cddbSupport ? true,
-  libcddb ? null,
-  cdioSupport ? true,
-  libcdio ? null,
-  libcdio-paranoia ? null,
-  cueSupport ? true,
-  libcue ? null,
-  discidSupport ? false,
-  libdiscid ? null,
-  ffmpegSupport ? true,
-  ffmpeg ? null,
-  flacSupport ? true,
-  flac ? null,
-  madSupport ? true,
-  libmad ? null,
-  mikmodSupport ? true,
-  libmikmod ? null,
-  modplugSupport ? true,
-  libmodplug ? null,
-  mpcSupport ? true,
-  libmpcdec ? null,
-  tremorSupport ? false,
-  tremor ? null,
-  vorbisSupport ? true,
-  libvorbis ? null,
-  wavpackSupport ? true,
-  wavpack ? null,
-  opusSupport ? true,
-  opusfile ? null,
-
-  aacSupport ? false,
-  faad2 ? null, # already handled by ffmpeg
-  mp4Support ? false,
-  mp4v2 ? null, # ffmpeg does support mp4 better
-
-# not in nixpkgs
-#, vtxSupport ? true, libayemu ? null
-}:
-
-assert samplerateSupport -> jackSupport;
-
-# vorbis and tremor are mutually exclusive
-assert vorbisSupport -> !tremorSupport;
-assert tremorSupport -> !vorbisSupport;
-
-let
-
-  mkFlag =
-    b: f: dep:
-    if b then
-      {
-        flags = [ f ];
-        deps = [ dep ];
-      }
-    else
-      {
-        flags = [ ];
-        deps = [ ];
-      };
-
-  opts = [
-    # Audio output
-    (mkFlag alsaSupport "CONFIG_ALSA=y" alsa-lib)
-    (mkFlag aoSupport "CONFIG_AO=y" libao)
-    (mkFlag jackSupport "CONFIG_JACK=y" libjack)
-    (mkFlag samplerateSupport "CONFIG_SAMPLERATE=y" libsamplerate)
-    (mkFlag ossSupport "CONFIG_OSS=y" alsa-oss)
-    (mkFlag pulseaudioSupport "CONFIG_PULSE=y" libpulseaudio)
-    (mkFlag sndioSupport "CONFIG_SNDIO=y" sndio)
-    (mkFlag mprisSupport "CONFIG_MPRIS=y" systemd)
-
-    #(mkFlag artsSupport      "CONFIG_ARTS=y")
-    #(mkFlag roarSupport      "CONFIG_ROAR=y")
-    #(mkFlag sunSupport       "CONFIG_SUN=y")
-    #(mkFlag waveoutSupport   "CONFIG_WAVEOUT=y")
-
-    # Input file formats
-    (mkFlag cddbSupport "CONFIG_CDDB=y" libcddb)
-    (mkFlag cdioSupport "CONFIG_CDIO=y" [
-      libcdio
-      libcdio-paranoia
-    ])
-    (mkFlag cueSupport "CONFIG_CUE=y" libcue)
-    (mkFlag discidSupport "CONFIG_DISCID=y" libdiscid)
-    (mkFlag ffmpegSupport "CONFIG_FFMPEG=y" ffmpeg)
-    (mkFlag flacSupport "CONFIG_FLAC=y" flac)
-    (mkFlag madSupport "CONFIG_MAD=y" libmad)
-    (mkFlag mikmodSupport "CONFIG_MIKMOD=y" libmikmod)
-    (mkFlag modplugSupport "CONFIG_MODPLUG=y" libmodplug)
-    (mkFlag mpcSupport "CONFIG_MPC=y" libmpcdec)
-    (mkFlag tremorSupport "CONFIG_TREMOR=y" tremor)
-    (mkFlag vorbisSupport "CONFIG_VORBIS=y" libvorbis)
-    (mkFlag wavpackSupport "CONFIG_WAVPACK=y" wavpack)
-    (mkFlag opusSupport "CONFIG_OPUS=y" opusfile)
-
-    (mkFlag mp4Support "CONFIG_MP4=y" mp4v2)
-    (mkFlag aacSupport "CONFIG_AAC=y" faad2)
-
-    #(mkFlag vtxSupport    "CONFIG_VTX=y"     libayemu)
-  ];
-in
-
-stdenv.mkDerivation rec {
-  pname = "cmus";
-  version = "2.12.0";
-
-  src = fetchFromGitHub {
-    owner = "cmus";
-    repo = "cmus";
-    rev = "v${version}";
-    hash = "sha256-8hgibGtkiwzenMI9YImIApRmw2EzTwE6RhglALpUkp4=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    ncurses
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ]
-  ++ lib.flatten (lib.concatMap (a: a.deps) opts);
-
-  prefixKey = "prefix=";
-
-  configureFlags = [
-    "CONFIG_WAV=y"
-    "HOSTCC=${stdenv.cc.targetPrefix}cc"
-  ]
-  ++ lib.concatMap (a: a.flags) opts;
-
-  makeFlags = [ "LD=$(CC)" ];
-
-  meta = with lib; {
-    description = "Small, fast and powerful console music player for Linux and *BSD";
-    homepage = "https://cmus.github.io/";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.oxij ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
new file mode 100644
index 000000000000..72e522e2bd7c
--- /dev/null
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -0,0 +1,173 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  pkg-config,
+  libiconv,
+
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib ? null,
+  # simple fallback for everyone else
+  aoSupport ? !stdenv.hostPlatform.isLinux,
+  libao ? null,
+  jackSupport ? false,
+  libjack2 ? null,
+  samplerateSupport ? jackSupport,
+  libsamplerate ? null,
+  ossSupport ? false,
+  alsa-oss ? null,
+  pulseaudioSupport ? config.pulseaudio or false,
+  libpulseaudio ? null,
+  sndioSupport ? false,
+  sndio ? null,
+  mprisSupport ? stdenv.hostPlatform.isLinux,
+  systemd ? null,
+
+  # TODO: add these
+  #, artsSupport
+  #, roarSupport
+  #, sunSupport
+  #, waveoutSupport
+
+  cddbSupport ? true,
+  libcddb ? null,
+  cdioSupport ? true,
+  libcdio ? null,
+  libcdio-paranoia ? null,
+  cueSupport ? true,
+  libcue ? null,
+  discidSupport ? false,
+  libdiscid ? null,
+  ffmpegSupport ? true,
+  ffmpeg_7 ? null,
+  flacSupport ? true,
+  flac ? null,
+  madSupport ? true,
+  libmad ? null,
+  mikmodSupport ? true,
+  libmikmod ? null,
+  modplugSupport ? true,
+  libmodplug ? null,
+  mpcSupport ? true,
+  libmpcdec ? null,
+  tremorSupport ? false,
+  tremor ? null,
+  vorbisSupport ? true,
+  libvorbis ? null,
+  wavpackSupport ? true,
+  wavpack ? null,
+  opusSupport ? true,
+  opusfile ? null,
+
+  aacSupport ? false,
+  faad2 ? null, # already handled by ffmpeg
+  mp4Support ? false,
+  mp4v2 ? null, # ffmpeg does support mp4 better
+
+# not in nixpkgs
+#, vtxSupport ? true, libayemu ? null
+}:
+
+assert samplerateSupport -> jackSupport;
+
+# vorbis and tremor are mutually exclusive
+assert vorbisSupport -> !tremorSupport;
+assert tremorSupport -> !vorbisSupport;
+
+let
+
+  mkFlag =
+    b: f: dep:
+    if b then
+      {
+        flags = [ f ];
+        deps = [ dep ];
+      }
+    else
+      {
+        flags = [ ];
+        deps = [ ];
+      };
+
+  opts = [
+    # Audio output
+    (mkFlag alsaSupport "CONFIG_ALSA=y" alsa-lib)
+    (mkFlag aoSupport "CONFIG_AO=y" libao)
+    (mkFlag jackSupport "CONFIG_JACK=y" libjack2)
+    (mkFlag samplerateSupport "CONFIG_SAMPLERATE=y" libsamplerate)
+    (mkFlag ossSupport "CONFIG_OSS=y" alsa-oss)
+    (mkFlag pulseaudioSupport "CONFIG_PULSE=y" libpulseaudio)
+    (mkFlag sndioSupport "CONFIG_SNDIO=y" sndio)
+    (mkFlag mprisSupport "CONFIG_MPRIS=y" systemd)
+
+    #(mkFlag artsSupport      "CONFIG_ARTS=y")
+    #(mkFlag roarSupport      "CONFIG_ROAR=y")
+    #(mkFlag sunSupport       "CONFIG_SUN=y")
+    #(mkFlag waveoutSupport   "CONFIG_WAVEOUT=y")
+
+    # Input file formats
+    (mkFlag cddbSupport "CONFIG_CDDB=y" libcddb)
+    (mkFlag cdioSupport "CONFIG_CDIO=y" [
+      libcdio
+      libcdio-paranoia
+    ])
+    (mkFlag cueSupport "CONFIG_CUE=y" libcue)
+    (mkFlag discidSupport "CONFIG_DISCID=y" libdiscid)
+    (mkFlag ffmpegSupport "CONFIG_FFMPEG=y" ffmpeg_7)
+    (mkFlag flacSupport "CONFIG_FLAC=y" flac)
+    (mkFlag madSupport "CONFIG_MAD=y" libmad)
+    (mkFlag mikmodSupport "CONFIG_MIKMOD=y" libmikmod)
+    (mkFlag modplugSupport "CONFIG_MODPLUG=y" libmodplug)
+    (mkFlag mpcSupport "CONFIG_MPC=y" libmpcdec)
+    (mkFlag tremorSupport "CONFIG_TREMOR=y" tremor)
+    (mkFlag vorbisSupport "CONFIG_VORBIS=y" libvorbis)
+    (mkFlag wavpackSupport "CONFIG_WAVPACK=y" wavpack)
+    (mkFlag opusSupport "CONFIG_OPUS=y" opusfile)
+
+    (mkFlag mp4Support "CONFIG_MP4=y" mp4v2)
+    (mkFlag aacSupport "CONFIG_AAC=y" faad2)
+
+    #(mkFlag vtxSupport    "CONFIG_VTX=y"     libayemu)
+  ];
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cmus";
+  version = "2.12.0";
+
+  src = fetchFromGitHub {
+    owner = "cmus";
+    repo = "cmus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8hgibGtkiwzenMI9YImIApRmw2EzTwE6RhglALpUkp4=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    ncurses
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ]
+  ++ lib.flatten (lib.concatMap (a: a.deps) opts);
+
+  prefixKey = "prefix=";
+
+  configureFlags = [
+    "CONFIG_WAV=y"
+    "HOSTCC=${stdenv.cc.targetPrefix}cc"
+  ]
+  ++ lib.concatMap (a: a.flags) opts;
+
+  makeFlags = [ "LD=$(CC)" ];
+
+  meta = {
+    description = "Small, fast and powerful console music player for Linux and *BSD";
+    homepage = "https://cmus.github.io/";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.oxij ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37e59ba044a5..fd12b6dc07f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10727,11 +10727,6 @@ with pkgs;
 
   clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
 
-  cmus = callPackage ../applications/audio/cmus {
-    libjack = libjack2;
-    ffmpeg = ffmpeg_7;
-  };
-
   cni = callPackage ../applications/networking/cluster/cni { };
   cni-plugins = callPackage ../applications/networking/cluster/cni/plugins.nix { };
 
