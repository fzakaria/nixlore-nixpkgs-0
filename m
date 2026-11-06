From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.torch: 2.14.1 -> 2.15.0
Date: Fri, 06 Nov 2026 23:52:20 +0000
Message-ID: <584207.patch.10379d5d66ff@nixpkgs.nixlore.dev>
In-Reply-To: <584207@nixpkgs.nixlore.dev>
References: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207/commits/10379d5d66ff2594d6d62328a219c5a7f0bd6375
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/pytorch/compare/v2.14.1...v2.15.0

Changelog: https://github.com/pytorch/pytorch/releases/tag/v2.15.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torch/source/default.nix   |  2 +-
 .../python-modules/torch/source/src.nix       | 58 ++++++-------------
 2 files changed, 18 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index dc8a05cdc596..9c37cf9e9273 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -299,7 +299,7 @@ in
 buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   pname = "torch";
   # Don't forget to update torch-bin to the same version.
-  version = "2.14.1";
+  version = "2.15.0";
   pyproject = true;
 
   outputs = [
diff --git a/pkgs/development/python-modules/torch/source/src.nix b/pkgs/development/python-modules/torch/source/src.nix
index 30ff2563abb4..120783a1459c 100644
--- a/pkgs/development/python-modules/torch/source/src.nix
+++ b/pkgs/development/python-modules/torch/source/src.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   runCommand,
 }:
-assert version == "2.14.1";
+assert version == "2.15.0";
 rec {
   src_aiter = fetchFromGitHub {
     owner = "ROCm";
@@ -87,14 +87,14 @@ rec {
   src_cudnn-frontend = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cudnn-frontend";
-    rev = "35fd7b0d0e1d4952b904c79341c5e84e3af0a328";
-    hash = "sha256-p2mJfcnnQzG7DZvo9NxpYQfI98IMSPF853P4AiwskNU=";
+    rev = "42286a6fb8792055f3db80403350e80114ea086c";
+    hash = "sha256-sKSeajPYgHw1shHX7H9Trh10Pnc1UcdqWro1j7jlXB4=";
   };
   src_cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
-    rev = "e05f953a5b3d38adc240df2ff928e0421c2abba3";
-    hash = "sha256-Eru8FdTUwuc4xXD9Pu8r0nRP9eK2MTIHHs9eNEiKQ0g=";
+    rev = "098de2a652cf8f00fd70b2df54051c7eccbb855a";
+    hash = "sha256-FiXSg6DMUAV9Gf5LOePKAwmGLVPxphq6MVwHZwwsKDM=";
   };
   src_cutlass_fbgemm_MSLK = fetchFromGitHub {
     owner = "jwfromm";
@@ -138,12 +138,6 @@ rec {
     rev = "c0330b746600bfd91dbacb88837da5a16f947ba5";
     hash = "sha256-JLaVWsY7APKCVMTErKrVQmAVrlkUZF6eAbrYh6ESgYM=";
   };
-  src_fmt_kineto = fetchFromGitHub {
-    owner = "fmtlib";
-    repo = "fmt";
-    rev = "40626af88bd7df9a5fb80be7b25ac85b122d6c21";
-    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
-  };
   src_FP16 = fetchFromGitHub {
     owner = "Maratyszcza";
     repo = "FP16";
@@ -195,8 +189,8 @@ rec {
   src_ideep = fetchFromGitHub {
     owner = "intel";
     repo = "ideep";
-    rev = "e087b6e4b32a7ba684db82231d1558123968ac1d";
-    hash = "sha256-AVSsugGYiQ4QOWMVaHj1hzlPTZmg65yrGMmrWytvUuM=";
+    rev = "3d5a3a466de3952f4aa56632c23660243da1802d";
+    hash = "sha256-rHdbn+DWItvOGUsilGo5ateJx9YfLQPzDPRFNfd8vc8=";
   };
   src_ittapi = fetchFromGitHub {
     owner = "intel";
@@ -210,17 +204,11 @@ rec {
     rev = "55f93686c01528224f448c19128836e7df245f72";
     hash = "sha256-cECvDOLxgX7Q9R3IE86Hj9JJUxraDQvhoyPDF03B2CY=";
   };
-  src_kineto = fetchFromGitHub {
-    owner = "pytorch";
-    repo = "kineto";
-    rev = "15f4784a3471d4db8b31720d528f2f57cd2b1f40";
-    hash = "sha256-N9iSLrz+u0trNEQYGuzKZVUK7YUHww7onS0hvw1nhYk=";
-  };
   src_kleidiai = fetchFromGitHub {
     owner = "ARM-software";
     repo = "kleidiai";
-    rev = "d7770c89632329a9914ef1a90289917597639cbe";
-    hash = "sha256-5/LkO8ihQCeA6nok68OrzurOcIgjFgXntO1C3By5HUw=";
+    rev = "f68e4feebff1599632cdd900d1acf3ba9808aece";
+    hash = "sha256-oaEfjuhyYHdnif9z7xAC5kfdJhs39ln19razLQvWKio=";
   };
   src_libnop = fetchFromGitHub {
     owner = "google";
@@ -237,14 +225,14 @@ rec {
   src_mimalloc = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
-    rev = "30ac9d56b8b9ea57ae84bc8ef17ef39000da08fe";
-    hash = "sha256-4YDw1YB17Psc6tRhNXV15DdPWjfBUX+D1Qc+6uAQQTg=";
+    rev = "2406cc5f3ab6d6e54fe560cdd66fa46eee775312";
+    hash = "sha256-8tNsamwZi9CqxFXPwj0KVej7uhvG4Ih9YYzzsJyyDuU=";
   };
   src_mkl-dnn = fetchFromGitHub {
     owner = "intel";
     repo = "mkl-dnn";
-    rev = "80afa71049cd69a3df32adcccb623b12cd7baa22";
-    hash = "sha256-t5+DF4/qgEYQpTY8Qox0BTfpykfs5kFqYy6HrEJaVu0=";
+    rev = "b38f97eb6f2173513112f15a0481750b8a66e901";
+    hash = "sha256-DD2PnDWDF5WMjBe1UK6X6saOmP6cWytqvRshKchZRGg=";
   };
   src_MSLK = fetchFromGitHub {
     owner = "meta-pytorch";
@@ -261,8 +249,8 @@ rec {
   src_NVTX = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "NVTX";
-    rev = "7d113f290f89eeeae9c957011c497101f3948d9e";
-    hash = "sha256-hXcH/Iosm0YRPFEaLPnZaJCsXE57gh7Obz0zmyWzeXY=";
+    rev = "029d6076946076d5af0196d59e8e0e7bcd37c4d9";
+    hash = "sha256-DSv2IetBJAMC9JEU6bUfG5KDe5jdWytKHHXZ00Tx1rw=";
   };
   src_onnx = fetchFromGitHub {
     owner = "onnx";
@@ -321,8 +309,8 @@ rec {
   src_pytorch = fetchFromGitHub {
     owner = "pytorch";
     repo = "pytorch";
-    rev = "v2.14.1";
-    hash = "sha256-L2ymNrYzddaj3/VteuABtqfs27fJi+a/uSecj7PHDSg=";
+    rev = "v2.15.0";
+    hash = "sha256-9nQzl4mynHqz8T7WufFqRf/UOVREoVlRc9NDZXLf4w0=";
   };
   src_sleef = fetchFromGitHub {
     owner = "shibatch";
@@ -402,7 +390,6 @@ rec {
   '';
   src_flatbuffers_recursive = src_flatbuffers;
   src_fmt_recursive = src_fmt;
-  src_fmt_kineto_recursive = src_fmt_kineto;
   src_FP16_recursive = src_FP16;
   src_FXdiv_recursive = src_FXdiv;
   src_gemmlowp_recursive = src_gemmlowp;
@@ -418,15 +405,6 @@ rec {
   '';
   src_ittapi_recursive = src_ittapi;
   src_json_recursive = src_json;
-  src_kineto_recursive = runCommand "kineto" { } ''
-    cp -r ${src_kineto} $out
-    chmod u+w $out/libkineto/third_party/fmt
-    cp -r ${src_fmt_kineto_recursive}/* $out/libkineto/third_party/fmt
-    chmod u+w $out/libkineto/third_party/googletest
-    cp -r ${src_googletest_recursive}/* $out/libkineto/third_party/googletest
-    chmod u+w $out/libkineto/third_party/json
-    cp -r ${src_json_recursive}/* $out/libkineto/third_party/json
-  '';
   src_kleidiai_recursive = src_kleidiai;
   src_libnop_recursive = src_libnop;
   src_libuv_recursive = src_libuv;
@@ -508,8 +486,6 @@ rec {
     cp -r ${src_ideep_recursive}/* $out/third_party/ideep
     chmod u+w $out/third_party/ittapi
     cp -r ${src_ittapi_recursive}/* $out/third_party/ittapi
-    chmod u+w $out/third_party/kineto
-    cp -r ${src_kineto_recursive}/* $out/third_party/kineto
     chmod u+w $out/third_party/kleidiai
     cp -r ${src_kleidiai_recursive}/* $out/third_party/kleidiai
     chmod u+w $out/third_party/mimalloc
