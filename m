From: "VERA LVX" <veralvx@veralvx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] piper-tts: move to python3Packages
Date: Thu, 01 Oct 2026 10:55:37 +0000
Message-ID: <568982.patch.64f392e55f51@nixpkgs.nixlore.dev>
In-Reply-To: <568982@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982/commits/64f392e55f51dc131ea5b66159df5f8ebe950fb3
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

piper is used as a library as well as an application (wyoming-piper
imports it, for example), so the expression moves to python-packages.nix
and the top-level attribute becomes toPythonApplication of it,
as the nixpkgs manual recommends.

Changes besides the move:

- the library only propagates upstream's install_requires; extras are
  exposed as optional-dependencies, and the top-level with* arguments
  keep their defaults and select from them
- the monotonic_align extension is always built
- meta.license follows upstream: GPL-3.0-or-later, plus Apache-2.0 for
  the g2pW-derived code and MIT for the bundled models
- use finalAttrs

Assisted-by: Claude (claude.ai), model Claude Opus 5.5
---
 .../pi/piper-tts/cmake-system-libs.patch      | 208 ------------------
 pkgs/by-name/pi/piper-tts/package.nix         | 154 +------------
 .../piper-tts/cmake-system-libs.patch         | 208 ++++++++++++++++++
 .../python-modules/piper-tts/default.nix      | 173 +++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 393 insertions(+), 352 deletions(-)
 delete mode 100644 pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
 create mode 100644 pkgs/development/python-modules/piper-tts/cmake-system-libs.patch
 create mode 100644 pkgs/development/python-modules/piper-tts/default.nix

diff --git a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch b/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
deleted file mode 100644
index 1ac95e44342d..000000000000
--- a/pkgs/by-name/pi/piper-tts/cmake-system-libs.patch
+++ /dev/null
@@ -1,208 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 04dd613..7374d25 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -4,94 +4,134 @@
- cmake_minimum_required(VERSION 3.26)
- project(piper LANGUAGES C CXX)
- 
-+set(UCD_STATIC_LIB "" CACHE FILEPATH "Path to libucd.a if built with system espeak-ng")
-+
- include(ExternalProject)
- 
- # scikit-build-core will forward Python_* variables
- find_package(Python COMPONENTS Development.Module Development.SABIModule REQUIRED)
- 
--# Install location for espeak-ng
--set(ESPEAKNG_BUILD_DIR ${CMAKE_BINARY_DIR}/espeak_ng)
--set(ESPEAKNG_INSTALL_DIR ${CMAKE_BINARY_DIR}/espeak_ng-install)
--
--if(WIN32)
--    # Special handling for Windows
--    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/espeak-ng.lib)
--    set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/ucd.lib)
--else()
--    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/libespeak-ng.a)
--    set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/libucd.a)
--endif()
--
--ExternalProject_Add(espeak_ng_external
--    GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
--    GIT_TAG 724808c  # 2026-Apr-06
--    PREFIX ${ESPEAKNG_BUILD_DIR}
--    CMAKE_ARGS
--        -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
--        -DBUILD_SHARED_LIBS:BOOL=OFF
--        -DCMAKE_POSITION_INDEPENDENT_CODE:BOOL=ON
--        -DUSE_ASYNC:BOOL=OFF
--        -DUSE_MBROLA:BOOL=OFF
--        -DUSE_LIBSONIC:BOOL=OFF
--        -DUSE_LIBPCAUDIO:BOOL=OFF
--        -DUSE_KLATT:BOOL=OFF
--        -DUSE_SPEECHPLAYER:BOOL=OFF
--        -DEXTRA_cmn:BOOL=ON
--        -DEXTRA_ru:BOOL=ON
--        # Need to explicitly add ucd include directory for CI
--        "-DCMAKE_C_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
--        "-DCMAKE_CXX_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
--    BUILD_BYPRODUCTS
--        ${ESPEAKNG_STATIC_LIB}
--        ${UCD_STATIC_LIB}
--    UPDATE_DISCONNECTED TRUE
--)
--
--include_directories(
--    ${ESPEAKNG_INSTALL_DIR}/include
--)
--
- # espeak bridge
- add_library(espeakbridge MODULE
-     src/piper/espeakbridge.c
- )
- 
--add_dependencies(espeakbridge espeak_ng_external)
--target_link_libraries(espeakbridge
--    ${ESPEAKNG_STATIC_LIB}
--    ${UCD_STATIC_LIB}
-+# scikit-build-core forwards this
-+target_link_libraries(espeakbridge PRIVATE
-     Python::SABIModule
- )
--target_include_directories(espeakbridge PRIVATE
--    ${ESPEAKNG_INSTALL_DIR}/include
--)
- 
--if(WIN32)
--    # Fix dll thunk issue (__imp_SYMBOL not found)
--    target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
-+# Try to find espeak-ng using pkg-config, if available
-+find_package(PkgConfig QUIET)
-+
-+if (PKG_CONFIG_FOUND)
-+    pkg_check_modules(ESPEAKNG QUIET espeak-ng)
-+endif()
-+
-+
-+if (ESPEAKNG_FOUND)
-+    message(STATUS "Found system espeak-ng via pkg-config")
-+
-+    target_include_directories(espeakbridge PRIVATE
-+        ${ESPEAKNG_INCLUDE_DIRS}
-+    )
-+    target_link_directories(espeakbridge PRIVATE
-+        ${ESPEAKNG_LIBRARY_DIRS}
-+    )
-+    target_link_libraries(espeakbridge PRIVATE
-+        ${ESPEAKNG_LIBRARIES}
-+        ${UCD_STATIC_LIB}
-+    )
- 
--    # Fix .dll suffix
-     set_target_properties(espeakbridge PROPERTIES
-         PREFIX ""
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
-     )
--endif()
- 
--install(TARGETS espeakbridge
--    LIBRARY DESTINATION .
--    RUNTIME DESTINATION .
--)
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
--# Copy espeak-ng-data
--set(DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
--set(DATA_DST ${CMAKE_CURRENT_SOURCE_DIR}/src/piper/espeak-ng-data)
-+    if(WIN32)
-+        # Fix dll thunk issue (__imp_SYMBOL not found)
-+        target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
- 
--add_custom_target(copy_espeak_ng_data ALL
--    COMMAND ${CMAKE_COMMAND} -E copy_directory ${DATA_SRC} ${DATA_DST}
--    DEPENDS espeak_ng_external
--    COMMENT "Copying espeak-ng-data after espeak-ng external project builds"
--)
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
-+    install(TARGETS espeakbridge
-+        LIBRARY DESTINATION .
-+        RUNTIME DESTINATION .
-+    )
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
-+endif()
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 1703466f35d2..35f410c413cf 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -1,13 +1,6 @@
 {
   lib,
   python3Packages,
-  fetchFromGitHub,
-
-  # build time
-  pkg-config,
-
-  # runtime
-  espeak-ng,
 
   # extras
   withAlignment ? true,
@@ -16,140 +9,13 @@
   withTrain ? true,
 }:
 
-let
-  # https://github.com/OHF-Voice/piper1-gpl/blob/v1.7.0/CMakeLists.txt#L33-L40
-  espeak-ng' = espeak-ng.override {
-    asyncSupport = false;
-    klattSupport = false;
-    mbrolaSupport = false;
-    pcaudiolibSupport = false;
-    sonicSupport = false;
-    speechPlayerSupport = false;
-  };
-in
-
-python3Packages.buildPythonApplication rec {
-  pname = "piper-tts";
-  version = "1.8.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "OHF-Voice";
-    repo = "piper1-gpl";
-    tag = "v${version}";
-    hash = "sha256-rlox5n+EWJf/464L/0rwjEmSEkxo2XQQhubq7cbLvL8=";
-  };
-
-  patches = [
-    # https://github.com/OHF-Voice/piper1-gpl/pull/17
-    ./cmake-system-libs.patch
-  ];
-
-  build-system =
-    with python3Packages;
-    [
-      cmake
-      ninja
-      scikit-build
-      setuptools
-    ]
-    ++ lib.optionals withTrain [
-      cython
-      distutils
-    ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  env.CMAKE_ARGS = toString [
-    (lib.cmakeFeature "UCD_STATIC_LIB" "${espeak-ng'.ucd-tools}/libucd.a")
-  ];
-
-  buildInputs = [
-    espeak-ng'
-  ];
-
-  postBuild = lib.optionalString withTrain ''
-    cythonize --inplace src/piper/train/vits/monotonic_align/core.pyx
-  '';
-
-  dependencies =
-    with python3Packages;
-    [
-      onnxruntime
-      pathvalidate
-    ]
-    ++ lib.optionals withAlignment optional-dependencies.alignment
-    ++ lib.optionals withHTTP optional-dependencies.http
-    ++ lib.optionals withJapanese optional-dependencies.ja
-    ++ lib.optionals withTrain optional-dependencies.train;
-
-  optional-dependencies = {
-    alignment = with python3Packages; [
-      onnx
-    ];
-    http = with python3Packages; [
-      flask
-    ];
-    ja = with python3Packages; [
-      pyopenjtalk-plus
-    ];
-    train =
-      with python3Packages;
-      [
-        jsonargparse
-        librosa
-        lightning
-        onnx
-        pysilero-vad
-        tensorboard
-        tensorboardx
-        torch
-      ]
-      ++ jsonargparse.optional-dependencies.signatures;
-    zh = with python3Packages; [
-      # g2pw # not packaged
-      transformers
-      sentence-stream
-      unicode-rbnf
-    ];
-  };
-
-  postInstall = ''
-    ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python3Packages.python.sitePackages}/piper/
-  ''
-  + lib.optionalString withTrain ''
-    train=$out/${python3Packages.python.sitePackages}/piper/train/vits
-    rm -v src/piper/train/vits/monotonic_align/{Makefile,setup.py,core.c,core.pyx}
-    cp -Rv src/piper/train/vits $train/
-  '';
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-  ];
-
-  disabledTests = [
-    # RuntimeError: cannot cache function '__o_fold': no locator available for file '/nix/store/byi2l9xb88xan6vf88xcx9vbklyvxha5-python3.14-librosa-1.0.0/lib/python3.14/site-packages/librosa/core/notation.py'
-    "test_training_phonemize_matches_inference_with_vowel_clusters"
-  ];
-
-  pythonImportsCheck = [
-    "piper"
-    "piper.tashkeel"
-    "piper.hebrew"
-    "piper.train"
-    "piper.train.vits"
-  ];
-
-  meta = {
-    changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${version}";
-    description = "Fast, local neural text to speech system";
-    homepage = "https://github.com/OHF-Voice/piper1-gpl";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ hexa ];
-    mainProgram = "piper";
-  };
-}
+python3Packages.toPythonApplication (
+  python3Packages.piper-tts.overridePythonAttrs (oldAttrs: {
+    dependencies =
+      oldAttrs.dependencies
+      ++ lib.optionals withAlignment oldAttrs.optional-dependencies.alignment
+      ++ lib.optionals withHTTP oldAttrs.optional-dependencies.http
+      ++ lib.optionals withJapanese oldAttrs.optional-dependencies.ja
+      ++ lib.optionals withTrain oldAttrs.optional-dependencies.train;
+  })
+)
diff --git a/pkgs/development/python-modules/piper-tts/cmake-system-libs.patch b/pkgs/development/python-modules/piper-tts/cmake-system-libs.patch
new file mode 100644
index 000000000000..1ac95e44342d
--- /dev/null
+++ b/pkgs/development/python-modules/piper-tts/cmake-system-libs.patch
@@ -0,0 +1,208 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 04dd613..7374d25 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -4,94 +4,134 @@
+ cmake_minimum_required(VERSION 3.26)
+ project(piper LANGUAGES C CXX)
+ 
++set(UCD_STATIC_LIB "" CACHE FILEPATH "Path to libucd.a if built with system espeak-ng")
++
+ include(ExternalProject)
+ 
+ # scikit-build-core will forward Python_* variables
+ find_package(Python COMPONENTS Development.Module Development.SABIModule REQUIRED)
+ 
+-# Install location for espeak-ng
+-set(ESPEAKNG_BUILD_DIR ${CMAKE_BINARY_DIR}/espeak_ng)
+-set(ESPEAKNG_INSTALL_DIR ${CMAKE_BINARY_DIR}/espeak_ng-install)
+-
+-if(WIN32)
+-    # Special handling for Windows
+-    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/espeak-ng.lib)
+-    set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/ucd.lib)
+-else()
+-    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/libespeak-ng.a)
+-    set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/libucd.a)
+-endif()
+-
+-ExternalProject_Add(espeak_ng_external
+-    GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
+-    GIT_TAG 724808c  # 2026-Apr-06
+-    PREFIX ${ESPEAKNG_BUILD_DIR}
+-    CMAKE_ARGS
+-        -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
+-        -DBUILD_SHARED_LIBS:BOOL=OFF
+-        -DCMAKE_POSITION_INDEPENDENT_CODE:BOOL=ON
+-        -DUSE_ASYNC:BOOL=OFF
+-        -DUSE_MBROLA:BOOL=OFF
+-        -DUSE_LIBSONIC:BOOL=OFF
+-        -DUSE_LIBPCAUDIO:BOOL=OFF
+-        -DUSE_KLATT:BOOL=OFF
+-        -DUSE_SPEECHPLAYER:BOOL=OFF
+-        -DEXTRA_cmn:BOOL=ON
+-        -DEXTRA_ru:BOOL=ON
+-        # Need to explicitly add ucd include directory for CI
+-        "-DCMAKE_C_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
+-        "-DCMAKE_CXX_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
+-    BUILD_BYPRODUCTS
+-        ${ESPEAKNG_STATIC_LIB}
+-        ${UCD_STATIC_LIB}
+-    UPDATE_DISCONNECTED TRUE
+-)
+-
+-include_directories(
+-    ${ESPEAKNG_INSTALL_DIR}/include
+-)
+-
+ # espeak bridge
+ add_library(espeakbridge MODULE
+     src/piper/espeakbridge.c
+ )
+ 
+-add_dependencies(espeakbridge espeak_ng_external)
+-target_link_libraries(espeakbridge
+-    ${ESPEAKNG_STATIC_LIB}
+-    ${UCD_STATIC_LIB}
++# scikit-build-core forwards this
++target_link_libraries(espeakbridge PRIVATE
+     Python::SABIModule
+ )
+-target_include_directories(espeakbridge PRIVATE
+-    ${ESPEAKNG_INSTALL_DIR}/include
+-)
+ 
+-if(WIN32)
+-    # Fix dll thunk issue (__imp_SYMBOL not found)
+-    target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
++# Try to find espeak-ng using pkg-config, if available
++find_package(PkgConfig QUIET)
++
++if (PKG_CONFIG_FOUND)
++    pkg_check_modules(ESPEAKNG QUIET espeak-ng)
++endif()
++
++
++if (ESPEAKNG_FOUND)
++    message(STATUS "Found system espeak-ng via pkg-config")
++
++    target_include_directories(espeakbridge PRIVATE
++        ${ESPEAKNG_INCLUDE_DIRS}
++    )
++    target_link_directories(espeakbridge PRIVATE
++        ${ESPEAKNG_LIBRARY_DIRS}
++    )
++    target_link_libraries(espeakbridge PRIVATE
++        ${ESPEAKNG_LIBRARIES}
++        ${UCD_STATIC_LIB}
++    )
+ 
+-    # Fix .dll suffix
+     set_target_properties(espeakbridge PROPERTIES
+         PREFIX ""
+-        SUFFIX ".pyd"
+     )
++
++    install(TARGETS espeakbridge
++        LIBRARY DESTINATION .
++        RUNTIME DESTINATION .
++    )
++
+ else()
+-    set_target_properties(espeakbridge PROPERTIES
+-        PREFIX ""
++
++    # Install location for espeak-ng
++    set(ESPEAKNG_BUILD_DIR ${CMAKE_BINARY_DIR}/espeak_ng)
++    set(ESPEAKNG_INSTALL_DIR ${CMAKE_BINARY_DIR}/espeak_ng-install)
++
++    if(WIN32)
++        # Special handling for Windows
++        set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/espeak-ng.lib)
++        set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/ucd.lib)
++    else()
++        set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/libespeak-ng.a)
++        set(UCD_STATIC_LIB ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools/libucd.a)
++    endif()
++
++    ExternalProject_Add(espeak_ng_external
++        GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
++        GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6  # 2025-Mar-22
++        PREFIX ${ESPEAKNG_BUILD_DIR}
++        CMAKE_ARGS
++            -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
++            -DBUILD_SHARED_LIBS:BOOL=OFF
++            -DCMAKE_POSITION_INDEPENDENT_CODE:BOOL=ON
++            -DUSE_ASYNC:BOOL=OFF
++            -DUSE_MBROLA:BOOL=OFF
++            -DUSE_LIBSONIC:BOOL=OFF
++            -DUSE_LIBPCAUDIO:BOOL=OFF
++            -DUSE_KLATT:BOOL=OFF
++            -DUSE_SPEECHPLAYER:BOOL=OFF
++            -DEXTRA_cmn:BOOL=ON
++            -DEXTRA_ru:BOOL=ON
++            # Need to explicitly add ucd include directory for CI
++            "-DCMAKE_C_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
++            "-DCMAKE_CXX_FLAGS=-D_FILE_OFFSET_BITS=64 -I${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external/src/ucd-tools/src/include"
++        BUILD_BYPRODUCTS
++            ${ESPEAKNG_STATIC_LIB}
++            ${UCD_STATIC_LIB}
++        UPDATE_DISCONNECTED TRUE
+     )
+-endif()
+ 
+-install(TARGETS espeakbridge
+-    LIBRARY DESTINATION .
+-    RUNTIME DESTINATION .
+-)
++    include_directories(
++        ${ESPEAKNG_INSTALL_DIR}/include
++    )
++
++    add_dependencies(espeakbridge espeak_ng_external)
++    target_link_libraries(espeakbridge PRIVATE
++        ${ESPEAKNG_STATIC_LIB}
++        ${UCD_STATIC_LIB}
++    )
++    target_include_directories(espeakbridge PRIVATE
++        ${ESPEAKNG_INSTALL_DIR}/include
++    )
+ 
+-# Copy espeak-ng-data
+-set(DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
+-set(DATA_DST ${CMAKE_CURRENT_SOURCE_DIR}/src/piper/espeak-ng-data)
++    if(WIN32)
++        # Fix dll thunk issue (__imp_SYMBOL not found)
++        target_compile_definitions(espeakbridge PRIVATE LIBESPEAK_NG_EXPORT)
+ 
+-add_custom_target(copy_espeak_ng_data ALL
+-    COMMAND ${CMAKE_COMMAND} -E copy_directory ${DATA_SRC} ${DATA_DST}
+-    DEPENDS espeak_ng_external
+-    COMMENT "Copying espeak-ng-data after espeak-ng external project builds"
+-)
++        # Fix .dll suffix
++        set_target_properties(espeakbridge PROPERTIES
++            PREFIX ""
++            SUFFIX ".pyd"
++        )
++    else()
++        set_target_properties(espeakbridge PROPERTIES
++            PREFIX ""
++        )
++    endif()
++
++    install(TARGETS espeakbridge
++        LIBRARY DESTINATION .
++        RUNTIME DESTINATION .
++    )
++
++    # Copy espeak-ng-data
++    set(DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
++    set(DATA_DST ${CMAKE_CURRENT_SOURCE_DIR}/src/piper/espeak-ng-data)
++
++    add_custom_target(copy_espeak_ng_data ALL
++        COMMAND ${CMAKE_COMMAND} -E copy_directory ${DATA_SRC} ${DATA_DST}
++        DEPENDS espeak_ng_external
++        COMMENT "Copying espeak-ng-data after espeak-ng external project builds"
++    )
++endif()
diff --git a/pkgs/development/python-modules/piper-tts/default.nix b/pkgs/development/python-modules/piper-tts/default.nix
new file mode 100644
index 000000000000..89231c04af64
--- /dev/null
+++ b/pkgs/development/python-modules/piper-tts/default.nix
@@ -0,0 +1,173 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  cmake,
+  cython,
+  distutils,
+  ninja,
+  scikit-build,
+  setuptools,
+
+  # nativeBuildInputs
+  pkg-config,
+
+  # buildInputs
+  espeak-ng,
+
+  # dependencies
+  onnxruntime,
+  pathvalidate,
+
+  # optional-dependencies
+  flask,
+  jsonargparse,
+  librosa,
+  lightning,
+  onnx,
+  pyopenjtalk-plus,
+  pysilero-vad,
+  sentence-stream,
+  tensorboard,
+  tensorboardx,
+  torch,
+  transformers,
+  unicode-rbnf,
+
+  # tests
+  pytestCheckHook,
+}:
+
+let
+  # https://github.com/OHF-Voice/piper1-gpl/blob/v1.7.0/CMakeLists.txt#L33-L40
+  espeak-ng' = espeak-ng.override {
+    asyncSupport = false;
+    klattSupport = false;
+    mbrolaSupport = false;
+    pcaudiolibSupport = false;
+    sonicSupport = false;
+    speechPlayerSupport = false;
+  };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "piper-tts";
+  version = "1.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OHF-Voice";
+    repo = "piper1-gpl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rlox5n+EWJf/464L/0rwjEmSEkxo2XQQhubq7cbLvL8=";
+  };
+
+  patches = [
+    # https://github.com/OHF-Voice/piper1-gpl/pull/17
+    ./cmake-system-libs.patch
+  ];
+
+  build-system = [
+    cmake
+    ninja
+    scikit-build
+    setuptools
+    # monotonic_align extension, used by the train extra
+    cython
+    distutils
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  env.CMAKE_ARGS = toString [
+    (lib.cmakeFeature "UCD_STATIC_LIB" "${espeak-ng'.ucd-tools}/libucd.a")
+  ];
+
+  buildInputs = [
+    espeak-ng'
+  ];
+
+  postBuild = ''
+    cythonize --inplace src/piper/train/vits/monotonic_align/core.pyx
+  '';
+
+  dependencies = [
+    onnxruntime
+    pathvalidate
+  ];
+
+  optional-dependencies = {
+    alignment = [
+      onnx
+    ];
+    http = [
+      flask
+    ];
+    ja = [
+      pyopenjtalk-plus
+    ];
+    train = [
+      jsonargparse
+      librosa
+      lightning
+      onnx
+      pysilero-vad
+      tensorboard
+      tensorboardx
+      torch
+    ]
+    ++ jsonargparse.optional-dependencies.signatures;
+    zh = [
+      # g2pw # not packaged
+      transformers
+      sentence-stream
+      unicode-rbnf
+    ];
+  };
+
+  postInstall = ''
+    ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python.sitePackages}/piper/
+    train=$out/${python.sitePackages}/piper/train/vits
+    rm -v src/piper/train/vits/monotonic_align/{Makefile,setup.py,core.c,core.pyx}
+    cp -Rv src/piper/train/vits $train/
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # RuntimeError: cannot cache function '__o_fold': no locator available for file '/nix/store/byi2l9xb88xan6vf88xcx9vbklyvxha5-python3.14-librosa-1.0.0/lib/python3.14/site-packages/librosa/core/notation.py'
+    "test_training_phonemize_matches_inference_with_vowel_clusters"
+  ];
+
+  pythonImportsCheck = [
+    "piper"
+    "piper.tashkeel"
+    "piper.hebrew"
+    "piper.train"
+    "piper.train.vits"
+  ];
+
+  meta = {
+    changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${finalAttrs.version}";
+    description = "Fast, local neural text to speech system";
+    homepage = "https://github.com/OHF-Voice/piper1-gpl";
+    license = with lib.licenses; [
+      gpl3Plus
+      # src/piper/g2pw_onnx.py, see licenses/LICENSE.g2pW-Apache-2.0
+      asl20
+      # bundled models in src/piper/{hebrew,tashkeel}
+      mit
+    ];
+    maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "piper";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index febbc1d6d4a9..080efbeb4430 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13648,6 +13648,8 @@ self: super: with self; {
     piper-phonemize-native = pkgs.piper-phonemize;
   };
 
+  piper-tts = callPackage ../development/python-modules/piper-tts { };
+
   pipetools = callPackage ../development/python-modules/pipetools { };
 
   pipx = callPackage ../development/python-modules/pipx { };
