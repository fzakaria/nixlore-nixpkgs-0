From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] liquidsoap: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:23 +0000
Message-ID: <483842.patch.dba8bc3acded@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/dba8bc3acdedb914ce7cf1893785e79b7954f398
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/liquidsoap/package.nix | 168 +++++++++++++++++++++++++
 pkgs/tools/audio/liquidsoap/full.nix   | 165 ------------------------
 pkgs/top-level/all-packages.nix        |   5 -
 3 files changed, 168 insertions(+), 170 deletions(-)
 create mode 100644 pkgs/by-name/li/liquidsoap/package.nix
 delete mode 100644 pkgs/tools/audio/liquidsoap/full.nix

diff --git a/pkgs/by-name/li/liquidsoap/package.nix b/pkgs/by-name/li/liquidsoap/package.nix
new file mode 100644
index 000000000000..5eec38b5de54
--- /dev/null
+++ b/pkgs/by-name/li/liquidsoap/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  fetchFromGitHub,
+  which,
+  pkg-config,
+  libjpeg,
+  ocaml-ng,
+  awscli2,
+  bubblewrap,
+  curl,
+  dune,
+  ffmpeg_6-full,
+  yt-dlp,
+  runtimePackages ? [
+    awscli2
+    bubblewrap
+    curl
+    ffmpeg_6-full
+    yt-dlp
+  ],
+}:
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liquidsoap";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "savonet";
+    repo = "liquidsoap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ViJlG+AUncL37mltlFFXVho98Up11qZI3wwSnrd9C8g=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/lang/base/dune \
+      --replace-warn "(run git rev-parse --short HEAD)" "(run echo -n nixpkgs)"
+    # Compatibility with camlimages 5.0.5
+    substituteInPlace src/core/optionals/camlimages/dune \
+      --replace-warn camlimages.all_formats camlimages.core
+  '';
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    dune build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    dune install --prefix "$out"
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+
+    wrapProgram $out/bin/liquidsoap \
+      --set LIQ_LADSPA_PATH /run/current-system/sw/lib/ladspa \
+      --prefix PATH : ${lib.makeBinPath runtimePackages}
+
+    runHook postFixup
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+    which
+    ocamlPackages.ocaml
+    dune
+    ocamlPackages.findlib
+    ocamlPackages.menhir
+  ];
+
+  buildInputs = [
+    libjpeg
+
+    # Mandatory dependencies
+    ocamlPackages.dtools
+    ocamlPackages.duppy
+    ocamlPackages.mm
+    ocamlPackages.ocurl
+    ocamlPackages.re
+    ocamlPackages.cry
+    ocamlPackages.camomile
+    ocamlPackages.uri
+    ocamlPackages.fileutils
+    ocamlPackages.magic-mime
+    ocamlPackages.menhir # liquidsoap-lang
+    ocamlPackages.menhirLib
+    ocamlPackages.mem_usage
+    ocamlPackages.metadata
+    ocamlPackages.dune-build-info
+    ocamlPackages.re
+    ocamlPackages.sedlex # liquidsoap-lang
+    ocamlPackages.ppx_hash # liquidsoap-lang
+    ocamlPackages.ppx_string
+    ocamlPackages.xml-light # liquidsoap-lang
+
+    # Recommended dependencies
+    ocamlPackages.ffmpeg
+
+    # Optional dependencies
+    ocamlPackages.alsa
+    ocamlPackages.ao
+    ocamlPackages.bjack
+    ocamlPackages.camlimages
+    ocamlPackages.dssi
+    ocamlPackages.faad
+    ocamlPackages.fdkaac
+    ocamlPackages.flac
+    ocamlPackages.frei0r
+    ocamlPackages.gd
+    ocamlPackages.graphics
+    ocamlPackages.imagelib
+    ocamlPackages.inotify
+    ocamlPackages.ladspa
+    ocamlPackages.lame
+    ocamlPackages.lastfm
+    ocamlPackages.lilv
+    ocamlPackages.lo
+    ocamlPackages.mad
+    ocamlPackages.ogg
+    ocamlPackages.opus
+    ocamlPackages.portaudio
+    ocamlPackages.posix-time2
+    ocamlPackages.pulseaudio
+    ocamlPackages.samplerate
+    ocamlPackages.shine
+    ocamlPackages.soundtouch
+    ocamlPackages.speex
+    ocamlPackages.ocaml_sqlite3
+    ocamlPackages.srt
+    ocamlPackages.ssl
+    ocamlPackages.taglib
+    ocamlPackages.theora
+    ocamlPackages.tsdl
+    ocamlPackages.tsdl-image
+    ocamlPackages.tsdl-ttf
+    ocamlPackages.vorbis
+    ocamlPackages.xmlplaylist
+    ocamlPackages.yaml
+  ];
+
+  meta = {
+    description = "Swiss-army knife for multimedia streaming";
+    mainProgram = "liquidsoap";
+    homepage = "https://www.liquidsoap.info/";
+    changelog = "https://raw.githubusercontent.com/savonet/liquidsoap/main/CHANGES.md";
+    maintainers = with lib.maintainers; [
+      dandellion
+      juaningan
+    ];
+    license = lib.licenses.gpl2Plus;
+    platforms = ocamlPackages.ocaml.meta.platforms or [ ];
+  };
+})
diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
deleted file mode 100644
index 52578b24191e..000000000000
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  fetchFromGitHub,
-  which,
-  pkg-config,
-  libjpeg,
-  ocamlPackages,
-  awscli2,
-  bubblewrap,
-  curl,
-  dune,
-  ffmpeg,
-  yt-dlp,
-  runtimePackages ? [
-    awscli2
-    bubblewrap
-    curl
-    ffmpeg
-    yt-dlp
-  ],
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "liquidsoap";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "savonet";
-    repo = "liquidsoap";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ViJlG+AUncL37mltlFFXVho98Up11qZI3wwSnrd9C8g=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/lang/base/dune \
-      --replace-warn "(run git rev-parse --short HEAD)" "(run echo -n nixpkgs)"
-    # Compatibility with camlimages 5.0.5
-    substituteInPlace src/core/optionals/camlimages/dune \
-      --replace-warn camlimages.all_formats camlimages.core
-  '';
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    dune build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    dune install --prefix "$out"
-
-    runHook postInstall
-  '';
-
-  fixupPhase = ''
-    runHook preFixup
-
-    wrapProgram $out/bin/liquidsoap \
-      --set LIQ_LADSPA_PATH /run/current-system/sw/lib/ladspa \
-      --prefix PATH : ${lib.makeBinPath runtimePackages}
-
-    runHook postFixup
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    which
-    ocamlPackages.ocaml
-    dune
-    ocamlPackages.findlib
-    ocamlPackages.menhir
-  ];
-
-  buildInputs = [
-    libjpeg
-
-    # Mandatory dependencies
-    ocamlPackages.dtools
-    ocamlPackages.duppy
-    ocamlPackages.mm
-    ocamlPackages.ocurl
-    ocamlPackages.re
-    ocamlPackages.cry
-    ocamlPackages.camomile
-    ocamlPackages.uri
-    ocamlPackages.fileutils
-    ocamlPackages.magic-mime
-    ocamlPackages.menhir # liquidsoap-lang
-    ocamlPackages.menhirLib
-    ocamlPackages.mem_usage
-    ocamlPackages.metadata
-    ocamlPackages.dune-build-info
-    ocamlPackages.re
-    ocamlPackages.sedlex # liquidsoap-lang
-    ocamlPackages.ppx_hash # liquidsoap-lang
-    ocamlPackages.ppx_string
-    ocamlPackages.xml-light # liquidsoap-lang
-
-    # Recommended dependencies
-    ocamlPackages.ffmpeg
-
-    # Optional dependencies
-    ocamlPackages.alsa
-    ocamlPackages.ao
-    ocamlPackages.bjack
-    ocamlPackages.camlimages
-    ocamlPackages.dssi
-    ocamlPackages.faad
-    ocamlPackages.fdkaac
-    ocamlPackages.flac
-    ocamlPackages.frei0r
-    ocamlPackages.gd
-    ocamlPackages.graphics
-    ocamlPackages.imagelib
-    ocamlPackages.inotify
-    ocamlPackages.ladspa
-    ocamlPackages.lame
-    ocamlPackages.lastfm
-    ocamlPackages.lilv
-    ocamlPackages.lo
-    ocamlPackages.mad
-    ocamlPackages.ogg
-    ocamlPackages.opus
-    ocamlPackages.portaudio
-    ocamlPackages.posix-time2
-    ocamlPackages.pulseaudio
-    ocamlPackages.samplerate
-    ocamlPackages.shine
-    ocamlPackages.soundtouch
-    ocamlPackages.speex
-    ocamlPackages.ocaml_sqlite3
-    ocamlPackages.srt
-    ocamlPackages.ssl
-    ocamlPackages.taglib
-    ocamlPackages.theora
-    ocamlPackages.tsdl
-    ocamlPackages.tsdl-image
-    ocamlPackages.tsdl-ttf
-    ocamlPackages.vorbis
-    ocamlPackages.xmlplaylist
-    ocamlPackages.yaml
-  ];
-
-  meta = {
-    description = "Swiss-army knife for multimedia streaming";
-    mainProgram = "liquidsoap";
-    homepage = "https://www.liquidsoap.info/";
-    changelog = "https://raw.githubusercontent.com/savonet/liquidsoap/main/CHANGES.md";
-    maintainers = with lib.maintainers; [
-      dandellion
-      juaningan
-    ];
-    license = lib.licenses.gpl2Plus;
-    platforms = ocamlPackages.ocaml.meta.platforms or [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f22f19b1feea..3787e8e17938 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2841,11 +2841,6 @@ with pkgs;
 
   limine-full = limine.override { enableAll = true; };
 
-  liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
-    ffmpeg = ffmpeg_6-full;
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   loganalyzer = libsForQt5.callPackage ../development/tools/loganalyzer { };
 
   logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
