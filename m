From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/67] rocmPackages_10: share aotriton, hiprt, rocm-tests with rocmPackages
Date: Tue, 27 Oct 2026 04:27:07 +0000
Message-ID: <579526.patch.9b58f8eb740c@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/9b58f8eb740c4474d3a548f67226cbb574ba12d9
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aotriton, hiprt, rocm-tests are unchanged between ROCm 7.2.4 and 10.1
(no 10.x upstream release, or versioned independently of ROCm), so the
rocmPackages_10 scope calls the existing expression instead of copying
it.

Also add meta.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix | 90 ++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index f05e592ff9e4..7e44b01c40d2 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -8,6 +8,7 @@
   python3Packages,
   openmpi,
   stdenv,
+  pkgs,
 }:
 
 let
@@ -78,6 +79,8 @@ let
       # Replaces hip, opencl-runtime, and rocclr
       clr = self.callPackage ./clr { };
 
+      aotriton = self.callPackage ../aotriton { stdenv = origStdenv; };
+
       hipify = self.callPackage ./hipify {
         stdenv = origStdenv;
       };
@@ -131,6 +134,8 @@ let
 
       hipfft = self.callPackage ./hipfft { };
 
+      hiprt = self.callPackage ../hiprt { };
+
       tensile = pyPackages.callPackage ./tensile {
         inherit (self)
           rocmUpdateScript
@@ -227,6 +232,91 @@ let
         }
       );
       mpi = self.openmpi;
+
+      meta = {
+        # eval all pkgsRocm release attrs with
+        # nix-eval-jobs --force-recurse pkgs/top-level/release.nix -I . --select "p: p.pkgsRocm" --no-instantiate
+        release-packagePlatforms =
+          let
+            platforms = [
+              "x86_64-linux"
+            ];
+            attrPaths = (builtins.fromJSON (builtins.readFile ../release-attrPaths.json)).attrPaths;
+          in
+          lib.foldl' (
+            acc: path:
+            if lib.hasAttrByPath (lib.splitString "." path) pkgs then
+              lib.recursiveUpdate acc (lib.setAttrByPath (lib.splitString "." path) platforms)
+            else
+              acc
+          ) { } attrPaths;
+      };
+
+      rocm-tests = self.callPackage ../rocm-tests {
+        rocmPackages = self;
+      };
+    }
+    // lib.optionalAttrs config.allowAliases {
+      rocmlir = throw ''
+        'rocmlir' (ROCm/rocMLIR) has no ROCm 10 release. MIGraphX uses
+        'rocmlir-triton', the fork it pins.
+      ''; # Added 2026-10-17
+      rocmlir-rock = throw "'rocmlir-rock' has been replaced by 'rocmlir-triton'"; # Added 2026-10-17
+
+      rocm-bandwidth-test = throw ''
+        'rocm-bandwidth-test' has been removed as it is no longer maintained upstream.
+      ''; # Added 2026-10-14
+
+      rpp-opencl = throw ''
+        'rpp-opencl' has been removed as it has been broken for a year and has no consuming packages.
+        Use 'rpp' or 'rpp-cpu' instead.
+      ''; # Added 2026-03-08
+
+      rocmPath = throw ''
+        'rocm-path' has been removed. If a ROCM_PATH value is required in nixpkgs please
+        construct one with the minimal set of required deps.
+        For convenience use outside of nixpkgs consider one of the entries in
+        'rocmPackages.meta'.
+      ''; # Added 2025-09-30
+
+      rocm-merged-llvm = throw ''
+        'rocm-merged-llvm' has been removed.
+        For 'libllvm' or 'libclang' use 'rocmPackages.llvm.libllvm/clang'.
+        For a ROCm compiler toolchain use 'rocmPackages.rocm-toolchain'.
+        If a package uses '$<TARGET_FILE:clang>' in CMake from 'libclang'
+        it may be necessary to convince it to use 'rocm-toolchain' instead.
+        'rocm-merged-llvm' avoided this at the cost of significantly bloating closure
+        size.
+      ''; # Added 2025-09-30
+
+      hsa-amd-aqlprofile-bin = lib.warn ''
+        'hsa-amd-aqlprofile-bin' has been replaced by 'aqlprofile'.
+      '' self.aqlprofile; # Added 2025-08-27
+
+      triton = throw ''
+        'rocmPackages.triton' has been removed. Please use python3Packages.triton
+      ''; # Added 2025-08-24
+
+      rocm-thunk = throw ''
+        'rocm-thunk' has been removed. It's now part of the ROCm runtime.
+      ''; # Added 2025-3-16
+
+      clang-ocl = throw ''
+        'clang-ocl' has been deprecated upstream. Use ROCm's clang directly.
+      ''; # Added 2025-3-16
+
+      miopengemm = throw ''
+        'miopengemm' has been deprecated.
+      ''; # Added 2024-3-3
+
+      miopen-opencl = throw ''
+        'miopen-opencl' has been deprecated.
+      ''; # Added 2024-3-3
+
+      mivisionx-opencl = throw ''
+        'mivisionx-opencl' has been deprecated.
+        Other versions of mivisionx are still available.
+      ''; # Added 2024-3-24
     }
   );
   scopeForArches =
