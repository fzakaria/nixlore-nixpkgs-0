From: "davide-grheco" <davide.crucitti@sergas.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gromacs: select more specific SIMD instruction sets
Date: Tue, 28 Jul 2026 10:26:11 +0000
Message-ID: <546617.patch.1e7da20850ed@nixpkgs.nixlore.dev>
In-Reply-To: <546617@nixpkgs.nixlore.dev>
References: <546617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546617/commits/1e7da20850ed70eb5d326bbfce17cef95b7a67b2
X-GitHub-Login: davide-grheco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gromacs was always defaulting to SSE4.1 SIMD on x86_64 architectures.
Added the detection of systems supporting AVX_512, AVX2_256 and AVX_256
using hostplatform.avx512Support, etc.
This pattern is already present in ELPA:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/el/elpa/package.nix
---
 .../molecular-dynamics/gromacs/default.nix    | 28 ++++++++++---------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index 09cde5a9cdaf..c3537b1ccb0c 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -34,23 +34,25 @@ let
   # The possible values are defined in CMakeLists.txt:
   # AUTO None SSE2 SSE4.1 AVX_128_FMA AVX_256 AVX2_256
   # AVX2_128 AVX_512 AVX_512_KNL MIC ARM_NEON ARM_NEON_ASIMD
-  SIMD =
-    x:
-    if (cpuAcceleration != null) then
-      x
-    else if hostPlatform.system == "i686-linux" then
+  defaultSIMD =
+    if hostPlatform.system == "i686-linux" then
       "SSE2"
-    else if hostPlatform.system == "x86_64-linux" then
-      "SSE4.1"
-    else if hostPlatform.system == "x86_64-darwin" then
-      "SSE4.1"
-    else if hostPlatform.system == "aarch64-darwin" then
-      "ARM_NEON_ASIMD"
-    else if hostPlatform.system == "aarch64-linux" then
+    else if hostPlatform.isx86_64 then
+      if hostPlatform.avx512Support then
+        "AVX_512"
+      else if hostPlatform.avx2Support then
+        "AVX2_256"
+      else if hostPlatform.avxSupport then
+        "AVX_256"
+      else
+        "SSE4.1"
+    else if hostPlatform.isAarch64 then
       "ARM_NEON_ASIMD"
     else
       "None";
 
+  SIMD = if cpuAcceleration != null then cpuAcceleration else defaultSIMD;
+
   source =
     if enablePlumed then
       {
@@ -122,7 +124,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "GMX_HWLOC" true)
-    (lib.cmakeFeature "GMX_SIMD" (SIMD cpuAcceleration))
+    (lib.cmakeFeature "GMX_SIMD" SIMD)
     (lib.cmakeBool "GMX_OPENMP" true)
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
 
