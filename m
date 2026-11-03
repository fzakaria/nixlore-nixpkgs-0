From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slade: 3.2.12 -> 3.3.0
Date: Tue, 03 Nov 2026 13:52:19 +0000
Message-ID: <582692.patch.3f7cb6dac38c@nixpkgs.nixlore.dev>
In-Reply-To: <582692@nixpkgs.nixlore.dev>
References: <582692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582692/commits/3f7cb6dac38cf0f0f49f39602dd4fe4662c0222e
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade/package.nix             | 26 ++++--
 .../sl/slade/remove-fetchcontent.patch        | 86 +++++++++++++++++++
 2 files changed, 106 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/sl/slade/remove-fetchcontent.patch

diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index da8abf665cc8..5b656dc8daa4 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   which,
   zip,
-  wxwidgets_3_2,
+  wxwidgets_3_3,
   gtk3,
   sfml_2,
   fluidsynth,
@@ -17,6 +17,12 @@
   mpg123,
   wrapGAppsHook3,
   libwebp,
+  glm,
+  libxmp,
+  libarchive,
+  cpptrace,
+  nlohmann_json,
+  md4c,
 }:
 
 let
@@ -25,15 +31,17 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slade";
-  version = "3.2.12";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
     tag = finalAttrs.version;
-    hash = "sha256-HSfK4vBGoRlljJ7JEJLjzSLmevIqllTwJ6z8bXPUp0w=";
+    hash = "sha256-keh3dkgUovNwMyQRJvrMN2iZSBGrwKSsdeNbxaZQiE8=";
   };
 
+  patches = [ ./remove-fetchcontent.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -43,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wxwidgets_3_2
+    wxwidgets_3_3
     gtk3
     sfml_2
     fluidsynth
@@ -53,11 +61,17 @@ stdenv.mkDerivation (finalAttrs: {
     lua
     mpg123
     libwebp
+    glm
+    libxmp
+    libarchive
+    cpptrace
+    nlohmann_json
+    md4c
   ];
 
   cmakeFlags = [
-    "-DwxWidgets_LIBRARIES=${wxwidgets_3_2}/lib"
-    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"))
+    "-DwxWidgets_LIBRARIES=${wxwidgets_3_3}/lib"
+    (lib.cmakeFeature "CL_WX_CONFIG" (lib.getExe' (lib.getDev wxwidgets_3_3) "wx-config"))
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
diff --git a/pkgs/by-name/sl/slade/remove-fetchcontent.patch b/pkgs/by-name/sl/slade/remove-fetchcontent.patch
new file mode 100644
index 000000000000..c4b83b886f48
--- /dev/null
+++ b/pkgs/by-name/sl/slade/remove-fetchcontent.patch
@@ -0,0 +1,86 @@
+diff --git a/cmake/unix.cmake b/cmake/unix.cmake
+index 6fa7280f..d077cfeb 100644
+--- a/cmake/unix.cmake
++++ b/cmake/unix.cmake
+@@ -30,6 +30,7 @@ endif (CMAKE_INSTALL_PREFIX)
+ 
+ find_package(FluidSynth REQUIRED)
+ find_package(OpenGL REQUIRED)
++find_package(Lua REQUIRED)
+ find_package(MPG123 REQUIRED)
+ find_package(PNG REQUIRED)
+ find_package(glm REQUIRED)
+@@ -39,15 +40,11 @@ find_package(LibArchive REQUIRED)
+ 
+ # Cpptrace
+ include(FetchContent)
+-FetchContent_Declare(
+-	cpptrace
+-	GIT_REPOSITORY https://github.com/jeremy-rifkin/cpptrace.git
+-	GIT_TAG v1.0.4
+-)
+-FetchContent_MakeAvailable(cpptrace)
++find_package(cpptrace REQUIRED)
+ 
+ include_directories(
+ 	${FREETYPE_INCLUDE_DIRS}
++	${LUA_INCLUDE_DIR}
+ 	${MPG123_INCLUDE_DIR}
+ 	${WebP_INCLUDE_DIRS}
+ 	${FLUIDSYNTH_INCLUDE_DIR}
+@@ -105,6 +102,7 @@ target_link_libraries(slade
+ 	${SFML_LIBRARIES}
+ 	${FREETYPE_LIBRARIES}
+ 	${OPENGL_LIBRARIES}
++	${LUA_LIBRARIES}
+ 	${MPG123_LIBRARIES}
+ 	${FLUIDSYNTH_LIBRARIES}
+ 	glm::glm
+diff --git a/thirdparty/CMakeLists.txt b/thirdparty/CMakeLists.txt
+index 8dace7bb..7623facd 100644
+--- a/thirdparty/CMakeLists.txt
++++ b/thirdparty/CMakeLists.txt
+@@ -37,33 +37,14 @@ add_subdirectory(sqlitecpp)
+ 
+ # JSON (nlohmann)
+ include(FetchContent)
+-FetchContent_Declare(json
+-	URL https://github.com/nlohmann/json/releases/download/v3.12.0/json.tar.xz
+-	DOWNLOAD_EXTRACT_TIMESTAMP true
+-)
+-FetchContent_MakeAvailable(json)
+-
+-# Lua (via marovira/lua which provides the lua::lua target)
+-if (NOT NO_LUA)
+-	FetchContent_Declare(lua
+-		GIT_REPOSITORY https://github.com/marovira/lua.git
+-		GIT_TAG 5.5.1
+-	)
+-	FetchContent_MakeAvailable(lua)
+-endif ()
++find_package(nlohmann_json REQUIRED)
+ 
+ # md4c (for parsing Markdown to HTML)
+ set(BUILD_MD2HTML_EXECUTABLE OFF CACHE BOOL "" FORCE)
+ set(BUILD_SHARED_LIBS_SAVED ${BUILD_SHARED_LIBS})
+ set(BUILD_SHARED_LIBS OFF)
+-FetchContent_Declare(md4c
+-	URL https://github.com/mity/md4c/archive/refs/tags/v0.6.0.tar.gz
+-	DOWNLOAD_EXTRACT_TIMESTAMP true
+-)
+-FetchContent_MakeAvailable(md4c)
++find_package(md4c REQUIRED)
+ set(BUILD_SHARED_LIBS ${BUILD_SHARED_LIBS_SAVED})
+-target_include_directories(md4c INTERFACE $<BUILD_INTERFACE:${md4c_SOURCE_DIR}/src>)
+-target_include_directories(md4c-html INTERFACE $<BUILD_INTERFACE:${md4c_SOURCE_DIR}/src>)
+ 
+ add_library(external STATIC ${EXTERNAL_SOURCES})
+ target_link_libraries(external
+@@ -75,7 +56,4 @@ target_link_libraries(external
+ 	nlohmann_json::nlohmann_json
+ 	md4c-html
+ )
+-if (NOT NO_LUA)
+-	target_link_libraries(external lua::lua)
+-endif ()
+ set(EXTERNAL_LIBRARIES external PARENT_SCOPE)
