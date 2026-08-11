From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.executorch: 1.3.1 -> 1.4.0
Date: Tue, 11 Aug 2026 13:06:40 +0000
Message-ID: <551487.patch.944d11db7ca8@nixpkgs.nixlore.dev>
In-Reply-To: <551487@nixpkgs.nixlore.dev>
References: <551487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551487/commits/944d11db7ca87fbfc8f4925a4b5b0be7af4b69d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.3.1...v1.4.0

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.4.0
---
 .../python-modules/executorch/default.nix     | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 2e1ff5ab5194..f77a4d8ba903 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -51,9 +51,19 @@
   cudaSupport ? torch.cudaSupport,
   cudaPackages,
 }:
+let
+  # The Cortex-M backend fetches CMSIS-NN through `FetchContent` at configure time.
+  # Revision taken from `CMSIS_NN_VERSION` in `backends/cortex_m/CMakeLists.txt`.
+  cmsis-nn-src = fetchFromGitHub {
+    owner = "ARM-software";
+    repo = "CMSIS-NN";
+    rev = "dbf45dbfcc515421dd6099037d3e2637b90748c8";
+    hash = "sha256-FOr7DevJxroGAOmnqKK9/suXjOeaZYQFlFIrYmU19WQ=";
+  };
+in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "executorch";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -67,7 +77,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-UyMPY+qYTHYZDeftj4YVqzO2ibTswzd+HWW5JeXHW0Q=";
+    hash = "sha256-l8Wpjbu+jcuGAlt0kEGvmRQ/Xh4+mrPzTOpChc8g5nA=";
   };
 
   postPatch =
@@ -115,6 +125,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
       # For some cmake-tier reason, cmakeBool does not work here
       (lib.cmakeFeature "EXECUTORCH_BUILD_CUDA" (if cudaSupport then "ON" else "OFF"))
+
+      # Avoid fetching CMSIS-NN from the network
+      (lib.cmakeFeature "CMSIS_NN_LOCAL_PATH" cmsis-nn-src.outPath)
     ];
   }
   // lib.optionalAttrs cudaSupport {
@@ -158,6 +171,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pythonRelaxDeps = [
     "mpmath"
     "scikit-learn"
+    # Upstream requires a torch nightly (>=2.13.0a0), but builds fine against the released 2.12
+    "torch"
     "torchao"
   ];
   dependencies = [
