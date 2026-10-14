From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/36] rocmPackages: 7.2.4 -> 10.1.0
Date: Wed, 14 Oct 2026 04:43:51 +0000
Message-ID: <573885.patch.3df595573d5f@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/3df595573d5f39503c56972671cbc3ea5ef09763
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump the bulk of the ROCm package set to ROCm 10.1.0. AMD skipped the 8.x
and 9.x series; 10.x is built from the TheRock monorepos (ROCm/rocm-systems
93273aa3, ROCm/rocm-libraries c7b00f89, ROCm/llvm-project 13741c85). This
is the mechanical mass bump; packages that needed non-trivial rework are
split into their own commits.

The source tags changed scheme in 10.x: the old three-component
'rocm-X.Y.Z' tags end at rocm-7.2.4, and the rocm-systems / rocm-libraries
/ llvm-project monorepos now publish two-component 'therock-X.Y' tags.
Package 'rev' therefore moves from "rocm-${version}" to
"therock-${lib.versions.majorMinor version}" while version stays the full
"10.1.0", keeping a single source of truth for the updater.

Mechanical fallout included here:
- hipblas, hipsparse: new find_package(Python3 REQUIRED) -> add python3.
- rocalution, rpp: moved into the rocm-libraries monorepo (sparse
  checkout projects/<name> + shared).
- rocprofiler-register: drop 3 fetchpatches now upstream.
- rocfft: rebase log-every-n-aot-jobs.patch onto the 10.1 source.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/aqlprofile/default.nix       |  6 ++--
 pkgs/development/rocm-modules/clr/default.nix | 15 +++++++--
 .../development/rocm-modules/half/default.nix |  4 +--
 .../rocm-modules/hip-common/default.nix       |  6 ++--
 .../rocm-modules/hipblas-common/default.nix   |  6 ++--
 .../rocm-modules/hipblas/default.nix          |  9 ++++--
 .../rocm-modules/hipcub/default.nix           |  6 ++--
 .../rocm-modules/hipfft/default.nix           |  6 ++--
 .../rocm-modules/hipify/default.nix           |  6 ++--
 .../rocm-modules/hiprand/default.nix          |  6 ++--
 .../rocm-modules/hipsparse/default.nix        |  9 ++++--
 pkgs/development/rocm-modules/rdc/default.nix |  6 ++--
 .../rocm-modules/rocalution/default.nix       | 14 +++++---
 .../rocm-modules/rocfft/default.nix           |  6 ++--
 .../rocfft/log-every-n-aot-jobs.patch         | 32 ++++++-------------
 .../rocm-modules/rocm-cmake/default.nix       |  6 ++--
 .../rocm-modules/rocm-core/default.nix        |  6 ++--
 .../rocm-modules/rocm-smi/default.nix         |  6 ++--
 .../rocm-modules/rocminfo/default.nix         |  6 ++--
 .../rocm-modules/rocprim/default.nix          |  6 ++--
 .../rocprofiler-register/default.nix          | 29 ++---------------
 .../rocm-modules/rocprofiler/default.nix      |  6 ++--
 .../rocm-modules/rocrand/default.nix          |  6 ++--
 .../rocm-modules/rocsparse/default.nix        |  6 ++--
 .../rocm-modules/rocthrust/default.nix        |  6 ++--
 .../rocm-modules/roctracer/default.nix        |  6 ++--
 pkgs/development/rocm-modules/rpp/default.nix | 14 +++++---
 .../rocm-modules/tensile/default.nix          |  6 ++--
 28 files changed, 119 insertions(+), 127 deletions(-)

diff --git a/pkgs/development/rocm-modules/aqlprofile/default.nix b/pkgs/development/rocm-modules/aqlprofile/default.nix
index 34b1d92f3d57..5400fc0a50a1 100644
--- a/pkgs/development/rocm-modules/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/aqlprofile/default.nix
@@ -9,17 +9,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aqlprofile";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/aqlprofile"
       "shared"
     ];
-    hash = "sha256-74HjB5Ughu17rSRx9mfCCsPJI4TVyXnT4aU7vIbm7ak=";
+    hash = "sha256-7yeEJoyShSCwy1MTCeArYBabh5qTVm5uZL8N74rvxPA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/aqlprofile";
 
diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
index 554c76d845c0..9d4343a67096 100644
--- a/pkgs/development/rocm-modules/clr/default.nix
+++ b/pkgs/development/rocm-modules/clr/default.nix
@@ -70,7 +70,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clr";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -83,12 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/clr"
       "shared"
     ];
-    hash = "sha256-//cQBKlSB9uSP4fBgJpI1FxnqlzyQN913CHVGa2tqv8=";
+    hash = "sha256-uK/JD5p72os15+n6Jw6aU0xELphBHdYnVu7NmXC3BA4=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/clr";
 
@@ -212,6 +212,15 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${rocminfo}/bin/* $out/bin
     ln -s ${rocm-core}/include/* $out/include/
 
+    # CLR 10.1 installs a distro-style ICD vendor file (bare "libamdocl64.so")
+    # and an ld.so.conf.d snippet pointing at /opt/rocm/lib into $out/etc.
+    # Neither works here, and the NixOS amdgpu module puts both $out and $icd
+    # into hardware.graphics.extraPackages, so the vendor file would collide
+    # with the one $icd provides below. Remove them; rmdir fails loudly if a
+    # future release adds anything else under $out/etc.
+    rm $out/etc/OpenCL/vendors/amdocl64.icd $out/etc/ld.so.conf.d/10-rocm-opencl.conf
+    rmdir $out/etc/OpenCL/vendors $out/etc/OpenCL $out/etc/ld.so.conf.d $out/etc
+
     # Replace rocm-opencl-icd functionality
     mkdir -p $icd/etc/OpenCL/vendors
     echo "$out/lib/libamdocl64.so" > $icd/etc/OpenCL/vendors/amdocl64.icd
diff --git a/pkgs/development/rocm-modules/half/default.nix b/pkgs/development/rocm-modules/half/default.nix
index 8541b82d596f..45ea2f8f861a 100644
--- a/pkgs/development/rocm-modules/half/default.nix
+++ b/pkgs/development/rocm-modules/half/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "half";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "half";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     hash = "sha256-If9O5BEeymsLN+C0drZsPSxEWXpJTxeDBGNHNXSumm4=";
   };
 
diff --git a/pkgs/development/rocm-modules/hip-common/default.nix b/pkgs/development/rocm-modules/hip-common/default.nix
index f2415ab549c3..f25626aed0cf 100644
--- a/pkgs/development/rocm-modules/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/hip-common/default.nix
@@ -7,17 +7,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hip"
       "shared"
     ];
-    hash = "sha256-orfTXKjcZJ5E73cmXEyltZVYhCQo8FLExVHM3J/rqUM=";
+    hash = "sha256-MP92iAemtjBLt9hy4JJpud+UfT2xolfm7mtLknrU5EE=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hip";
 
diff --git a/pkgs/development/rocm-modules/hipblas-common/default.nix b/pkgs/development/rocm-modules/hipblas-common/default.nix
index 6ddc7c8e258a..dfb44aeb3005 100644
--- a/pkgs/development/rocm-modules/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/hipblas-common/default.nix
@@ -8,17 +8,17 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas-common";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipblas-common"
       "shared"
     ];
-    hash = "sha256-83LgS4I1fMSaNtWdVFf1qhYRMT7a9jVzO3XpUzEipXg=";
+    hash = "sha256-2sUJqcy/LSfKOvY1IBzlxmbKZImMxf6YGA+qQml8DLc=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblas-common";
 
diff --git a/pkgs/development/rocm-modules/hipblas/default.nix b/pkgs/development/rocm-modules/hipblas/default.nix
index af6c62021180..ec1bcc999b35 100644
--- a/pkgs/development/rocm-modules/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/hipblas/default.nix
@@ -5,6 +5,7 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
+  python3,
   clr,
   gfortran,
   hipblas-common,
@@ -24,7 +25,7 @@
 # Can also use cuBLAS
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -42,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipblas"
       "shared"
     ];
-    hash = "sha256-1+aNDotV5liHBnGddmWtaKYCcsWPxQD3AoEubnghV0M=";
+    hash = "sha256-VUM+5qu8VK6fUbKPCVMm0PtmuZhJZYfEI6aKJEV9Vwg=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblas";
 
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     rocm-cmake
+    # CMakeLists.txt does find_package(Python3 REQUIRED)
+    python3
     clr
     gfortran
   ];
diff --git a/pkgs/development/rocm-modules/hipcub/default.nix b/pkgs/development/rocm-modules/hipcub/default.nix
index a775d81509a1..7aa7488654cc 100644
--- a/pkgs/development/rocm-modules/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/hipcub/default.nix
@@ -17,7 +17,7 @@
 # CUB can also be used as a backend instead of rocPRIM.
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipcub";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -32,12 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipcub"
       "shared"
     ];
-    hash = "sha256-geO6LS1osKAlmVRtiZ6keqFHsJccyB7pRZdWPEkue2M=";
+    hash = "sha256-66uC/CxNSXoHWo9uSbrYfqZkchr7zHVLrwbsfZoYtUQ=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipcub";
 
diff --git a/pkgs/development/rocm-modules/hipfft/default.nix b/pkgs/development/rocm-modules/hipfft/default.nix
index 62c98375d029..00207bd8f069 100644
--- a/pkgs/development/rocm-modules/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/hipfft/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfft";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -39,13 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipfft"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-EtxZuxBPx6trTN9iC7uri2+UR0Eolp919Ry4U1PEqNA=";
+    hash = "sha256-QTcdNpA/xEH99DZ6rlhMGWUVpc0aitve4lKlhNiF0OM=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipfft";
 
diff --git a/pkgs/development/rocm-modules/hipify/default.nix b/pkgs/development/rocm-modules/hipify/default.nix
index b121f0859dce..ae5b33bd0980 100644
--- a/pkgs/development/rocm-modules/hipify/default.nix
+++ b/pkgs/development/rocm-modules/hipify/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipify";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIPIFY";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-LC0lnYetV7RPVw92zew6za6bDH4zmnERXUM4MVaRVtc=";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    hash = "sha256-Ayw+jfXmeK9XDy1C+cmalTIDStvr6kGY2n78x5b2KYk=";
   };
 
   strictDeps = true;
diff --git a/pkgs/development/rocm-modules/hiprand/default.nix b/pkgs/development/rocm-modules/hiprand/default.nix
index 5e0fd0812ada..992a67dc875a 100644
--- a/pkgs/development/rocm-modules/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/hiprand/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprand";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -26,12 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hiprand"
       "shared"
     ];
-    hash = "sha256-bjcwjN1dNukhoDAbiSpATlK6dtAwM8bOJTe3IjhdwwY=";
+    hash = "sha256-ocVmceoelvCbg95F+z02wbSi+M/Wm4nFolrlpqKIhlk=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hiprand";
 
diff --git a/pkgs/development/rocm-modules/hipsparse/default.nix b/pkgs/development/rocm-modules/hipsparse/default.nix
index 7057fb8ceb5b..bcd449c17bec 100644
--- a/pkgs/development/rocm-modules/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/hipsparse/default.nix
@@ -5,6 +5,7 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
+  python3,
   rocsparse,
   clr,
   gfortran,
@@ -19,7 +20,7 @@
 # This can also use cuSPARSE as a backend instead of rocSPARSE
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsparse";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -34,18 +35,20 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsparse"
       "shared"
     ];
-    hash = "sha256-E1chG+giFtf02fjutoV4yM2XvrQKjgXRSvxs0NBBkvI=";
+    hash = "sha256-kvDzX1SnvumRgj+Va+zFPbU93dZttIE/ovL4BPG2Xi0=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsparse";
 
   nativeBuildInputs = [
     cmake
     rocm-cmake
+    # CMakeLists.txt does find_package(Python3 REQUIRED)
+    python3
     clr
     gfortran
   ];
diff --git a/pkgs/development/rocm-modules/rdc/default.nix b/pkgs/development/rocm-modules/rdc/default.nix
index 8c5debc4dec4..a5f995bea9e3 100644
--- a/pkgs/development/rocm-modules/rdc/default.nix
+++ b/pkgs/development/rocm-modules/rdc/default.nix
@@ -49,7 +49,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdc";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -64,12 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rdc"
       "shared"
     ];
-    hash = "sha256-SmySauRxFnEQJVTjGYf4TpmQclTwZG2RZrk3u6ko5Qo=";
+    hash = "sha256-tcov375DXHX1L/HhACevulzBOhq7Gp08j8SDEuVgPYU=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rdc";
 
diff --git a/pkgs/development/rocm-modules/rocalution/default.nix b/pkgs/development/rocm-modules/rocalution/default.nix
index 8fd50e6fc589..ce753b0f728c 100644
--- a/pkgs/development/rocm-modules/rocalution/default.nix
+++ b/pkgs/development/rocm-modules/rocalution/default.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocalution";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -39,10 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocALUTION";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-yPM26e8tGNpPScIriAPRb+6OZfdpX4PgE0E9bmc3FkU=";
+    # rocALUTION moved into the rocm-libraries monorepo during the TheRock 7.x series
+    repo = "rocm-libraries";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocalution"
+      "shared"
+    ];
+    hash = "sha256-peElY9WF9GbITUkeUwW0Ys8UYrUeXQ3Go7uWYGvMZBY=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocalution";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/rocm-modules/rocfft/default.nix b/pkgs/development/rocm-modules/rocfft/default.nix
index c48529ac5a83..b7d89552a909 100644
--- a/pkgs/development/rocm-modules/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/rocfft/default.nix
@@ -20,17 +20,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocfft${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocfft"
       "shared"
     ];
-    hash = "sha256-RjWMzLX0nBA8ClweJ8YgRTn+Nzt/VUkOoSw3jMQ3IWg=";
+    hash = "sha256-N7bqrYrrYg9p6YnG7UcvOL7qYDPD/XwKUj7Jco57/oY=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocfft";
 
diff --git a/pkgs/development/rocm-modules/rocfft/log-every-n-aot-jobs.patch b/pkgs/development/rocm-modules/rocfft/log-every-n-aot-jobs.patch
index 266f495d3e7c..6b366860f5c4 100644
--- a/pkgs/development/rocm-modules/rocfft/log-every-n-aot-jobs.patch
+++ b/pkgs/development/rocm-modules/rocfft/log-every-n-aot-jobs.patch
@@ -1,11 +1,10 @@
 diff --git a/library/src/rocfft_aot_helper.cpp b/library/src/rocfft_aot_helper.cpp
-index f0a889f4..452eb37f 100644
---- a/library/src/rocfft_aot_helper.cpp
-+++ b/library/src/rocfft_aot_helper.cpp
-@@ -771,26 +771,22 @@ int main(int argc, char** argv)
+--- a/library/src/rocfft_aot_helper.cpp	2026-09-23 08:37:25.278407528 -0700
++++ b/library/src/rocfft_aot_helper.cpp	2026-09-23 08:37:25.298619033 -0700
+@@ -786,12 +786,19 @@
      for(size_t i = 0; i < NUM_THREADS; ++i)
      {
-         threads.emplace_back([&queue, &gpu_archs]() {
+         threads.emplace_back([&queue, &gpu_archs, &rtc_helper]() {
 +            int compile_count = 0;
              while(true)
              {
@@ -13,23 +12,12 @@ index f0a889f4..452eb37f 100644
                  if(item.kernel_name.empty())
                      break;
  
++                // Emit periodic progress so the Nix builder does not time out on the
++                // long, otherwise-silent ahead-of-time kernel compile step.
 +                if(++compile_count % 16 == 0)
-+                    std::cerr << "rocfft_aot_helper processing " << item.kernel_name << std::endl << std::flush;
++                    std::cerr << "rocfft_aot_helper processing " << item.kernel_name
++                              << std::endl
++                              << std::flush;
                  for(const auto& gpu_arch : gpu_archs)
                  {
--                    if(item.sol_arch_name.empty())
-+                    if(item.sol_arch_name.empty() || gpu_arch.find(item.sol_arch_name) != std::string::npos)
-                     {
-                         RTCCache::cached_compile(
-                             item.kernel_name, gpu_arch, item.generate_src, generator_sum());
-                     }
--                    else if(gpu_arch.find(item.sol_arch_name) != std::string::npos)
--                    {
--                        // std::cout << "arch: " << gpu_arch
--                        //           << ", solution-kernel: " << item.kernel_name << std::endl;
--                        RTCCache::cached_compile(
--                            item.kernel_name, gpu_arch, item.generate_src, generator_sum());
--                    }
-                 }
-             }
-         });
+                     if(item.sol_arch_name.empty())
diff --git a/pkgs/development/rocm-modules/rocm-cmake/default.nix b/pkgs/development/rocm-modules/rocm-cmake/default.nix
index dac12d5d0fcc..ea7fdedd61f4 100644
--- a/pkgs/development/rocm-modules/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/rocm-cmake/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    hash = "sha256-im6UO0crO0Jc27zkTsdvJYPHit8IGlw/vDPGrmP1XqY=";
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/rocm-modules/rocm-core/default.nix b/pkgs/development/rocm-modules/rocm-core/default.nix
index 861c6107935e..a06aa067e7e3 100644
--- a/pkgs/development/rocm-modules/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/rocm-core/default.nix
@@ -17,17 +17,17 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-core"
       "shared"
     ];
-    hash = "sha256-Y3WuDwruD5zKN2epwfUCZAGq5vgxCT27awJN8JxmOsY=";
+    hash = "sha256-3bEmFF4jivCslDINOTA5nIu1/nreGWZuIMYMxaUgd18=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-core";
 
diff --git a/pkgs/development/rocm-modules/rocm-smi/default.nix b/pkgs/development/rocm-modules/rocm-smi/default.nix
index ad5309419916..2f60cda46a88 100644
--- a/pkgs/development/rocm-modules/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/rocm-smi/default.nix
@@ -11,17 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-smi-lib"
       "shared"
     ];
-    hash = "sha256-Si8SbeVKUBtqk6h2QJ9ssQV68bLq6TvESrYXJuArHd8=";
+    hash = "sha256-t5yMLdDaylgdhreVzWBmhY5rFvNSGRs3v2bZcRQyqI0=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-smi-lib";
 
diff --git a/pkgs/development/rocm-modules/rocminfo/default.nix b/pkgs/development/rocm-modules/rocminfo/default.nix
index 1cfbe4ddc9b7..bf467e12e768 100644
--- a/pkgs/development/rocm-modules/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/rocminfo/default.nix
@@ -12,18 +12,18 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.2.4";
+  version = "10.1.0";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocminfo"
       "shared"
     ];
-    hash = "sha256-0esRBEXVibC2uzyonpc0ABNNHQ2NAWZrBmmg6p1zP0c=";
+    hash = "sha256-oK9fUtHb2qvFTpQ/9KE6LfiopDUvoreApZtsDb9aGvA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocminfo";
 
diff --git a/pkgs/development/rocm-modules/rocprim/default.nix b/pkgs/development/rocm-modules/rocprim/default.nix
index 577cbfb86201..20fc4d5c1e0a 100644
--- a/pkgs/development/rocm-modules/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/rocprim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprim";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprim"
       "shared"
     ];
-    hash = "sha256-e0mZ27OXyblcnXQGv2ex/CvWx9smw6nBbHZIijj7lP8=";
+    hash = "sha256-ObSLanTmi2Utv7kWM7hjnVzmNU2e4P23SB3+7Z3qO0o=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprim";
 
diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index 710985790d70..119d8bbe29b1 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -17,43 +17,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler-register";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprofiler-register"
       "shared"
     ];
-    hash = "sha256-XhxED3LHIjxBcSVyyEC3pgg0fyKyfKtHkF7umExSboM=";
+    hash = "sha256-/y+ZerbaSKyHfEttomNtmF5zccnpqsQFNw/5gjGBuyA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler-register";
 
-  patches = [
-    (fetchpatch {
-      # [rocprofiler-sdk][rocprofiler-register] add CPackComponent
-      url = "https://github.com/ROCm/rocm-systems/commit/ef7253365c420ca486f074b9e9119a222e30fea0.patch";
-      hash = "sha256-dwqvZ4AaTcOk2mSnxgHp/NbhjlD8W6KVz1H5ZF4i/Tw=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # [rocprofiler-register] Fix compilation with system fmt/glog
-      url = "https://github.com/ROCm/rocm-systems/commit/c8ad2522083c6e00539ce5c1c22df766c20084fb.patch";
-      hash = "sha256-VloRKV6kUzIfIInltx/bV1EM0FUfeQZrVAx6qgdsLyg=";
-      relative = "projects/rocprofiler-register";
-    })
-    (fetchpatch {
-      # fix(rocprofiler-sdk): include fmt/format.h instead of fmt/core.h for fmt::format
-      # fmt 12.2.0 changes the meaning of fmt/core.h so it no longer includes
-      # fmt::format, so this upstream commit switches to the correct header.
-      url = "https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a.patch";
-      hash = "sha256-ip/s7tmUptcXMen3fyQJYKiZKwoe3SH0XqTVb0YBA7k=";
-      relative = "projects/rocprofiler-register";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     clang
diff --git a/pkgs/development/rocm-modules/rocprofiler/default.nix b/pkgs/development/rocm-modules/rocprofiler/default.nix
index 02500210e2d2..94c51597bf60 100644
--- a/pkgs/development/rocm-modules/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler/default.nix
@@ -44,18 +44,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprofiler";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocprofiler"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-Wo0pymD8LsrdczdIUEEVe5x2Id//KIFkh40kliAQgWo=";
+    hash = "sha256-vKs+2TpbxmHZNmQK0WDRRKohUTpu/Zkc1V1b8V+lExk=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprofiler";
 
diff --git a/pkgs/development/rocm-modules/rocrand/default.nix b/pkgs/development/rocm-modules/rocrand/default.nix
index cefff33fafd6..32912d645f7d 100644
--- a/pkgs/development/rocm-modules/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/rocrand/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocrand"
       "shared"
     ];
-    hash = "sha256-tl++h7LSEXf0jWe007+RIRwYHdB6TKPDpzipj1Emew8=";
+    hash = "sha256-vBNKXBOfBi+f9VaxZWaka/phgidi/lGOow+aSjBpy+4=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocrand";
 
diff --git a/pkgs/development/rocm-modules/rocsparse/default.nix b/pkgs/development/rocm-modules/rocsparse/default.nix
index db7b0b156850..b7929b6e9b65 100644
--- a/pkgs/development/rocm-modules/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/rocsparse/default.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsparse${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -35,12 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocsparse"
       "shared"
     ];
-    hash = "sha256-hkfBTcLig39al2w8zFTSQQnouaou9wlD6VlvIyFTNMg=";
+    hash = "sha256-CdUH85q4ZwZh+1OwzOMvLhE0LSwkAl4RzBSjhY1xuGo=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocsparse";
 
diff --git a/pkgs/development/rocm-modules/rocthrust/default.nix b/pkgs/development/rocm-modules/rocthrust/default.nix
index 653498cb8565..2e0d83c036d2 100644
--- a/pkgs/development/rocm-modules/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/rocthrust/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/rocthrust"
       "shared"
     ];
-    hash = "sha256-wHEgpmBZCYtvp+OyebrRyfoFz3WQyKWfHPrdzQVL8lY=";
+    hash = "sha256-VYIOMrJj+6fxuV3SkntYnPnCsyqAvLERlxrQQ5qzYJA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocthrust";
 
diff --git a/pkgs/development/rocm-modules/roctracer/default.nix b/pkgs/development/rocm-modules/roctracer/default.nix
index 6cc979eb3648..179cf62f1f7f 100644
--- a/pkgs/development/rocm-modules/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/roctracer/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -34,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/roctracer"
       "shared"
     ];
-    hash = "sha256-Ps9b/MMdxXthGV96ZDg0kZGPdmn7Sy5if1a/Fjx2fEE=";
+    hash = "sha256-1pXWl8yUlfw5C3PFhrLxXPwHxscu1+AHx+lEqhl59vk=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/roctracer";
 
diff --git a/pkgs/development/rocm-modules/rpp/default.nix b/pkgs/development/rocm-modules/rpp/default.nix
index f43c630e470e..a2411c589994 100644
--- a/pkgs/development/rocm-modules/rpp/default.nix
+++ b/pkgs/development/rocm-modules/rpp/default.nix
@@ -19,14 +19,20 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpp-${if useCPU then "cpu" else "hip"}";
 
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rpp";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-6e4JHKFC2dvtSGo9xbQKzIdUwlHB09pr5C/5xHwP3l4=";
+    # rpp lives in the rocm-libraries monorepo since ROCm 10
+    repo = "rocm-libraries";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rpp"
+      "shared"
+    ];
+    hash = "sha256-ZD3gzZhb1n5hSJ6nnYVksuoYEEy+wzaLbh02tMdv8dQ=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rpp";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/rocm-modules/tensile/default.nix b/pkgs/development/rocm-modules/tensile/default.nix
index ee84ccc4eabe..016978b5280e 100644
--- a/pkgs/development/rocm-modules/tensile/default.nix
+++ b/pkgs/development/rocm-modules/tensile/default.nix
@@ -18,18 +18,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensile";
-  version = "7.2.4";
+  version = "10.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "shared/tensile"
       "shared"
     ];
-    hash = "sha256-sYudPiEPGeZLmf6+3XfQDZqRXiKgRsGPucApzYwlGV8=";
+    hash = "sha256-OJPndaRrXoWsqrEFYRRhU8qnivb1zLigFQ2McWqMMDk=";
   };
   sourceRoot = "${finalAttrs.src.name}/shared/tensile";
 
