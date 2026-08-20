From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piper-tts: 1.4.2 -> 1.7.0
Date: Thu, 20 Aug 2026 01:27:43 +0000
Message-ID: <554556.patch.2b402b65d295@nixpkgs.nixlore.dev>
In-Reply-To: <554556@nixpkgs.nixlore.dev>
References: <554556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554556/commits/2b402b65d295acdcd37a5c3483ebd38e6a761e62
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OHF-Voice/piper1-gpl/compare/v1.4.2...v1.7.0

Changelog: https://github.com/OHF-Voice/piper1-gpl/releases/tag/v1.5.0
Changelog: https://github.com/OHF-Voice/piper1-gpl/releases/tag/v1.6.0
Changelog: https://github.com/OHF-Voice/piper1-gpl/releases/tag/v1.6.1
Changelog: https://github.com/OHF-Voice/piper1-gpl/releases/tag/v1.7.0
---
 .../pi/piper-tts/cmake-system-libs.patch      |  2 +-
 pkgs/by-name/pi/piper-tts/package.nix         | 24 ++++++++++++++++---
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
index f891b36ce183..1ac95e44342d 100644
--- a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
+++ b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
@@ -28,7 +28,7 @@ index 04dd613..7374d25 100644
 -
 -ExternalProject_Add(espeak_ng_external
 -    GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
--    GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6  # 2025-Mar-22
+-    GIT_TAG 724808c  # 2026-Apr-06
 -    PREFIX ${ESPEAKNG_BUILD_DIR}
 -    CMAKE_ARGS
 -        -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index ce1ab826fc62..fd3f5c27d9fd 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  # https://github.com/OHF-Voice/piper1-gpl/blob/v1.3.0/CMakeLists.txt#L33-L40
+  # https://github.com/OHF-Voice/piper1-gpl/blob/v1.7.0/CMakeLists.txt#L33-L40
   espeak-ng' = espeak-ng.override {
     asyncSupport = false;
     klattSupport = false;
@@ -29,14 +29,14 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "piper-tts";
-  version = "1.4.2";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "piper1-gpl";
     tag = "v${version}";
-    hash = "sha256-FHO+1d1iJimc6KweY/O6lEvWqGCyUwnDrslEfkxYR7A=";
+    hash = "sha256-oQhDFhB2GXlAdxW1K7BM7RJkzihAwyoB6QbOpaMUVHM=";
   };
 
   patches = [
@@ -92,6 +92,7 @@ python3Packages.buildPythonApplication rec {
         jsonargparse
         librosa
         lightning
+        onnx
         pysilero-vad
         tensorboard
         tensorboardx
@@ -104,6 +105,15 @@ python3Packages.buildPythonApplication rec {
     alignment = with python3Packages; [
       onnx
     ];
+    zh = with python3Packages; [
+      # g2pw # not packaged
+      transformers
+      sentence-stream
+      unicode-rbnf
+    ];
+    ja = [
+      # pyopenjtalk-plus # not packaged
+    ];
   };
 
   postInstall = ''
@@ -115,6 +125,14 @@ python3Packages.buildPythonApplication rec {
     cp -Rv src/piper/train/vits $train/
   '';
 
+  pythonImportsCheck = [
+    "piper"
+    "piper.tashkeel"
+    "piper.hebrew"
+    "piper.train"
+    "piper.train.vits"
+  ];
+
   meta = {
     changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${version}";
     description = "Fast, local neural text to speech system";
