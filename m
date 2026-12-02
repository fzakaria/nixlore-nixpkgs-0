From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] digikam: 9.1.0 -> 9.2.0
Date: Wed, 02 Dec 2026 14:10:03 +0000
Message-ID: <596617.patch.2a5a93ed190a@nixpkgs.nixlore.dev>
In-Reply-To: <596617@nixpkgs.nixlore.dev>
References: <596617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596617/commits/2a5a93ed190a2816384acebb89abbee1ebe81b49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://invent.kde.org/graphics/digikam/-/blob/v9.2.0/NEWS
(cherry picked from commit 5fe3a9a7862adc464d3dad015464e877f366285c)
---
 .../di/digikam/disable-tests-download.patch    | 16 ----------------
 pkgs/by-name/di/digikam/package.nix            | 18 ++++++++----------
 2 files changed, 8 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/di/digikam/disable-tests-download.patch

diff --git a/pkgs/by-name/di/digikam/disable-tests-download.patch b/pkgs/by-name/di/digikam/disable-tests-download.patch
deleted file mode 100644
index 0b6b04f656cc..000000000000
--- a/pkgs/by-name/di/digikam/disable-tests-download.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f0dbdd9aa5..368d481fd8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -237,11 +237,6 @@ if(BUILD_TESTING)
-     # For CI runners to run tests, the following custom target serves to perform the download automatically.
-     # If the directory "test-data" has already been created, the target becomes a "no-op".
-     #
--    add_custom_command(OUTPUT  ${CMAKE_SOURCE_DIR}/test-data
--                       COMMENT "Checkout unit-test data repository. Please wait..."
--                       COMMAND git
--                       ARGS    clone https://invent.kde.org/graphics/digikam-test-data.git ${CMAKE_SOURCE_DIR}/test-data
--    )
-     add_custom_target(test-data ALL DEPENDS ${CMAKE_SOURCE_DIR}/test-data)
- 
- endif()
diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index ea2d496900cc..0ca0ea89b8e9 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -36,6 +36,7 @@
   x265,
   libGLX,
   libGLU,
+  llama-cpp,
   cudaPackages,
   enableCuda ? config.cudaSupport,
 
@@ -63,20 +64,16 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "digikam";
-  version = "9.1.0";
+  version = "9.2.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "digikam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rrAqHSG7AsyG8DM0zYfyuGyu6jI/ZDmSYco91nhdmhQ=";
+    hash = "sha256-fTngfAOLJdI1RUXXRTsemxKzmScdydUIMlqi7IcLp9g=";
   };
 
-  patches = [
-    ./disable-tests-download.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -125,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     x265
     libGLX
     libGLU
+    llama-cpp
 
     kdePackages.qtbase
     kdePackages.qtnetworkauth
@@ -156,24 +154,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ kdePackages.qtdeclarative ];
 
-  postConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    ln -s ${testData} $cmakeDir/test-data
+  preConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    ln -s ${testData} ./test-data
   '';
 
   postPatch = ''
     substituteInPlace \
       core/dplugins/bqm/custom/userscript/userscript.cpp \
-      core/utilities/import/backend/cameracontroller.cpp \
+      core/utilities/import/backend/cameracontroller_execute.cpp \
       --replace-fail '"/bin/bash"' ${lib.escapeShellArg "\"${runtimeShell}\""}
   '';
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_WITH_QT6" true)
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "ENABLE_KFILEMETADATASUPPORT" true)
     #(lib.cmakeBool "ENABLE_AKONADICONTACTSUPPORT" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER" true)
     (lib.cmakeBool "ENABLE_APPSTYLES" true)
+    (lib.cmakeBool "ENABLE_NLSEARCH_LLAMACPP" true)
   ]
   ++ lib.optionals enableCuda [
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" cudaPackages.cuda_nvcc.outPath)
