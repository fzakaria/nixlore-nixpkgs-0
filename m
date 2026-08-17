From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsksfzplayer: init at 1.0.28
Date: Mon, 17 Aug 2026 12:32:58 +0000
Message-ID: <553642.patch.37de2094870b@nixpkgs.nixlore.dev>
In-Reply-To: <553642@nixpkgs.nixlore.dev>
References: <553642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553642/commits/37de2094870bdc51584163406dd048bc745b124a
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: gemini-cli
---
 pkgs/by-name/ds/dsksfzplayer/package.nix | 104 +++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/ds/dsksfzplayer/package.nix

diff --git a/pkgs/by-name/ds/dsksfzplayer/package.nix b/pkgs/by-name/ds/dsksfzplayer/package.nix
new file mode 100644
index 000000000000..4f9dc2a610a1
--- /dev/null
+++ b/pkgs/by-name/ds/dsksfzplayer/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  freetype,
+  libGL,
+  libjack2,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
+  libxkbcommon,
+  libepoxy,
+}:
+
+let
+  juce-src = fetchFromGitHub {
+    owner = "juce-framework";
+    repo = "JUCE";
+    tag = "7.0.12";
+    hash = "sha256-/awe6D824ZjF17xjkt0wY7dcDuS/s8KKAv1UKHxF0FM=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dsksfzplayer";
+  version = "1.0.28";
+
+  src = fetchFromGitHub {
+    owner = "dskmusic";
+    repo = "DSKSFzPlayer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/QaH2jiE0Hzow/T0x0pmEseJt4R71SiGN9cNPe/vvGM=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    freetype
+    libGL
+    libjack2
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+    libxkbcommon
+    libepoxy
+  ];
+
+  cmakeFlags = [
+    "-DFETCHCONTENT_SOURCE_DIR_JUCE=${juce-src}"
+    "-DJUCE_COPY_PLUGIN_AFTER_BUILD=OFF"
+  ];
+
+  env = {
+    # JUCE dlopen's these at runtime, crashes without them
+    NIX_LDFLAGS = toString [
+      "-lX11"
+      "-lXext"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+    ];
+    NIX_CFLAGS_COMPILE = toString [
+      "-ffat-lto-objects"
+    ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3
+    mkdir -p $out/bin
+    mkdir -p $out/share/doc/dsksfzplayer
+
+    cp -r DSKSFzPlayer_artefacts/Release/VST3/DSK\ SFz\ player.vst3 $out/lib/vst3/
+    install -Dm755 "DSKSFzPlayer_artefacts/Release/Standalone/DSK SFz player" $out/bin/dsksfzplayer
+
+    # Copy documentation
+    cp DSKSFzPlayer_artefacts/Release/VST3/manual.md $out/share/doc/dsksfzplayer/
+    cp DSKSFzPlayer_artefacts/Release/VST3/install_notes.md $out/share/doc/dsksfzplayer/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "High-performance, 64-voice polyphonic SFZ/SF2/Decent Sampler sampler";
+    homepage = "https://github.com/dskmusic/DSKSFzPlayer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.linux;
+  };
+})
