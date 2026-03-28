From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.torch: refactor passthru.tests
Date: Sat, 28 Mar 2026 10:37:34 +0000
Message-ID: <504339.patch.1b84b0eca01a@nixpkgs.nixlore.dev>
In-Reply-To: <504339@nixpkgs.nixlore.dev>
References: <504339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504339/commits/1b84b0eca01ab624115a3de1a0ef1d40f3588c57
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/source/default.nix   |  4 +-
 .../python-modules/torch/tests/default.nix    | 71 +++++++++++++------
 2 files changed, 51 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d104a281a693..cfdb32bd9df5 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -754,7 +754,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     blasProvider = blas.provider;
     # To help debug when a package is broken due to CUDA support
     inherit brokenConditions;
-    tests = callPackage ../tests { };
+    tests = callPackage ../tests {
+      inherit rocmSupport cudaSupport;
+    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/torch/tests/default.nix b/pkgs/development/python-modules/torch/tests/default.nix
index 90fb21d018d7..28e6081b792a 100644
--- a/pkgs/development/python-modules/torch/tests/default.nix
+++ b/pkgs/development/python-modules/torch/tests/default.nix
@@ -1,33 +1,58 @@
-{ callPackage }:
+{
+  lib,
+  stdenv,
+  callPackage,
+  torchvision,
+  torchcodec,
+  torchaudio,
 
-rec {
-  # To perform the runtime check use either
-  # `nix run .#python3Packages.torch.tests.tester-cudaAvailable` (outside the sandbox), or
-  # `nix build .#python3Packages.torch.tests.tester-cudaAvailable.gpuCheck` (in a relaxed sandbox)
-  tester-cudaAvailable = callPackage ./mk-runtime-check.nix {
-    feature = "cuda";
-    versionAttr = "cuda";
-    libraries = ps: [ ps.torchWithCuda ];
-  };
-  tester-rocmAvailable = callPackage ./mk-runtime-check.nix {
-    feature = "rocm";
-    versionAttr = "hip";
-    libraries = ps: [ ps.torchWithRocm ];
+  rocmSupport,
+  cudaSupport,
+}:
+
+let
+  cudaOnly = {
+    # To perform the runtime check use either
+    # `nix run .#python3Packages.torch.tests.tester-cudaAvailable` (outside the sandbox), or
+    # `nix build .#python3Packages.torch.tests.tester-cudaAvailable.gpuCheck` (in a relaxed sandbox)
+    tester-cudaAvailable = callPackage ./mk-runtime-check.nix {
+      feature = "cuda";
+      versionAttr = "cuda";
+      libraries = ps: [ ps.torchWithCuda ];
+    };
+
+    tester-compileCuda = callPackage ./mk-torch-compile-check.nix {
+      feature = "cuda";
+      libraries = ps: [ ps.torchWithCuda ];
+    };
   };
 
-  compileCpu = tester-compileCpu.gpuCheck;
+  rocmOnly = {
+    tester-rocmAvailable = callPackage ./mk-runtime-check.nix {
+      feature = "rocm";
+      versionAttr = "hip";
+      libraries = ps: [ ps.torchWithRocm ];
+    };
+    tester-compileRocm = callPackage ./mk-torch-compile-check.nix {
+      feature = "rocm";
+      libraries = ps: [ ps.torchWithRocm ];
+    };
+  };
+in
+let
   tester-compileCpu = callPackage ./mk-torch-compile-check.nix {
     feature = null;
     libraries = ps: [ ps.torch ];
   };
-  tester-compileCuda = callPackage ./mk-torch-compile-check.nix {
-    feature = "cuda";
-    libraries = ps: [ ps.torchWithCuda ];
-  };
-  tester-compileRocm = callPackage ./mk-torch-compile-check.nix {
-    feature = "rocm";
-    libraries = ps: [ ps.torchWithRocm ];
-  };
+in
+{
+  inherit tester-compileCpu;
+  compileCpu = tester-compileCpu.gpuCheck;
 
   mnist-example = callPackage ./mnist-example { };
+
+  # Core packages from the torch ecosystem
+  inherit torchvision torchaudio torchcodec;
 }
+// lib.optionalAttrs cudaSupport cudaOnly
+// lib.optionalAttrs rocmSupport rocmOnly
