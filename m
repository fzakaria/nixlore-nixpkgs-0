From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectralsuite: init at 2.2.0
Date: Fri, 21 Nov 2025 06:28:09 +0000
Message-ID: <463653.patch.a778ae832ea1@nixpkgs.nixlore.dev>
In-Reply-To: <463653@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653/commits/a778ae832ea16e095dfafc925f03394371c25331
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spectralsuite/package.nix | 87 +++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/sp/spectralsuite/package.nix

diff --git a/pkgs/by-name/sp/spectralsuite/package.nix b/pkgs/by-name/sp/spectralsuite/package.nix
new file mode 100644
index 000000000000..7c7edd2b4afb
--- /dev/null
+++ b/pkgs/by-name/sp/spectralsuite/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  ninja,
+  pkg-config,
+  libx11,
+  libxrandr,
+  libxinerama,
+  libxext,
+  libxcursor,
+  freetype,
+  fontconfig,
+  expat,
+  alsa-lib,
+  juce,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spectralsuite";
+  version = "2.2.0";
+
+  # don't forget to update plugin list in installPhase
+  src = fetchFromGitHub {
+    owner = "andrewreeman";
+    repo = "SpectralSuite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CqnmF+i7JoAaKQHVx9SwgA566TV0M5BdjibE8ik9AHk=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "juce::juce_recommended_lto_flags" "# no lto"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libx11
+    libxcursor
+    libxrandr
+    libxinerama
+    libxext
+    freetype
+    fontconfig
+    expat
+    alsa-lib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JUCE" "${juce.src}")
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=float-equal"
+    "-Wno-error=overloaded-virtual="
+    "-Wno-error=shadow"
+    "-Wno-error=catch-value="
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3
+    for plugin in BinScrambler FrequencyMagnet FrequencyShift Morph PhaseLock SinusoidalShapedFilter SpectralGate; do
+      cp -r $plugin/*_artefacts/Release/VST3/*.vst3 $out/lib/vst3
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Collection of audio plugins for spectral manipulation";
+    longDescription = "Collection of audio plugins that utilise the FFT algorithm to manipulate the spectral components of the input audio";
+    homepage = "https://github.com/andrewreeman/spectralsuite";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = [ lib.licenses.unlicense ];
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
