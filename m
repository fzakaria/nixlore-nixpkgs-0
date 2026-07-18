From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] piper-tts: 1.4.2 -> 1.6.0 and small improvements
Date: Sat, 18 Jul 2026 22:06:10 +0000
Message-ID: <543342.patch.c61428fde12e@nixpkgs.nixlore.dev>
In-Reply-To: <543342@nixpkgs.nixlore.dev>
References: <543342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543342/commits/c61428fde12ed06342f2070a1b049e6b23acae0c
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 .../pi/piper-tts/add-version-flag.patch       |  30 +++++
 .../pi/piper-tts/cmake-system-libs.patch      | 107 +++---------------
 pkgs/by-name/pi/piper-tts/package.nix         |  47 ++++++--
 3 files changed, 81 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/pi/piper-tts/add-version-flag.patch

diff --git a/pkgs/by-name/pi/piper-tts/add-version-flag.patch b/pkgs/by-name/pi/piper-tts/add-version-flag.patch
new file mode 100644
index 000000000000..70fd0410248c
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/add-version-flag.patch
@@ -0,0 +1,30 @@
+diff --git a/src/piper/__main__.py b/src/piper/__main__.py
+index f825570..8f0e382 100644
+--- a/src/piper/__main__.py
++++ b/src/piper/__main__.py
+@@ -9,6 +9,7 @@ import time
+ import wave
+ from collections.abc import Iterable
+ from pathlib import Path
++from importlib.metadata import version
+ 
+ from pathvalidate import sanitize_filename
+ 
+@@ -22,6 +23,9 @@ _LOGGER = logging.getLogger(_FILE.stem)
+ def main() -> None:
+     """Run piper text-to-speech engine."""
+     parser = argparse.ArgumentParser()
++    parser.add_argument(
++        "-V", "--version", action="version", version=f"%(prog)s {version('piper-tts')}"
++    )
+     parser.add_argument("-m", "--model", required=True, help="Path to Onnx model file")
+     parser.add_argument("-c", "--config", help="Path to model config file")
+     parser.add_argument(
+@@ -99,6 +103,7 @@ def main() -> None:
+     parser.add_argument(
+         "--debug", action="store_true", help="Print DEBUG messages to console"
+     )
++    #
+     args, unknown_args = parser.parse_known_args()
+     logging.basicConfig(level=logging.DEBUG if args.debug else logging.INFO)
+     _LOGGER.debug(args)
diff --git a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
index f891b36ce183..c8ffb55c39bb 100644
--- a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
+++ b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 04dd613..7374d25 100644
+index fac0d4c..1af1d24 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -4,94 +4,134 @@
+@@ -4,94 +4,50 @@
  cmake_minimum_required(VERSION 3.26)
  project(piper LANGUAGES C CXX)
  
@@ -28,7 +28,7 @@ index 04dd613..7374d25 100644
 -
 -ExternalProject_Add(espeak_ng_external
 -    GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
--    GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6  # 2025-Mar-22
+-    GIT_TAG 724808c  # 2026-Apr-06
 -    PREFIX ${ESPEAKNG_BUILD_DIR}
 -    CMAKE_ARGS
 -        -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
@@ -64,7 +64,6 @@ index 04dd613..7374d25 100644
 -target_link_libraries(espeakbridge
 -    ${ESPEAKNG_STATIC_LIB}
 -    ${UCD_STATIC_LIB}
-+# scikit-build-core forwards this
 +target_link_libraries(espeakbridge PRIVATE
      Python::SABIModule
  )
@@ -75,6 +74,11 @@ index 04dd613..7374d25 100644
 -if(WIN32)
 -    # Fix dll thunk issue (__imp_SYMBOL not found)
 -    target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
+ 
+-    # Fix .dll suffix
+-    set_target_properties(espeakbridge PROPERTIES
+-        PREFIX ""
+-        SUFFIX ".pyd"
 +# Try to find espeak-ng using pkg-config, if available
 +find_package(PkgConfig QUIET)
 +
@@ -82,13 +86,13 @@ index 04dd613..7374d25 100644
 +    pkg_check_modules(ESPEAKNG QUIET espeak-ng)
 +endif()
 +
-+
 +if (ESPEAKNG_FOUND)
 +    message(STATUS "Found system espeak-ng via pkg-config")
 +
 +    target_include_directories(espeakbridge PRIVATE
 +        ${ESPEAKNG_INCLUDE_DIRS}
-+    )
+     )
+-else()
 +    target_link_directories(espeakbridge PRIVATE
 +        ${ESPEAKNG_LIBRARY_DIRS}
 +    )
@@ -96,58 +100,9 @@ index 04dd613..7374d25 100644
 +        ${ESPEAKNG_LIBRARIES}
 +        ${UCD_STATIC_LIB}
 +    )
- 
--    # Fix .dll suffix
++
      set_target_properties(espeakbridge PROPERTIES
          PREFIX ""
--        SUFFIX ".pyd"
-     )
-+
-+    install(TARGETS espeakbridge
-+        LIBRARY DESTINATION .
-+        RUNTIME DESTINATION .
-+    )
-+
- else()
--    set_target_properties(espeakbridge PROPERTIES
--        PREFIX ""
-+
-+    # Install location for espeak-ng
-+    set(ESPEAKNG_BUILD_DIR ${CMAKE_BINARY_DIR}/espeak_ng)
-+    set(ESPEAKNG_INSTALL_DIR ${CMAKE_BINARY_DIR}/espeak_ng-install)
-+
-+    if(WIN32)
-+        # Special handling for Windows
-+        set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/espeak-ng.lib)
-+        set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/ucd.lib)
-+    else()
-+        set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/libespeak-ng.a)
-+        set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/libucd.a)
-+    endif()
-+
-+    ExternalProject_Add(espeak_ng_external
-+        GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
-+        GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6  # 2025-Mar-22
-+        PREFIX ${ESPEAKNG_BUILD_DIR}
-+        CMAKE_ARGS
-+            -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
-+            -DBUILD_SHARED_LIBS:BOOL=OFF
-+            -DCMAKE_POSITION_INDEPENDENT_CODE:BOOL=ON
-+            -DUSE_ASYNC:BOOL=OFF
-+            -DUSE_MBROLA:BOOL=OFF
-+            -DUSE_LIBSONIC:BOOL=OFF
-+            -DUSE_LIBPCAUDIO:BOOL=OFF
-+            -DUSE_KLATT:BOOL=OFF
-+            -DUSE_SPEECHPLAYER:BOOL=OFF
-+            -DEXTRA_cmn:BOOL=ON
-+            -DEXTRA_ru:BOOL=ON
-+            # Need to explicitly add ucd include directory for CI
-+            "-DCMAKE_C_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
-+            "-DCMAKE_CXX_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
-+        BUILD_BYPRODUCTS
-+            ${ESPEAKNG_STATIC_LIB}
-+            ${UCD_STATIC_LIB}
-+        UPDATE_DISCONNECTED TRUE
      )
 -endif()
  
@@ -155,54 +110,18 @@ index 04dd613..7374d25 100644
 -    LIBRARY DESTINATION .
 -    RUNTIME DESTINATION .
 -)
-+    include_directories(
-+        ${ESPEAKNG_INSTALL_DIR}/include
-+    )
-+
-+    add_dependencies(espeakbridge espeak_ng_external)
-+    target_link_libraries(espeakbridge PRIVATE
-+        ${ESPEAKNG_STATIC_LIB}
-+        ${UCD_STATIC_LIB}
-+    )
-+    target_include_directories(espeakbridge PRIVATE
-+        ${ESPEAKNG_INSTALL_DIR}/include
-+    )
- 
+-
 -# Copy espeak-ng-data
 -set(DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
 -set(DATA_DST ${CMAKE_CURRENT_SOURCE_DIR}/src/piper/espeak-ng-data)
-+    if(WIN32)
-+        # Fix dll thunk issue (__imp_SYMBOL not found)
-+        target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
- 
+-
 -add_custom_target(copy_espeak_ng_data ALL
 -    COMMAND ${CMAKE_COMMAND} -E copy_directory ${DATA_SRC} ${DATA_DST}
 -    DEPENDS espeak_ng_external
 -    COMMENT "Copying espeak-ng-data after espeak-ng external project builds"
 -)
-+        # Fix .dll suffix
-+        set_target_properties(espeakbridge PROPERTIES
-+            PREFIX ""
-+            SUFFIX ".pyd"
-+        )
-+    else()
-+        set_target_properties(espeakbridge PROPERTIES
-+            PREFIX ""
-+        )
-+    endif()
-+
 +    install(TARGETS espeakbridge
 +        LIBRARY DESTINATION .
 +        RUNTIME DESTINATION .
 +    )
-+
-+    # Copy espeak-ng-data
-+    set(DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
-+    set(DATA_DST ${CMAKE_CURRENT_SOURCE_DIR}/src/piper/espeak-ng-data)
-+
-+    add_custom_target(copy_espeak_ng_data ALL
-+        COMMAND ${CMAKE_COMMAND} -E copy_directory ${DATA_SRC} ${DATA_DST}
-+        DEPENDS espeak_ng_external
-+        COMMENT "Copying espeak-ng-data after espeak-ng external project builds"
-+    )
 +endif()
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index ce1ab826fc62..332cf9e1cf3c 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -2,6 +2,8 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  testers,
+  nix-update-script,
 
   # build time
   pkg-config,
@@ -27,21 +29,28 @@ let
   };
 in
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "piper-tts";
-  version = "1.4.2";
+  version = "1.6.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "piper1-gpl";
-    tag = "v${version}";
-    hash = "sha256-FHO+1d1iJimc6KweY/O6lEvWqGCyUwnDrslEfkxYR7A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QY9/KDLtamGMbAp8FXvN8emreL8leXJiL0PbgOTNjCU=";
   };
 
   patches = [
     # https://github.com/OHF-Voice/piper1-gpl/pull/17
     ./cmake-system-libs.patch
+
+    # Add --version/-V flag; remove once merged upstream.
+    # https://github.com/OHF-Voice/piper1-gpl/pull/239
+    ./add-version-flag.patch
   ];
 
   build-system =
@@ -81,9 +90,9 @@ python3Packages.buildPythonApplication rec {
       onnxruntime
       pathvalidate
     ]
-    ++ lib.optionals withTrain optional-dependencies.train
-    ++ lib.optionals withHTTP optional-dependencies.http
-    ++ lib.optionals withAlignment optional-dependencies.alignment;
+    ++ lib.optionals withTrain finalAttrs.passthru.optional-dependencies.train
+    ++ lib.optionals withHTTP finalAttrs.passthru.optional-dependencies.http
+    ++ lib.optionals withAlignment finalAttrs.passthru.optional-dependencies.alignment;
 
   optional-dependencies = {
     train =
@@ -106,6 +115,17 @@ python3Packages.buildPythonApplication rec {
     ];
   };
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+  ];
+
+  checkPhase = ''
+    export NUMBA_CACHE_DIR=$(mktemp -d)/numba-cache
+    pytest tests
+  '';
+
   postInstall = ''
     ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python3Packages.python.sitePackages}/piper/
   ''
@@ -115,12 +135,21 @@ python3Packages.buildPythonApplication rec {
     cp -Rv src/piper/train/vits $train/
   '';
 
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
-    changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${version}";
+    changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${finalAttrs.version}";
     description = "Fast, local neural text to speech system";
     homepage = "https://github.com/OHF-Voice/piper1-gpl";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ hexa ];
     mainProgram = "piper";
   };
-}
+})
