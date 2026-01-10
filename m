From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnxruntime: remove unnecessary nvcc-gsl.patch
Date: Sat, 10 Jan 2026 22:26:26 +0000
Message-ID: <478840.patch.fb1d8dc060e3@nixpkgs.nixlore.dev>
In-Reply-To: <478840@nixpkgs.nixlore.dev>
References: <478840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478840/commits/fb1d8dc060e31be92b849e8c805acb38096f2a41
X-GitHub-Login: GaetanLepage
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
index bd9e9242239b..3e7b182813af 100644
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
