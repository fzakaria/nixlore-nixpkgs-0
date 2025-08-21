From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flameshot: 13.0.1 -> 13.1.0
Date: Thu, 21 Aug 2025 12:09:00 +0000
Message-ID: <435558.patch.ff63eca99742@nixpkgs.nixlore.dev>
In-Reply-To: <435558@nixpkgs.nixlore.dev>
References: <435558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435558/commits/ff63eca997423e6fc29c72912c4a06bdbbb7f5f8
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flameshot/load-missing-deps.patch      | 41 ++++++++-----------
 pkgs/by-name/fl/flameshot/macos-build.patch   | 23 ++++-------
 pkgs/by-name/fl/flameshot/package.nix         |  5 ++-
 3 files changed, 28 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/load-missing-deps.patch b/pkgs/by-name/fl/flameshot/load-missing-deps.patch
index 0d97e252a007..848f5cdaeebe 100644
--- a/pkgs/by-name/fl/flameshot/load-missing-deps.patch
+++ b/pkgs/by-name/fl/flameshot/load-missing-deps.patch
@@ -1,9 +1,15 @@
---- a/CMakeLists.txt	2025-08-15 11:37:20
-+++ b/CMakeLists.txt	2025-08-15 11:40:06
-@@ -29,21 +29,7 @@
- if(EXISTS "${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets/CMakeLists.txt")
-     add_subdirectory("${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets" EXCLUDE_FROM_ALL)
- else()
+--- a/CMakeLists.txt	2025-08-21 13:12:55
++++ b/CMakeLists.txt	2025-08-21 13:16:26
+@@ -24,28 +24,8 @@
+ #Needed due to linker error with QtColorWidget
+ set(CMAKE_POSITION_INDEPENDENT_CODE ON)
+ 
++find_package(QtColorWidgets REQUIRED)
+ 
+-# Dependency can be fetched via flatpak builder
+-if(EXISTS "${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets/CMakeLists.txt")
+-    add_subdirectory("${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets" EXCLUDE_FROM_ALL)
+-else()
 -    FetchContent_Declare(
 -        qtColorWidgets
 -        GIT_REPOSITORY https://gitlab.com/mattbas/Qt-Color-Widgets.git
@@ -19,25 +25,12 @@
 -  else()
 -      FetchContent_MakeAvailable(qtColorWidgets)
 -  endif()
-+    find_package(QtColorWidgets REQUIRED)
- endif()
- 
+-endif()
+-
  # This can be read from ${PROJECT_NAME} after project() is called
-@@ -115,12 +101,7 @@
-   if(EXISTS "${CMAKE_SOURCE_DIR}/external/KDSingleApplication/CMakeLists.txt")
-     add_subdirectory("${CMAKE_SOURCE_DIR}/external/KDSingleApplication")
-   else()
--    FetchContent_Declare(
--        kdsingleApplication
--        GIT_REPOSITORY https://github.com/KDAB/KDSingleApplication.git
--        GIT_TAG v1.2.0
--    )
--    FetchContent_MakeAvailable(KDSingleApplication)
-+    find_package(KDSingleApplication-qt6 REQUIRED)
-   endif()
- endif()
- 
-@@ -128,12 +109,7 @@
+ if (APPLE)
+   set(CMAKE_OSX_DEPLOYMENT_TARGET "10.15" CACHE STRING "Minimum OS X deployment version")
+@@ -133,12 +113,7 @@
  option(BUILD_STATIC_LIBS ON)
  
  if (APPLE)
diff --git a/pkgs/by-name/fl/flameshot/macos-build.patch b/pkgs/by-name/fl/flameshot/macos-build.patch
index 3c18ac8e0eef..5d5691dfff63 100644
--- a/pkgs/by-name/fl/flameshot/macos-build.patch
+++ b/pkgs/by-name/fl/flameshot/macos-build.patch
@@ -1,18 +1,11 @@
---- a/src/CMakeLists.txt	2025-08-12 16:34:27
-+++ b/src/CMakeLists.txt	2025-08-15 11:45:56
-@@ -220,7 +220,7 @@
- 
-   target_link_libraries(
-           flameshot
--          kdsingleapplication
-+          kdsingleapplication-qt6
-   )
- endif()
- 
-@@ -447,64 +447,3 @@
+--- a/src/CMakeLists.txt	2025-08-21 13:12:55
++++ b/src/CMakeLists.txt	2025-08-21 13:18:55
+@@ -449,66 +449,4 @@
+     else ()
+         message(WARNING "Unable to find executable windeployqt.")
      endif ()
- endif ()
- 
+-endif ()
+-
 -# macdeployqt
 -if (APPLE)
 -# Code signing settings - optional, set to empty string to skip signing
@@ -73,4 +66,4 @@
 -   endif()
 -
 -
--endif ()
+ endif ()
diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 5419f6cb8a65..3f71fa56f40d 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -18,17 +18,18 @@ assert stdenv.hostPlatform.isDarwin -> (!enableWlrSupport);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flameshot";
-  version = "13.0.1";
+  version = "13.1.0";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zo+rhvpwhcYqgn8PZ0b48sCb/YWqGSormFnY6pbY8Qc=";
+    hash = "sha256-Wg0jc1AqgetaESmTyhzAHx3zal/5DMDum7fzhClqeck=";
   };
 
   cmakeFlags = [
     "-DCMAKE_CXX_FLAGS=-I${kdsingleapplication}/include/kdsingleapplication-qt6"
+    (lib.cmakeBool "USE_BUNDLED_KDSINGLEAPPLICATION" false)
     (lib.cmakeBool "DISABLE_UPDATE_CHECKER" true)
     (lib.cmakeBool "USE_MONOCHROME_ICON" enableMonochromeIcon)
   ]
