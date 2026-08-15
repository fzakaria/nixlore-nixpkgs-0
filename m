From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noise-repellent: 0.2.0 -> 0.3.2
Date: Sat, 15 Aug 2026 22:32:11 +0000
Message-ID: <553138.patch.d1b134401de7@nixpkgs.nixlore.dev>
In-Reply-To: <553138@nixpkgs.nixlore.dev>
References: <553138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553138/commits/d1b134401de7a87281558e4d1bd7e9090184d7e3
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspecbleach/package.nix   | 27 ++++----
 pkgs/by-name/no/noise-repellent/package.nix | 71 +++++++++++++++------
 2 files changed, 68 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
index fbd1dbe04e4b..4497b84e823d 100644
--- a/pkgs/by-name/li/libspecbleach/package.nix
+++ b/pkgs/by-name/li/libspecbleach/package.nix
@@ -2,36 +2,41 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  meson,
-  ninja,
+  cmake,
   pkg-config,
   fftwFloat,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspecbleach";
-  version = "0.2.0";
+  version = "0.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lucianodato";
     repo = "libspecbleach";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-s8eHryJfLz63m08O7l3r2iXOAgFqiuVTEcD774C3iXE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l8qVSE8ZBb/IWDcN7wJALtOtjnXk6/FqjTi0xI6TlSk=";
   };
 
   nativeBuildInputs = [
-    meson
-    ninja
+    cmake
     pkg-config
   ];
-  buildInputs = [
-    fftwFloat
+
+  buildInputs = [ fftwFloat ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_FFTW" true)
+    (lib.cmakeBool "ENABLE_EXAMPLES" false)
   ];
 
   meta = {
     description = "C library for audio noise reduction";
     homepage = "https://github.com/lucianodato/libspecbleach";
-    license = lib.licenses.lgpl2;
+    changelog = "https://github.com/lucianodato/libspecbleach/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl2Plus;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
index 08753c0f3cca..16ed40932206 100644
--- a/pkgs/by-name/no/noise-repellent/package.nix
+++ b/pkgs/by-name/no/noise-repellent/package.nix
@@ -2,47 +2,80 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
   cmake,
+  pkg-config,
+  juce,
   libspecbleach,
-  lv2,
+  fftwFloat,
+  freetype,
+  alsa-lib,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "noise-repellent";
-  version = "0.2.5";
+  version = "0.3.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lucianodato";
     repo = "noise-repellent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GzOUcC161syjazazf+ywssWL0iH17eNhmhTBcjsuaQ0=";
+    hash = "sha256-DDURrWUcFaJxOEg8+51caYnYPXZZJhSqTJd9HGvzZ3g=";
   };
 
-  mesonFlags = [
-    "--prefix=${placeholder "out"}/lib/lv2"
-    "--buildtype=release"
-  ];
-
   nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
     cmake
+    pkg-config
+    juce # juceaide
   ];
+
   buildInputs = [
+    juce
     libspecbleach
-    lv2
+    fftwFloat
+    freetype
+    alsa-lib
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_JUCE" true)
+    (lib.cmakeBool "USE_SYSTEM_FFTW" true)
+    (lib.cmakeBool "USE_SYSTEM_FREETYPE" true)
+    (lib.cmakeBool "USE_SYSTEM_SPECBLEACH" true)
   ];
 
+  # Upstream's install() rules use generator expressions inside
+  # install(DIRECTORY ...), which CMake does not expand, so the install phase
+  # looks for a literal "$<GENEX_EVAL:...>" directory and fails.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/lv2 $out/lib/vst3
+    cp -r "NoiseRepellent_artefacts/Release/LV2/Noise Repellent.lv2" $out/lib/lv2/
+    cp -r "NoiseRepellent_artefacts/Release/VST3/Noise Repellent.vst3" $out/lib/vst3/
+
+    runHook postInstall
+  '';
+
   meta = {
-    description = "LV2 plugin for broadband noise reduction";
+    description = "Audio plugin for broadband noise reduction (LV2, VST3)";
     homepage = "https://github.com/lucianodato/noise-repellent";
     changelog = "https://github.com/lucianodato/noise-repellent/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 })
