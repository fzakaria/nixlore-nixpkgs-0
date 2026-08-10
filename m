From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comaps: 2026.06.05-11 -> 2026.08.07-3
Date: Mon, 10 Aug 2026 11:44:57 +0000
Message-ID: <551105.patch.d86d5a66f10c@nixpkgs.nixlore.dev>
In-Reply-To: <551105@nixpkgs.nixlore.dev>
References: <551105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551105/commits/d86d5a66f10c5943938ed078d4ce37077634a5f7
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comaps/fix-editor-tests.patch | 16 ---------
 pkgs/by-name/co/comaps/package.nix            | 35 +++++++++++--------
 .../co/comaps/use-vendored-protobuf.patch     |  4 +--
 3 files changed, 23 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/co/comaps/fix-editor-tests.patch

diff --git a/pkgs/by-name/co/comaps/fix-editor-tests.patch b/pkgs/by-name/co/comaps/fix-editor-tests.patch
deleted file mode 100644
index a7a1ca81ebd1..000000000000
--- a/pkgs/by-name/co/comaps/fix-editor-tests.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/libs/editor/CMakeLists.txt b/libs/editor/CMakeLists.txt
-index c96cf4c6..9fc2a210 100644
---- a/libs/editor/CMakeLists.txt
-+++ b/libs/editor/CMakeLists.txt
-@@ -35,6 +35,11 @@ set(SRC
-   yes_no_unknown.hpp
- )
-
-+if (NOT (SKIP_TOOLS AND SKIP_TESTS))
-+  # Used in both tests and some tools.
-+  add_subdirectory(editor_tests_support)
-+endif()
-+
- omim_add_library(${PROJECT_NAME} ${SRC})
-
- target_link_libraries(${PROJECT_NAME}
diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
index 22fe26b9fd90..c9f84ff47d06 100644
--- a/pkgs/by-name/co/comaps/package.nix
+++ b/pkgs/by-name/co/comaps/package.nix
@@ -14,6 +14,7 @@
   icu,
   imgui,
   jansson,
+  jq,
   libxcursor,
   libxinerama,
   libxrandr,
@@ -35,19 +36,20 @@ let
     hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
   };
 
-  # Update mapRev here based on v field near the top in https://codeberg.org/comaps/comaps/src/branch/main/data/countries.txt
-  mapRev = 260603;
+  # Update mapRev based on v field and mapSeries near the top in https://codeberg.org/comaps/comaps/src/branch/main/data/countries.txt
+  mapSeries = "2026.06.28";
+  mapRev = 260714;
 
   worldMap = fetchurl {
-    name = "World-${toString mapRev}.mwm";
-    url = "https://cdn-fi-1.comaps.app/maps/${toString mapRev}/World.mwm";
-    hash = "sha256-1cq2gDiqeybA7VxjuSUFnlLagdZipdWiuAy5QI1LdZE=";
+    name = "World-${mapSeries}-${toString mapRev}.mwm";
+    url = "https://mapgen-fi-1.comaps.app/maps/${mapSeries}/${toString mapRev}/World.mwm";
+    hash = "sha256-+EttNsix+9bB0/eOsPaxtZEfPDqQrj8qfZg2qDaLFVc=";
   };
 
   worldCoasts = fetchurl {
-    name = "WorldCoasts-${toString mapRev}.mwm";
-    url = "https://cdn-fi-1.comaps.app/maps/${toString mapRev}/WorldCoasts.mwm";
-    hash = "sha256-MLRUPEXvXW2GqYdlxfhS5ODRiiWya4i2U+mpXnqc6rY=";
+    name = "WorldCoasts-${mapSeries}-${toString mapRev}.mwm";
+    url = "https://mapgen-fi-1.comaps.app/maps/${mapSeries}/${toString mapRev}/WorldCoasts.mwm";
+    hash = "sha256-MsXFqnoyQQTTJR1f8ihiqzCYuuRAVbRpoXfPPkVFa1E=";
   };
 
   pythonEnv = python3.withPackages (
@@ -58,19 +60,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "comaps";
-  version = "2026.06.05-11";
+  version = "2026.08.07-3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "comaps";
     repo = "comaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W05fZT82H78TqlH4MFaIexX1LYhjATYL1E6e0WCYrBI=";
+    hash = "sha256-ft7VYIMdg8IOl4gfm7Zg5EQjli0YDGuepwP1X9w2Sos=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    ./use-vendored-protobuf.patch
-  ];
+  patches = [ ./use-vendored-protobuf.patch ];
 
   postPatch = ''
     patchShebangs 3party/boost/tools/build/src/engine/build.sh
@@ -89,6 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    jq
+    icu
     getopt
     which
     pkg-config
@@ -107,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
     gflags
     glm
-    icu
     imgui
     jansson
     libxcursor
@@ -131,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-I/build/source/3party/fast_double_parser/include"
     ];
     PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+    SKIP_PYTHON_VENV = 1;
   };
 
   postInstall = ''
@@ -149,6 +154,8 @@ stdenv.mkDerivation (finalAttrs: {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Community-led fork of Organic Maps";
     homepage = "https://comaps.app";
+    downloadPage = "https://comaps.app/download";
+    donationPage = "https://comaps.app/donate";
     changelog = "https://codeberg.org/comaps/comaps/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ryand56 ];
diff --git a/pkgs/by-name/co/comaps/use-vendored-protobuf.patch b/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
index 1746411d69e6..e9645fc7bbd3 100644
--- a/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
+++ b/pkgs/by-name/co/comaps/use-vendored-protobuf.patch
@@ -41,12 +41,12 @@ index 096d31389e..c6e4aabdeb 100644
 -
 -if(PROTOBUF_CHECK EQUAL 0)
 -    if(PROTOBUF_VERSION VERSION_LESS "3.20.0" OR PROTOBUF_VERSION VERSION_GREATER_EQUAL "4.0.0")
--        message(FATAL_ERROR "Python protobuf ${PROTOBUF_VERSION} found, but version (>=3.20, <4.0) is required")
+-        message(FATAL_ERROR "Python protobuf ${PROTOBUF_VERSION} found, but version (>=3.20, <4.0) is required. Run ./configure.sh to provision a local .venv with the correct version, or set SKIP_PYTHON_VENV=1 to manage protobuf via your system Python.")
 -    else()
 -        message(STATUS "Python protobuf ${PROTOBUF_VERSION} found (>=3.20, <4.0)")
 -    endif()
 -else()
--    message(FATAL_ERROR "Python protobuf not found. Install version (>=3.20, <4.0)")
+-    message(FATAL_ERROR "Python protobuf not found. Run ./configure.sh to provision a local .venv with the correct version (>=3.20, <4.0), or set SKIP_PYTHON_VENV=1 to manage protobuf via your system Python.")
 -endif()
 -
 -
