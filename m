From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx: 0.32.1 -> 0.32.3
Date: Thu, 08 Oct 2026 22:32:20 +0000
Message-ID: <571904.patch.be503a05f2d4@nixpkgs.nixlore.dev>
In-Reply-To: <571904@nixpkgs.nixlore.dev>
References: <571904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571904/commits/be503a05f2d4b3e30f4ee67f8dbb94aa47aefd3d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlx/default.nix            | 37 ++++++-------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 911ff6789118..b770454ed13d 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   nix,
   nix-update,
-  nanobind,
+  nanobind_3,
   perl,
   writeShellApplication,
 
@@ -20,7 +20,7 @@
   fmt,
   nlohmann_json,
   # linux-only
-  openblas,
+  openblasCompat,
 
   # tests
   callPackage,
@@ -42,7 +42,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
-  version = "0.32.1";
+  version = "0.32.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ml-explore";
     repo = "mlx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VstsaBOAvqHJhTNXczjFavG4l5VTJdJWT0VKuzmwIEA=";
+    hash = "sha256-n0n9yagsqchU5syoxuo1gWFZtoW3f75AQGX3VUT4cuQ=";
   };
 
   patches = [
@@ -82,7 +82,7 @@ buildPythonPackage (finalAttrs: {
       (lib.cmakeBool "MLX_BUILD_METAL" false)
       (lib.cmakeBool "USE_SYSTEM_FMT" true)
       (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind.src}")
+      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_NANOBIND" "${nanobind_3.src}")
       (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-I${lib.getDev nlohmann_json}/include/nlohmann")
     ];
   };
@@ -98,7 +98,8 @@ buildPythonPackage (finalAttrs: {
     nlohmann_json
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    openblas
+    # MLX passes 32-bit integers to LAPACK.
+    openblasCompat
   ];
 
   pythonImportsCheck = [ "mlx" ];
@@ -114,25 +115,11 @@ buildPythonPackage (finalAttrs: {
     "python/tests/"
   ];
 
-  disabledTests =
-    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-      # Segmentation fault
-      "test_lapack"
-      "test_multivariate_normal"
-      "test_orthogonal"
-      "test_vmap_inverse"
-      "test_vmap_svd"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # M1 Accelerate bug, to be fixed in macOS:
-      # https://github.com/ml-explore/mlx/issues/3200
-      # https://github.com/ml-explore/mlx/pull/3563#issuecomment-4784288696
-      "test_gather_qmm_sorted"
-    ];
-
-  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-    # Segmentation fault
-    "python/tests/test_linalg.py"
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # M1 Accelerate bug, to be fixed in macOS:
+    # https://github.com/ml-explore/mlx/issues/3200
+    # https://github.com/ml-explore/mlx/pull/3563#issuecomment-4784288696
+    "test_gather_qmm_sorted"
   ];
 
   # patchelf is only available on Linux and no patching is needed on darwin.
