From: "Robin Voetter" <robin@voetter.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] rocmPackages.rocprofiler-register: remove rocm-runtime/clr dependency
Date: Sun, 05 Apr 2026 01:07:00 +0000
Message-ID: <506820.patch.009988725272@nixpkgs.nixlore.dev>
In-Reply-To: <506820@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820/commits/00998872527220688507b26d2e8a3752aecb15d3
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies are no longer required. This breaks a circular dependency
between clr/rocm-runtime and rocprofiler-register, clearning the way for
enabling rocprofiler-register support for those libraries.
---
 .../rocm-modules/rocprofiler-register/default.nix         | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
index a51abd2d0f37..fda008f16ab6 100644
--- a/pkgs/development/rocm-modules/rocprofiler-register/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-register/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  rocm-runtime,
-  rocprofiler,
   numactl,
   libpciaccess,
   libxml2,
@@ -36,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     clang
-    clr
   ];
 
   # TODO(@LunNova): use system fmt&glog once upstream fixes flag to not vendor
@@ -45,9 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     libpciaccess
     libxml2
     elfutils
-    rocm-runtime
-
-    rocprofiler.rocmtoolkit-merged
 
     python3Packages.lxml
     python3Packages.cppheaderparser
@@ -56,8 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pandas
   ];
   cmakeFlags = [
-    "-DCMAKE_MODULE_PATH=${clr}/lib/cmake/hip"
-    "-DHIP_ROOT_DIR=${clr}"
     "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     "-DBUILD_TEST=OFF"
     "-DROCPROFILER_BUILD_TESTS=0"
