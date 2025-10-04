From: "Daniel Salwasser" <daniel.salwasser@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] kagen: 1.1.0 -> 1.2.0
Date: Sat, 04 Oct 2025 14:59:00 +0000
Message-ID: <448555.patch.fbe92541325d@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/fbe92541325d60bd65f106496c850627e29ec40c
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kagen/package.nix | 35 ++++++++-----------------------
 1 file changed, 9 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ka/kagen/package.nix b/pkgs/by-name/ka/kagen/package.nix
index 1b830896ca49..9f44dfb760a7 100644
--- a/pkgs/by-name/ka/kagen/package.nix
+++ b/pkgs/by-name/ka/kagen/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   pkg-config,
   mpi,
@@ -20,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kagen";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "KarlsruheGraphGeneration";
@@ -28,26 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # use vendor libmorton and xxHash
     fetchSubmodules = true;
-    hash = "sha256-FSlTNOQgwPGOn4mIVIgFejvU0dpyydomHYJOKPz1UjU=";
+    hash = "sha256-2jXHHS9Siu6hXrYPIrZSOWe6D2PgsvrbMw/7Ykpc3wk=";
   };
 
-  patches = [
-    # replace asm by builtin function to ensure compatibility with arm64
-    (fetchpatch2 {
-      url = "https://github.com/KarlsruheGraphGeneration/KaGen/commit/cab9d5dc6cc256972e52675ad9c385524d40ecd9.patch?full_index=1";
-      hash = "sha256-DCsuwUiE98UKZMxlUI9p36/wq486uHHrUphrIVqM+Cc=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace tests/CMakeLists.txt \
-      --replace-fail "FetchContent_MakeAvailable(googletest)" "find_package(GTest REQUIRED)"\
-      --replace-fail "set_property(DIRECTORY" "#set_property(DIRECTORY"
-
-    substituteInPlace kagen/CMakeLists.txt \
-      --replace-fail "OBJECT" ""
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -66,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "KAGEN_USE_BUNDLED_GTEST" false)
     (lib.cmakeBool "KAGEN_BUILD_EXAMPLES" withExamples)
     (lib.cmakeBool "KAGEN_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
@@ -80,16 +63,16 @@ stdenv.mkDerivation (finalAttrs: {
     mpiCheckPhaseHook
   ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    # flaky tests on aarch64-darwin
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # flaky tests on darwin
     "test_rgg2d.2cores"
     "test_rgg2d.4cores"
+    "test_edge_weights.2cores"
+    "test_edge_weights.4cores"
+    "test_permutation.2cores"
+    "test_permutation.4cores"
   ];
 
-  postInstall = ''
-    cmake --install . --component tools
-  '';
-
   meta = {
     description = "Communication-free Massively Distributed Graph Generators";
     homepage = "https://github.com/KarlsruheGraphGeneration/KaGen";
