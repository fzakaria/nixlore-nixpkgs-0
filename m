From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] onnxruntime: remove unnecessary nvcc-gsl.patch
Date: Sun, 11 Jan 2026 23:15:56 +0000
Message-ID: <479179.patch.b3dc07d1a2df@nixpkgs.nixlore.dev>
In-Reply-To: <479179@nixpkgs.nixlore.dev>
References: <479179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479179/commits/b3dc07d1a2df1b72ad8d2d0ba1653bf4ad191f26
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/nvcc-gsl.patch | 20 --------------------
 pkgs/by-name/on/onnxruntime/package.nix    |  5 -----
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/by-name/on/onnxruntime/nvcc-gsl.patch

diff --git a/pkgs/by-name/on/onnxruntime/nvcc-gsl.patch b/pkgs/by-name/on/onnxruntime/nvcc-gsl.patch
deleted file mode 100644
index 11127d93e1ce..000000000000
--- a/pkgs/by-name/on/onnxruntime/nvcc-gsl.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/cmake/external/onnxruntime_external_deps.cmake b/cmake/external/onnxruntime_external_deps.cmake
-index ebf20ab21b..2aa5d9e908 100644
---- a/cmake/external/onnxruntime_external_deps.cmake
-+++ b/cmake/external/onnxruntime_external_deps.cmake
-@@ -403,15 +403,6 @@ if (CPUINFO_SUPPORTED)
- endif()
- 
- if(onnxruntime_USE_CUDA)
--  onnxruntime_fetchcontent_declare(
--    GSL
--    URL ${DEP_URL_microsoft_gsl}
--    URL_HASH SHA1=${DEP_SHA1_microsoft_gsl}
--    PATCH_COMMAND ${Patch_EXECUTABLE} --binary --ignore-whitespace -p1 < ${PROJECT_SOURCE_DIR}/patches/gsl/1064.patch
--    EXCLUDE_FROM_ALL
--    FIND_PACKAGE_ARGS 4.0 NAMES Microsoft.GSL
--  )
--else()
-   onnxruntime_fetchcontent_declare(
-     GSL
-     URL ${DEP_URL_microsoft_gsl}
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index f376bd903847..7e3caa65386e 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -103,11 +103,6 @@ effectiveStdenv.mkDerivation rec {
     # https://github.com/microsoft/onnxruntime/pull/15661
     # https://github.com/microsoft/onnxruntime/pull/20509
     ./cpuinfo-logging.patch
-  ]
-  ++ lib.optionals cudaSupport [
-    # We apply the referenced 1064.patch ourselves to our nix dependency.
-    #  FIND_PACKAGE_ARGS for CUDA was added in https://github.com/microsoft/onnxruntime/commit/87744e5 so it might be possible to delete this patch after upgrading to 1.17.0
-    ./nvcc-gsl.patch
   ];
 
   nativeBuildInputs = [
