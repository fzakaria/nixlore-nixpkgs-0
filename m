From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceres-solver: cleanup, fix cuda build
Date: Mon, 07 Sep 2026 21:05:20 +0000
Message-ID: <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
In-Reply-To: <561033@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033/commits/c7c8399010c377cc80c0b118d62e62632b63ef65
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/ce/ceres-solver/package.nix | 105 +++++++++++++++++++----
 1 file changed, 89 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
index 54d919d75764..597f71db131a 100644
--- a/pkgs/by-name/ce/ceres-solver/package.nix
+++ b/pkgs/by-name/ce/ceres-solver/package.nix
@@ -1,26 +1,45 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  blas,
+  config,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
-  eigen,
+  cudaPackages,
+
+  # buildInputs
   gflags,
+
+  # propagatedBuildInputs
+  eigen,
   glog,
-  suitesparse,
+  blas,
   metis,
-  runTests ? false,
+  suitesparse,
+
+  # passthru
+  nix-update-script,
+
   enableStatic ? stdenv.hostPlatform.isStatic,
   withBlas ? true,
+  cudaSupport ? config.cudaSupport,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "ceres-solver";
   version = "2.2.0";
 
-  src = fetchurl {
-    url = "http://ceres-solver.org/ceres-solver-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-SLIwKnmG7OFyiYR3w7zW3rj7XPGbMye8SZaarUzt6C0=";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ceres-solver";
+    repo = "ceres-solver";
+    tag = finalAttrs.version;
+    hash = "sha256-5SdHXcgwTlkDIUuyOQgD8JlAElk7aEWcFo/nyeOgN/k=";
   };
 
   outputs = [
@@ -28,20 +47,49 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optional runTests gflags;
+  # https://github.com/ceres-solver/ceres-solver/blob/85331393dc0dff09f6fb9903ab0c4bfa3e134b01/CMakeLists.txt#L251-L252
+  postPatch = lib.optionalString cudaSupport ''
+    nixLog "patching $PWD/CMakeLists.txt to remove hardcoded CUDA architectures"
+    substituteInPlace "$PWD/CMakeLists.txt" \
+      --replace-fail \
+        'set(CMAKE_CUDA_ARCHITECTURES' \
+        '# set(CMAKE_CUDA_ARCHITECTURES'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs =
+    lib.optionals finalAttrs.doCheck [
+      gflags
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_cudart
+      cudaPackages.libcublas
+      cudaPackages.libcusolver
+      cudaPackages.libcusparse
+    ];
+
   propagatedBuildInputs = [
     eigen
     glog
   ]
   ++ lib.optionals withBlas [
     blas
-    suitesparse
     metis
+    suitesparse
   ];
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!enableStatic))
+    (lib.cmakeBool "USE_CUDA" cudaSupport)
+  ]
+  ++ lib.optionals cudaSupport [
+    (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
   # The Basel BUILD file conflicts with the cmake build directory on
@@ -50,14 +98,39 @@ stdenv.mkDerivation (finalAttrs: {
     rm BUILD
   '';
 
-  doCheck = runTests;
-
+  doCheck = false;
   checkTarget = "test";
 
+  preCheck =
+    let
+      skippedTests = lib.concatStringsSep ":" [
+        # Failing (with more or less consistency) due to floating-point tolerance issues.
+        # Upstream issue: https://github.com/ceres-solver/ceres-solver/issues/1062
+        "Polynomial.NullPointerAsImaginaryPartWorks"
+        "Polynomial.PolynomialNullPointerAsImaginaryPartWorks"
+        "Polynomial.QuarticPolynomialWithTwoClustersOfCloseRootsWorks"
+        "Polynomial.QuarticPolynomialWithTwoZeroRootsWorks"
+        "Polynomial.QuarticPolynomialWorks"
+      ];
+    in
+    ''
+      export GTEST_FILTER="-${skippedTests}"
+    '';
+
+  passthru = {
+    tests.withTests = finalAttrs.finalPackage.overrideAttrs {
+      doCheck = true;
+    };
+
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "C++ library for modeling and solving large, complicated optimization problems";
     license = lib.licenses.bsd3;
     homepage = "http://ceres-solver.org";
+    downloadPage = "https://github.com/ceres-solver/ceres-solver";
+    teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [ giogadi ];
     platforms = lib.platforms.unix;
   };
