From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiowaveform: 1.10.3 -> 1.11.1
Date: Fri, 13 Nov 2026 03:17:05 +0000
Message-ID: <587491.patch.070298e4c21f@nixpkgs.nixlore.dev>
In-Reply-To: <587491@nixpkgs.nixlore.dev>
References: <587491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587491/commits/070298e4c21f44d5ceb1b20e4da4e13b08f05ac5
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor to use `finalAttrs` pattern
Upstream src now uses `Codeberg` instead of `Github`
Added `__structuredAttrs`, `strictDeps`, `versionCheckHook`
Updated `cmakeFlags` to use c++17 as it is needed by `gtest`
`gtest` added directly to pkg source instead of `nativeBuildInputs` as
upstream builds gtest from source itself (upstream's flake.nix also does
this:
https://codeberg.org/chrisn/audiowaveform/commit/cf8688e62195a2a7157b49cc62f2a490e7c20095)
`doCheck` set to `true` and the previously failing test skipped via
`env.GTEST_FILTER`
---
 pkgs/by-name/au/audiowaveform/package.nix | 48 +++++++++++++----------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/au/audiowaveform/package.nix b/pkgs/by-name/au/audiowaveform/package.nix
index 6e9bbc5631c7..b2372a11d968 100644
--- a/pkgs/by-name/au/audiowaveform/package.nix
+++ b/pkgs/by-name/au/audiowaveform/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   cmake,
   gtest,
   boost,
@@ -9,28 +9,29 @@
   libsndfile,
   libmad,
   libid3tag,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "audiowaveform";
-  version = "1.10.3";
+  version = "1.11.1";
 
-  src = fetchFromGitHub {
-    owner = "bbc";
+  src = fetchFromCodeberg {
+    owner = "chrisn";
     repo = "audiowaveform";
-    tag = version;
-    sha256 = "sha256-7pcYxl6m7mkoXGawA3gr8NTfkJlkgl+DtK79CA8dRec=";
+    tag = finalAttrs.version;
+    hash = "sha256-n5J7TzA3uRXUzqYR2lGNzHkWeFH2SkghqWMBKWARHzo=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   cmakeFlags = [
-    # gtest no longer supports C++11.
-    "-DCMAKE_CXX_STANDARD=14"
+    # Upstream hardcodes -std=c++11; vendored gtest >= 1.17 requires C++17.
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
   ];
 
-  nativeBuildInputs = [
-    cmake
-    gtest
-  ];
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [
     boost
@@ -40,12 +41,19 @@ stdenv.mkDerivation rec {
     libid3tag
   ];
 
-  preConfigure = ''
-    ln -s ${gtest.src} googletest
+  # Upstream builds googletest from source via add_subdirectory(googletest).
+  postUnpack = ''
+    cp -r ${gtest.src} "$sourceRoot/googletest"
+    chmod -R u+w "$sourceRoot/googletest"
   '';
 
-  # One test is failing, see PR #101947
-  doCheck = false;
+  doCheck = true;
+
+  # One test is failing, see https://codeberg.org/chrisn/audiowaveform/issues/174
+  env.GTEST_FILTER = "-OptionHandlerTest.shouldConvertMp3ToWavAudio";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "C++ program to generate waveform data and render waveform images from audio files";
@@ -53,11 +61,11 @@ stdenv.mkDerivation rec {
       audiowaveform is a C++ command-line application that generates waveform data from either MP3, WAV, FLAC, or Ogg Vorbis format audio files.
       Waveform data can be used to produce a visual rendering of the audio, similar in appearance to audio editing applications.
     '';
-    homepage = "https://github.com/bbc/audiowaveform";
-    changelog = "https://github.com/bbc/audiowaveform/blob/${version}/CHANGELOG.md";
+    homepage = "https://codeberg.org/chrisn/audiowaveform";
+    changelog = "https://codeberg.org/chrisn/audiowaveform/src/tag/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ edbentley ];
     mainProgram = "audiowaveform";
   };
-}
+})
