From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.writeGpuTestPython: add gpuCheckArgs parameter
Date: Mon, 06 Oct 2025 08:57:48 +0000
Message-ID: <449057.patch.f212d9384a01@nixpkgs.nixlore.dev>
In-Reply-To: <449057@nixpkgs.nixlore.dev>
References: <449057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449057/commits/f212d9384a011b984a1f9f6967474f4a1d25a99e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows to provide nativeBuildInputs to the test derivation (gpuCheck).

Co-authored-by: "Else, Someone" <else@someonex.net>
---
 .../packages/writeGpuTestPython.nix           | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
index 23282e916929..ea7a52e6fe2c 100644
--- a/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
+++ b/pkgs/development/cuda-modules/packages/writeGpuTestPython.nix
@@ -3,11 +3,13 @@
   runCommand,
   python3Packages,
   makeWrapper,
+  writableTmpDirAsHomeHook,
 }:
 {
   feature ? "cuda",
   name ? if feature == null then "cpu" else feature,
   libraries ? [ ], # [PythonPackage] | (PackageSet -> [PythonPackage])
+  gpuCheckArgs ? { },
   ...
 }@args:
 
@@ -28,6 +30,7 @@ let
     runCommand "tester-${name}"
       (
         lib.removeAttrs args [
+          "gpuCheckArgs"
           "libraries"
           "name"
         ]
@@ -52,10 +55,18 @@ let
   tester' = tester.overrideAttrs (oldAttrs: {
     passthru.gpuCheck =
       runCommand "test-${name}"
-        {
-          nativeBuildInputs = [ tester' ];
-          requiredSystemFeatures = lib.optionals (feature != null) [ feature ];
-        }
+        (
+          gpuCheckArgs
+          // {
+            nativeBuildInputs = [
+              tester'
+            ]
+            ++ gpuCheckArgs.nativeBuildInputs or [ ];
+
+            requiredSystemFeatures =
+              lib.optionals (feature != null) [ feature ] ++ gpuCheckArgs.requiredSystemFeatures or [ ];
+          }
+        )
         ''
           set -e
           ${tester.meta.mainProgram or (lib.getName tester')}
