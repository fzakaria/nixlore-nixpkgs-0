From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 14.0.0 -> 15.0.0
Date: Sat, 07 Nov 2026 17:21:50 +0000
Message-ID: <584584.patch.0c3ac4da641d@nixpkgs.nixlore.dev>
In-Reply-To: <584584@nixpkgs.nixlore.dev>
References: <584584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584584/commits/0c3ac4da641d0f4521ee33f6a79d1ee350f171c8
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/flameshot-org/flameshot/releases/tag/v15.0.0
Diff: https://github.com/flameshot-org/flameshot/compare/v14.0.0...v15.0.0
---
 pkgs/by-name/fl/flameshot/load-missing-deps.patch | 14 +++++++-------
 pkgs/by-name/fl/flameshot/package.nix             |  4 ++--
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/load-missing-deps.patch b/pkgs/by-name/fl/flameshot/load-missing-deps.patch
index ccd4efc29a3d..1f0605f2e50c 100644
--- a/pkgs/by-name/fl/flameshot/load-missing-deps.patch
+++ b/pkgs/by-name/fl/flameshot/load-missing-deps.patch
@@ -1,10 +1,11 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4dd2fc36..9db6eeb1 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -35,27 +35,7 @@
- #Needed due to linker error with QtColorWidget
- set(CMAKE_POSITION_INDEPENDENT_CODE ON)
+@@ -35,26 +35,7 @@ if(MSVC)
+   add_link_options(/GUARD:CF)
+ endif()
  
--
 -# Dependency can be fetched via flatpak builder
 -if(EXISTS "${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets/CMakeLists.txt")
 -  add_subdirectory("${CMAKE_SOURCE_DIR}/external/Qt-Color-Widgets" EXCLUDE_FROM_ALL)
@@ -29,8 +30,7 @@
  
  # This can be read from ${PROJECT_NAME} after project() is called
  if(APPLE)
-@@ -124,12 +104,7 @@
- # ToDo: Check if this is used anywhere
+@@ -147,12 +128,7 @@ include(cmake/StaticAnalyzers.cmake)
  option(BUILD_STATIC_LIBS ON)
  
  if(WIN32 OR APPLE)
@@ -43,4 +43,4 @@
 +  find_package(QHotKey REQUIRED)
  endif()
  
- add_subdirectory(src)
\ No newline at end of file
+ add_subdirectory(src)
diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 054c8c93ea94..c66c8c44ff2b 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -19,13 +19,13 @@ assert stdenv.hostPlatform.isDarwin -> (!enableWlrSupport);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flameshot";
-  version = "14.0.0";
+  version = "15.0.0";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GnJ3nOJyyqQbCTMrTYhnQfEOXqCy0x3IapX/PsaZ3VI=";
+    hash = "sha256-5oaG8EW3QS8jX0V7YJHjMk5W4kaahm+SZ/Rl2xkLGbM=";
   };
 
   cmakeFlags = [
