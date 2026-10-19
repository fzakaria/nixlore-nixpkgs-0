From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box2d: 3.1.1 -> 3.2.0
Date: Mon, 19 Oct 2026 07:29:43 +0000
Message-ID: <575869.patch.007ac1725e86@nixpkgs.nixlore.dev>
In-Reply-To: <575869@nixpkgs.nixlore.dev>
References: <575869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575869/commits/007ac1725e86404faa17d1020c95982f0be14f94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erincatto/box2d/compare/v3.1.1...v3.2.0

Changelog: https://github.com/erincatto/box2d/releases/tag/v3.2.0
---
 .../bo/box2d/cmake_dont_fetch_enkits.patch    | 16 -----
 .../cmake_use_system_glfw_and_imgui.patch     | 56 ----------------
 pkgs/by-name/bo/box2d/package.nix             | 64 +++----------------
 3 files changed, 8 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/bo/box2d/cmake_dont_fetch_enkits.patch
 delete mode 100644 pkgs/by-name/bo/box2d/cmake_use_system_glfw_and_imgui.patch

diff --git a/pkgs/by-name/bo/box2d/cmake_dont_fetch_enkits.patch b/pkgs/by-name/bo/box2d/cmake_dont_fetch_enkits.patch
deleted file mode 100644
index aa685fb71f14..000000000000
--- a/pkgs/by-name/bo/box2d/cmake_dont_fetch_enkits.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 8c1390e..791d3b7 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -83,10 +83,7 @@ if(PROJECT_IS_TOP_LEVEL)
- 		# Used in tests and samples
- 		FetchContent_Declare(
- 			enkits
--			GIT_REPOSITORY https://github.com/dougbinks/enkiTS.git
--			GIT_TAG master
--			GIT_SHALLOW TRUE
--			GIT_PROGRESS TRUE
-+			URL @enkits_src@
- 		)
- 		FetchContent_MakeAvailable(enkits)
- 	endif()
diff --git a/pkgs/by-name/bo/box2d/cmake_use_system_glfw_and_imgui.patch b/pkgs/by-name/bo/box2d/cmake_use_system_glfw_and_imgui.patch
deleted file mode 100644
index 8d0c0eeb4488..000000000000
--- a/pkgs/by-name/bo/box2d/cmake_use_system_glfw_and_imgui.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff --git a/samples/CMakeLists.txt b/samples/CMakeLists.txt
-index 46d5a23..7572b0b 100644
---- a/samples/CMakeLists.txt
-+++ b/samples/CMakeLists.txt
-@@ -17,49 +17,12 @@ set(GLFW_BUILD_EXAMPLES OFF CACHE BOOL "GLFW Examples")
- set(GLFW_BUILD_TESTS OFF CACHE BOOL "GLFW Tests")
- set(GLFW_INSTALL OFF CACHE BOOL "GLFW Install")
- 
--FetchContent_Declare(
--	glfw
--	GIT_REPOSITORY https://github.com/glfw/glfw.git
--	GIT_TAG 3.4
--	GIT_SHALLOW TRUE
--	GIT_PROGRESS TRUE
--)
--FetchContent_MakeAvailable(glfw)
-+find_package(glfw)
- 
- # imgui and glfw backend for GUI
- # https://gist.github.com/jeffamstutz/992723dfabac4e3ffff265eb71a24cd9
- # Modified to pin to a specific imgui release
--FetchContent_Populate(imgui
--	URL https://github.com/ocornut/imgui/archive/refs/tags/v1.91.3.zip
--	SOURCE_DIR ${CMAKE_SOURCE_DIR}/build/imgui
--)
--
--set(IMGUI_DIR ${CMAKE_SOURCE_DIR}/build/imgui)
--
--add_library(imgui STATIC
--	${IMGUI_DIR}/imconfig.h
--	${IMGUI_DIR}/imgui.h
--
--	${IMGUI_DIR}/imgui.cpp
--	${IMGUI_DIR}/imgui_draw.cpp
--	${IMGUI_DIR}/imgui_demo.cpp
--	${IMGUI_DIR}/imgui_tables.cpp
--	${IMGUI_DIR}/imgui_widgets.cpp
--
--	${IMGUI_DIR}/backends/imgui_impl_glfw.cpp
--	${IMGUI_DIR}/backends/imgui_impl_opengl3.cpp
--)
--
--target_link_libraries(imgui PUBLIC glfw glad)
--target_include_directories(imgui PUBLIC ${IMGUI_DIR} ${IMGUI_DIR}/backends)
--target_compile_definitions(imgui PUBLIC IMGUI_DISABLE_OBSOLETE_FUNCTIONS)
--# The sample app also uses stb_truetype and this keeps the symbols separate
--target_compile_definitions(imgui PRIVATE IMGUI_STB_NAMESPACE=imgui_stb)
--set_target_properties(imgui PROPERTIES
--	CXX_STANDARD 20
--    CXX_STANDARD_REQUIRED YES
--    CXX_EXTENSIONS NO
--)
-+find_package(imgui)
- 
- # jsmn for json
- set(JSMN_DIR ${CMAKE_SOURCE_DIR}/extern/jsmn)
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 7d3e5695043f..142a72606e46 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -3,23 +3,8 @@
   stdenv,
   fetchFromGitHub,
 
-  replaceVars,
-
   # nativeBuildInputs
   cmake,
-  pkg-config,
-
-  # buildInputs
-  glfw3,
-  imgui,
-  libGLU,
-  libx11,
-  libxcursor,
-  libxi,
-  libxinerama,
-  libxrandr,
-  libglut,
-  xorgproto,
 
   nix-update-script,
 }:
@@ -30,59 +15,26 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "box2d";
-  version = "3.1.1";
+  version = "3.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "erincatto";
     repo = "box2d";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IqQy9A8fWLG9H8ZPmOXeFZDaaks84miRuzXaFlNwm0g=";
+    hash = "sha256-q+7YbDq+BUQklfduc7+Nfgy6XeAWouehfm8Ct7e++os=";
   };
 
-  patches = [
-    # prevent CMake from trying to download some libraries from the internet
-    (replaceVars ./cmake_dont_fetch_enkits.patch {
-      enkits_src = fetchFromGitHub {
-        owner = "dougbinks";
-        repo = "enkiTS";
-        rev = "686d0ec31829e0d9e5edf9ceb68c40f9b9b20ea9";
-        hash = "sha256-CerLj/WY+J3mrMvv7dGmZltjAM9v5C/IY4X+Ph78HVs=";
-      };
-    })
-    ./cmake_use_system_glfw_and_imgui.patch
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isGNU [
-      # error: '*(float *)((char *)&localPointA + offsetof(b2Vec2, y))' may be used uninitialized
-      "-Wno-error=maybe-uninitialized"
-    ]
-  );
-
   nativeBuildInputs = [
     cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    glfw3
-    (imgui.override {
-      # GLFW backend is disabled by default on darwin but box2d imports it unconditionally
-      # https://github.com/erincatto/box2d/blob/v3.1.0/samples/main.cpp#L28
-      IMGUI_BUILD_GLFW_BINDING = true;
-    })
-    libGLU
-    libx11
-    libxcursor
-    libxi
-    libxinerama
-    libxrandr
-    libglut
-    xorgproto
   ];
 
   cmakeFlags = [
-    (cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    # Samples are not installed and would require fetching glfw, imgui, implot and nfd
+    (cmakeBool "BOX2D_SAMPLES" false)
+    (cmakeBool "BOX2D_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck =
