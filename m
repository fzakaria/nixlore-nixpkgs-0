From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: init at 14.7.1.2
Date: Sun, 01 Mar 2026 03:28:34 +0000
Message-ID: <495412.patch.e66612cdd818@nixpkgs.nixlore.dev>
In-Reply-To: <495412@nixpkgs.nixlore.dev>
References: <495412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495412/commits/e66612cdd818305274b063bcea67a8ad5730b3f0
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 pkgs/by-name/so/sox_ng/package.nix | 114 +++++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/so/sox_ng/package.nix

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
new file mode 100644
index 000000000000..a94ec98e06c9
--- /dev/null
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -0,0 +1,114 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  autoreconfHook,
+  autoconf-archive,
+  pkg-config,
+  enableReplace ? true,
+  enableAMR ? true,
+  opencore-amr,
+  enableAlsa ? true,
+  alsa-lib,
+  enableFLAC ? true,
+  flac,
+  enableFFTW ? true,
+  fftw,
+  enableLadspa ? true,
+  ladspa-sdk,
+  enableLame ? config.sox.enableLame or false,
+  lame,
+  enableLibao ? true,
+  libao,
+  enableLibid3tag ? true,
+  libid3tag,
+  enableLibmad ? true,
+  libmad,
+  enableLibogg ? true,
+  libogg,
+  libvorbis,
+  enableLibpulseaudio ?
+    stdenv.hostPlatform.isLinux && lib.meta.availableOn stdenv.hostPlatform libpulseaudio,
+  libpulseaudio,
+  enableLibsndfile ? true,
+  libsndfile,
+  enableOpusfile ? true,
+  opusfile,
+  enablePNG ? true,
+  libpng,
+  enableSpeex ? true,
+  speex,
+  speexdsp,
+  enableTwolame ? config.sox.enableTwolame or false,
+  twolame,
+  enableWavpack ? true,
+  wavpack,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sox";
+  version = "14.7.1.2";
+
+  src = fetchFromCodeberg {
+    owner = "sox_ng";
+    repo = "sox_ng";
+    tag = "sox_ng-${finalAttrs.version}";
+    hash = "sha256-yIebX0a/fbpr/NMgiK+gjDPNValf3gITpxDSJAc6eAw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    pkg-config
+  ];
+
+  buildInputs =
+    lib.optional (enableAlsa && stdenv.hostPlatform.isLinux) alsa-lib
+    ++ lib.optional enableAMR opencore-amr
+    ++ lib.optional enableFLAC flac
+    ++ lib.optional enableFFTW fftw
+    ++ lib.optional enableLadspa ladspa-sdk
+    ++ lib.optional enableLame lame
+    ++ lib.optional enableLibao libao
+    ++ lib.optional enableLibid3tag libid3tag
+    ++ lib.optional enableLibmad libmad
+    ++ lib.optional enableLibpulseaudio libpulseaudio
+    ++ lib.optional enableLibsndfile libsndfile
+    ++ lib.optional enableOpusfile opusfile
+    ++ lib.optional enablePNG libpng
+    ++ lib.optional enableTwolame twolame
+    ++ lib.optional enableWavpack wavpack
+    ++ lib.optionals enableLibogg [
+      libogg
+      libvorbis
+    ]
+    ++ lib.optionals enableSpeex [
+      speex
+      speexdsp
+    ];
+
+  configureFlags = [
+    (lib.enableFeature enableReplace "replace")
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Another Swiss Army Knife of sound processing utilities";
+    homepage = "https://codeberg.org/sox_ng/sox_ng";
+    maintainers = with lib.maintainers; [ fpletz ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
