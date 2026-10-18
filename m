From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipwright: 9.3.0 -> 9.3.1
Date: Sun, 18 Oct 2026 22:51:42 +0000
Message-ID: <575775.patch.aecc05181375@nixpkgs.nixlore.dev>
In-Reply-To: <575775@nixpkgs.nixlore.dev>
References: <575775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575775/commits/aecc05181375bd7cc5c9c43a39787ba441660711
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/HarbourMasters/Shipwright/releases/tag/9.3.1
---
 .../disable-downloading-stb_image.patch       | 39 +++++++++++++++++--
 pkgs/by-name/sh/shipwright/package.nix        |  4 +-
 2 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/disable-downloading-stb_image.patch b/pkgs/by-name/sh/shipwright/disable-downloading-stb_image.patch
index eade8db90a7b..a0f200866839 100644
--- a/pkgs/by-name/sh/shipwright/disable-downloading-stb_image.patch
+++ b/pkgs/by-name/sh/shipwright/disable-downloading-stb_image.patch
@@ -1,14 +1,47 @@
 Submodule libultraship contains modified content
 diff --git a/libultraship/cmake/dependencies/common.cmake b/libultraship/cmake/dependencies/common.cmake
-index 596158c..c62d7b2 100644
+index 7e5c4b6a..3ef7c121 100644
 --- a/libultraship/cmake/dependencies/common.cmake
 +++ b/libultraship/cmake/dependencies/common.cmake
-@@ -47,10 +47,6 @@ set(stormlib_optimizations_patch git apply ${CMAKE_CURRENT_SOURCE_DIR}/cmake/dep
+@@ -51,43 +51,6 @@ if(INCLUDE_MPQ_SUPPORT)
  endif()
  
  #=================== STB ===================
 -set(STB_DIR ${CMAKE_BINARY_DIR}/_deps/stb)
--file(DOWNLOAD "https://github.com/nothings/stb/raw/0bc88af4de5fb022db643c2d8e549a0927749354/stb_image.h" "${STB_DIR}/stb_image.h")
+-set(stb_url "https://github.com/nothings/stb/raw/0bc88af4de5fb022db643c2d8e549a0927749354/stb_image.h")
+-set(stb_expected_hash c54b15a689e6a1f32c75e2ec23afa442e3e0e37e894b73c1974d08679b20dd5c)
+-
+-# file(DOWNLOAD) does not report error pages or truncated bodies, so verify the hash and retry.
+-set(stb_verified FALSE)
+-if(EXISTS "${STB_DIR}/stb_image.h")
+-    file(SHA256 "${STB_DIR}/stb_image.h" stb_actual_hash)
+-    if(stb_actual_hash STREQUAL "${stb_expected_hash}")
+-        set(stb_verified TRUE)
+-    endif()
+-endif()
+-
+-foreach(stb_attempt RANGE 1 4)
+-    if(stb_verified)
+-        break()
+-    endif()
+-    if(stb_attempt GREATER 1)
+-        message(STATUS "Retrying stb_image.h download (attempt ${stb_attempt})")
+-        execute_process(COMMAND ${CMAKE_COMMAND} -E sleep 3)
+-    endif()
+-    file(DOWNLOAD "${stb_url}" "${STB_DIR}/stb_image.h" STATUS stb_status)
+-    file(SHA256 "${STB_DIR}/stb_image.h" stb_actual_hash)
+-    if(stb_actual_hash STREQUAL "${stb_expected_hash}")
+-        set(stb_verified TRUE)
+-    else()
+-        list(GET stb_status 1 stb_error)
+-        message(STATUS "stb_image.h download failed: ${stb_error}")
+-    endif()
+-endforeach()
+-
+-if(NOT stb_verified)
+-    message(FATAL_ERROR "Failed to download a valid stb_image.h from ${stb_url}")
+-endif()
+-
 -file(WRITE "${STB_DIR}/stb_impl.c" "#define STB_IMAGE_IMPLEMENTATION\n#include \"stb_image.h\"")
 -
  add_library(stb STATIC)
diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 0c1ad1ae49e5..f88af6cf3e42 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -125,12 +125,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shipwright";
-  version = "9.3.0";
+  version = "9.3.1";
   src = fetchFromGitHub {
     owner = "harbourmasters";
     repo = "shipwright";
     tag = finalAttrs.version;
-    hash = "sha256-QkPD1O79LS+xEsoIIn3eGzL8bRbZ5ISdLvrm+8Za9q8=";
+    hash = "sha256-EW7zU/oS8DZdbuKfsZLkDjiO9b+z70oSAsH4vvjJ0DU=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
