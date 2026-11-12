From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spfft: split output out -> out, dev
Date: Thu, 12 Nov 2026 15:15:50 +0000
Message-ID: <587231.patch.feefb0def8ea@nixpkgs.nixlore.dev>
In-Reply-To: <587231@nixpkgs.nixlore.dev>
References: <587231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587231/commits/feefb0def8ead22590669c5b9c1fdc4a3f701f30
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces the closure size of cp2k by approx 700 MB
---
 pkgs/by-name/sp/spfft/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spfft/package.nix b/pkgs/by-name/sp/spfft/package.nix
index 648c1b1cb12e..f0dc9758f663 100644
--- a/pkgs/by-name/sp/spfft/package.nix
+++ b/pkgs/by-name/sp/spfft/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "eth-cscs";
     repo = "SpFFT";
@@ -41,6 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Qc/omdRv7dW9NJUOczMZJKhc+Z/sXeIxv3SbpegAGdU=";
   };
 
+  # Support absolute install dirs, required for split outputs
+  postPatch = ''
+    substituteInPlace cmake/SpFFT.pc.in \
+      --replace-fail ''\'''${prefix}/@CMAKE_INSTALL_LIBDIR@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail ''\'''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail '$<INSTALL_INTERFACE:include>' '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_FULL_INCLUDEDIR}>' \
+      --replace-fail '$<INSTALL_INTERFACE:include/spfft>' '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_FULL_INCLUDEDIR}/spfft>'
+  '';
+
   nativeBuildInputs = [
     cmake
     gfortran
@@ -70,9 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SPFFT_MPI" true)
     (lib.cmakeBool "SPFFT_SINGLE_PRECISION" false)
     (lib.cmakeBool "SPFFT_FORTRAN" true)
-    # Required due to broken CMake files
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
   ]
   ++ lib.optionals (gpuBackend == "cuda") [
     (lib.cmakeFeature "SPFFT_GPU_BACKEND" "CUDA")
