From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] cudaPackages.tensorrt-samples: add 11.3.0
Date: Sun, 04 Oct 2026 14:24:45 +0000
Message-ID: <570160.patch.c696c7aae245@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/c696c7aae24522185ad36f6a7a14edac78b2c891
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- From 11.1, the samples fetch nlohmann_json with FetchContent.
- From 11.3, CMakeLists.txt no longer sets CMAKE_CXX_COMPILER.
- Releases 11.1 through 11.3 do not provide sample data, so use the 11.0 sample data.
- sampleCharRNN and sampleINT8API were removed in 11.0.
- From 11.0, sampleNamedDimensions no longer ships concat_layer.onnx, so generate it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../packages/tensorrt-samples/package.nix     | 73 ++++++++++++-------
 .../packages/tensorrt-samples/passthru.nix    |  4 +
 .../testers/sample_char_rnn.nix               |  5 +-
 .../testers/sample_int8_api.nix               | 36 +++++----
 .../testers/sample_named_dimensions.nix       | 34 ++++++++-
 5 files changed, 107 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
index 648f72490ea2..99cae6bd7036 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/package.nix
@@ -10,6 +10,8 @@
   fetchzip,
   flags,
   lib,
+  nlohmann_json,
+  python3,
   runCommand,
   stdenvNoCC,
   tensorrt,
@@ -125,6 +127,10 @@ backendStdenv.mkDerivation (finalAttrs: {
         tag = "v11.0";
         hash = "sha256-xbGMxCSDTixR0fOoOABWyEVE4S9x031L3i5KQwPu24Y=";
       };
+      "11.3.0" = {
+        tag = "v11.3";
+        hash = "sha256-U52/Pyd+94taV+yhfxseUdyY5lLwOcxBPIwDatjr6gs=";
+      };
     }
   );
 
@@ -133,31 +139,33 @@ backendStdenv.mkDerivation (finalAttrs: {
     cuda_nvcc
   ];
 
-  postPatch = ''
-    nixLog "patching $PWD/CMakeLists.txt to avoid manually setting CMAKE_CXX_COMPILER"
-    substituteInPlace "$PWD"/CMakeLists.txt \
-      --replace-fail \
-        'find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)' \
-        '# find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)'
-  ''
-  + optionalString (lib.versionOlder finalAttrs.version "11.0") ''
-    nixLog "patching $PWD/CMakeLists.txt to use find_package(CUDAToolkit) instead of find_package(CUDA)"
-    substituteInPlace "$PWD"/CMakeLists.txt \
-      --replace-fail \
-        'find_package(CUDA ''${CUDA_VERSION} REQUIRED)' \
-        'find_package(CUDAToolkit REQUIRED)'
-  ''
-  # CMakeLists.txt only started using CMAKE_CUDA_ARCHITECTURES in 10.9, and this bug was fixed by 10.12.
-  +
-    optionalString
-      (lib.versionAtLeast finalAttrs.version "10.9" && lib.versionOlder finalAttrs.version "10.12")
-      ''
-        nixLog "patching $PWD/CMakeLists.txt to fix CMake logic error"
-        substituteInPlace "$PWD"/CMakeLists.txt \
-          --replace-fail \
-            'list(APPEND CMAKE_CUDA_ARCHITECTURES SM)' \
-            'list(APPEND CMAKE_CUDA_ARCHITECTURES "''${SM}")'
-      '';
+  # CMakeLists.txt no longer sets CMAKE_CXX_COMPILER manually as of 11.3.
+  postPatch =
+    optionalString (lib.versionOlder finalAttrs.version "11.3") ''
+      nixLog "patching $PWD/CMakeLists.txt to avoid manually setting CMAKE_CXX_COMPILER"
+      substituteInPlace "$PWD"/CMakeLists.txt \
+        --replace-fail \
+          'find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)' \
+          '# find_program(CMAKE_CXX_COMPILER NAMES $ENV{CXX} g++)'
+    ''
+    + optionalString (lib.versionOlder finalAttrs.version "11.0") ''
+      nixLog "patching $PWD/CMakeLists.txt to use find_package(CUDAToolkit) instead of find_package(CUDA)"
+      substituteInPlace "$PWD"/CMakeLists.txt \
+        --replace-fail \
+          'find_package(CUDA ''${CUDA_VERSION} REQUIRED)' \
+          'find_package(CUDAToolkit REQUIRED)'
+    ''
+    # CMakeLists.txt only started using CMAKE_CUDA_ARCHITECTURES in 10.9, and this bug was fixed by 10.12.
+    +
+      optionalString
+        (lib.versionAtLeast finalAttrs.version "10.9" && lib.versionOlder finalAttrs.version "10.12")
+        ''
+          nixLog "patching $PWD/CMakeLists.txt to fix CMake logic error"
+          substituteInPlace "$PWD"/CMakeLists.txt \
+            --replace-fail \
+              'list(APPEND CMAKE_CUDA_ARCHITECTURES SM)' \
+              'list(APPEND CMAKE_CUDA_ARCHITECTURES "''${SM}")'
+        '';
 
   cmakeFlags = [
     # Use tensorrt for these components; we only really want the samples.
@@ -165,8 +173,18 @@ backendStdenv.mkDerivation (finalAttrs: {
     (cmakeBool "BUILD_PLUGINS" false)
     (cmakeBool "BUILD_SAMPLES" true)
 
-    # Build configuration
-    (cmakeFeature "GPU_ARCHS" (replaceStrings [ ";" ] [ " " ] flags.cmakeCudaArchitecturesString))
+  ]
+  # CMakeLists.txt reads CMAKE_CUDA_ARCHITECTURES instead of GPU_ARCHS as of 11.3, and otherwise defaults to a fixed
+  # list of architectures which may not be supported by the CUDA compiler.
+  ++ (
+    if lib.versionAtLeast finalAttrs.version "11.3" then
+      [ (cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString) ]
+    else
+      [ (cmakeFeature "GPU_ARCHS" (replaceStrings [ ";" ] [ " " ] flags.cmakeCudaArchitecturesString)) ]
+  )
+  # The samples fetch nlohmann_json with FetchContent as of 11.1.
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "11.1") [
+    (cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN_JSON" "${nlohmann_json.src}")
   ];
 
   buildInputs = [
@@ -182,6 +200,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       fetchzip
       finalAttrs
       lib
+      python3
       runCommand
       stdenvNoCC
       writeShellApplication
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
index f5cf85413ae4..3cde92f8b2a2 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/passthru.nix
@@ -3,6 +3,7 @@
   fetchzip,
   finalAttrs,
   lib,
+  python3,
   runCommand,
   stdenvNoCC,
   writeShellApplication,
@@ -35,6 +36,7 @@ in
           "10.14.1" = sample-data_10_14_1;
           "10.16.1" = sample-data_10_14_1; # Release 10.16 is missing sample data
           "11.0.0" = sample-data_11_0_0;
+          "11.3.0" = sample-data_11_0_0; # Releases 11.1 through 11.3 are missing sample data
         }
     );
 
@@ -61,6 +63,8 @@ in
           finalAttrs
           lib
           older
+          python3
+          runCommand
           ;
       };
     in
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_char_rnn.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_char_rnn.nix
index eec554ddd8de..810d2851dcff 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_char_rnn.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_char_rnn.nix
@@ -1,9 +1,12 @@
 {
+  lib,
   mkTester,
+  older,
   sample-data,
   ...
 }:
-{
+# sampleCharRNN was removed in 11.0.
+lib.optionalAttrs (older "11.0") {
   default = mkTester "sample_char_rnn" [
     "sample_char_rnn"
     "--datadir=${sample-data.outPath + "/char-rnn"}"
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_int8_api.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_int8_api.nix
index 3ca3a46bacc2..742e28be74cd 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_int8_api.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_int8_api.nix
@@ -2,22 +2,26 @@
   backendStdenv,
   lib,
   mkTester,
+  older,
   sample-data,
   ...
 }:
-{
-  default = mkTester "sample_int8_api" [
-    "sample_int8_api"
-    "--model=${sample-data.outPath + "/resnet50/ResNet50.onnx"}"
-    "--data=${sample-data.outPath + "/int8_api"}"
-  ];
-}
-# Only Xavier and Orin have a DLA
-// lib.optionalAttrs (lib.subtractLists [ "7.2" "8.7" ] backendStdenv.cudaCapabilities == [ ]) {
-  dla = mkTester "sample_int8_api-dla" [
-    "sample_int8_api"
-    "--model=${sample-data.outPath + "/resnet50/ResNet50.onnx"}"
-    "--data=${sample-data.outPath + "/int8_api"}"
-    "--useDLACore=0"
-  ];
-}
+# sampleINT8API was removed in 11.0, along with implicit quantization.
+lib.optionalAttrs (older "11.0") (
+  {
+    default = mkTester "sample_int8_api" [
+      "sample_int8_api"
+      "--model=${sample-data.outPath + "/resnet50/ResNet50.onnx"}"
+      "--data=${sample-data.outPath + "/int8_api"}"
+    ];
+  }
+  # Only Xavier and Orin have a DLA
+  // lib.optionalAttrs (lib.subtractLists [ "7.2" "8.7" ] backendStdenv.cudaCapabilities == [ ]) {
+    dla = mkTester "sample_int8_api-dla" [
+      "sample_int8_api"
+      "--model=${sample-data.outPath + "/resnet50/ResNet50.onnx"}"
+      "--data=${sample-data.outPath + "/int8_api"}"
+      "--useDLACore=0"
+    ];
+  }
+)
diff --git a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_named_dimensions.nix b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_named_dimensions.nix
index 6be6ac22ad6e..ce6849bf842d 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_named_dimensions.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt-samples/testers/sample_named_dimensions.nix
@@ -1,11 +1,43 @@
 {
   finalAttrs,
   mkTester,
+  older,
+  python3,
+  runCommand,
   ...
 }:
+let
+  # From 11.0, the sample no longer ships concat_layer.onnx; it provides create_model.py (which uses
+  # onnx-graphsurgeon) to generate it instead. We build the equivalent model with the ONNX helper API.
+  datadir =
+    if older "11.0" then
+      finalAttrs.src.outPath + "/samples/sampleNamedDimensions"
+    else
+      runCommand "${finalAttrs.name}-sample_named_dimensions-data"
+        {
+          __structuredAttrs = true;
+          strictDeps = true;
+          nativeBuildInputs = [ (python3.withPackages (ps: [ ps.onnx ])) ];
+        }
+        ''
+          mkdir -p "$out"
+          cd "$out"
+          python3 - <<'EOF'
+          import onnx
+          from onnx import TensorProto, helper
+
+          input0 = helper.make_tensor_value_info("input0", TensorProto.FLOAT, ["n_rows", 8])
+          input1 = helper.make_tensor_value_info("input1", TensorProto.FLOAT, ["n_rows", 8])
+          output = helper.make_tensor_value_info("output", TensorProto.FLOAT, None)
+          node = helper.make_node("Concat", ["input0", "input1"], ["output"], axis=0)
+          graph = helper.make_graph([node], "concat_layer", [input0, input1], [output])
+          onnx.save(helper.make_model(graph), "concat_layer.onnx")
+          EOF
+        '';
+in
 {
   default = mkTester "sample_named_dimensions" [
     "sample_named_dimensions"
-    "--datadir=${finalAttrs.src.outPath + "/samples/sampleNamedDimensions"}"
+    "--datadir=${datadir}"
   ];
 }
