From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaporizer2: init at 3.5.0-unstable-2024-09-14
Date: Sun, 14 Sep 2025 17:04:25 +0000
Message-ID: <442953.patch.2d31447b2525@nixpkgs.nixlore.dev>
In-Reply-To: <442953@nixpkgs.nixlore.dev>
References: <442953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442953/commits/2d31447b252570f13ef7453f7d34882f46ab3538
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vaporizer2/package.nix | 77 ++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/va/vaporizer2/package.nix

diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
new file mode 100644
index 000000000000..3a8fae479d62
--- /dev/null
+++ b/pkgs/by-name/va/vaporizer2/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  juce,
+  pkg-config,
+  alsa-lib,
+  fftwFloat,
+  fontconfig,
+  freetype,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXinerama,
+  libXrandr,
+  libjack2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vaporizer2";
+  version = "3.5.0-unstable-2024-09-14";
+
+  src = fetchFromGitHub {
+    owner = "VASTDynamics";
+    repo = "Vaporizer2";
+    rev = "1c56c4be304255f1c397dad725ea784f15a55ef5";
+    hash = "sha256-/J0HqiXc84JEIsEyb1MlzAqpmJZEe8jP07fEcJSEZz8=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    juce
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fftwFloat
+    fontconfig
+    freetype
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXinerama
+    libXrandr
+    libjack2
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "USE_SYSTEM_JUCE" "ON")
+  ];
+
+  # LTO needs special setup on Linux
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
+  '';
+
+  meta = {
+    description = "Wavetable synthesizer";
+    longDescription = ''
+      Hybrid wavetable additive / subtractive VST / AU / AAX synthesizer / sampler workstation plugin
+    '';
+    homepage = "https://www.vast-dynamics.com/?q=Vaporizer2";
+    downloadPage = "https://github.com/VASTDynamics/Vaporizer2";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eljamm ];
+    mainProgram = "VASTvaporizer2";
+    platforms = lib.platforms.linux;
+  };
+})
