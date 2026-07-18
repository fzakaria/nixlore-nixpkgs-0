From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piper-tts: add libpiper with included tests
Date: Sat, 18 Jul 2026 22:06:11 +0000
Message-ID: <543342.patch.b51811a49e1d@nixpkgs.nixlore.dev>
In-Reply-To: <543342@nixpkgs.nixlore.dev>
References: <543342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543342/commits/b51811a49e1dbdfcd5fe149f3cd55b0f41587817
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 .../libpiper-cmake-system-libs.patch          | 180 ++++++++++++++++++
 .../pi/piper-tts/libpiper-cmake-test.patch    |  59 ++++++
 pkgs/by-name/pi/piper-tts/package.nix         |  59 +++++-
 3 files changed, 293 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/pi/piper-tts/libpiper-cmake-system-libs.patch
 create mode 100644 pkgs/by-name/pi/piper-tts/libpiper-cmake-test.patch

diff --git a/pkgs/by-name/pi/piper-tts/libpiper-cmake-system-libs.patch b/pkgs/by-name/pi/piper-tts/libpiper-cmake-system-libs.patch
new file mode 100644
index 000000000000..bccc0a9cc060
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/libpiper-cmake-system-libs.patch
@@ -0,0 +1,180 @@
+diff --git a/libpiper/CMakeLists.txt b/libpiper/CMakeLists.txt
+index 846a633..801dfbb 100644
+--- a/libpiper/CMakeLists.txt
++++ b/libpiper/CMakeLists.txt
+@@ -5,125 +5,19 @@ project(piper LANGUAGES C CXX)
+ set(CMAKE_CXX_STANDARD 17)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ 
+-include(ExternalProject)
+-
+-# Install location for espeak-ng
+-set(ESPEAKNG_BUILD_DIR ${CMAKE_BINARY_DIR}/espeak_ng)
+-set(ESPEAKNG_INSTALL_DIR ${CMAKE_BINARY_DIR}/espeak_ng-install)
+-
+-# ucd-tools is built (not installed) by espeak-ng, so we reference its static
+-# library directly from the build tree. Multi-config generators (e.g. Visual
+-# Studio) place the output in a per-config subdirectory whose name is only
+-# known at build time, so resolve it with a $<CONFIG> generator expression.
+-# Single-config generators (Unix Makefiles, Ninja) write directly into the
+-# build directory with no subdirectory.
+-get_property(IS_MULTI_CONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
+-if(IS_MULTI_CONFIG)
+-    set(UCD_CONFIG_SUBDIR "$<CONFIG>/")
+-else()
+-    set(UCD_CONFIG_SUBDIR "")
+-endif()
++# --- espeak-ng (system, via pkg-config) ---
++set(UCD_STATIC_LIB "" CACHE FILEPATH "Path to libucd.a")
+ 
+-set(UCD_TOOLS_DIR ${ESPEAKNG_BUILD_DIR}/src/espeak_ng_external-build/src/ucd-tools)
+-
+-if(CMAKE_CXX_COMPILER_ID STREQUAL "MSVC")
+-    # MSVC emits .lib files (espeak-ng is re-exported from piper.dll)
+-    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/espeak-ng.lib)
+-    set(UCD_STATIC_LIB ${UCD_TOOLS_DIR}/${UCD_CONFIG_SUBDIR}ucd.lib)
+-else()
+-    set(ESPEAKNG_STATIC_LIB ${ESPEAKNG_INSTALL_DIR}/lib/libespeak-ng.a)
+-    set(UCD_STATIC_LIB ${UCD_TOOLS_DIR}/${UCD_CONFIG_SUBDIR}libucd.a)
+-endif()
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(ESPEAKNG REQUIRED espeak-ng)
+ 
+-ExternalProject_Add(espeak_ng_external
+-    GIT_REPOSITORY https://github.com/espeak-ng/espeak-ng.git
+-    GIT_TAG 212928b394a96e8fd2096616bfd54e17845c48f6  # 2025-Mar-22
+-    PREFIX ${ESPEAKNG_BUILD_DIR}
+-    CMAKE_ARGS
+-        -DCMAKE_INSTALL_PREFIX=${ESPEAKNG_INSTALL_DIR}
+-        -DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}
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
++include_directories(${ESPEAKNG_INCLUDE_DIRS})
+ 
+-include_directories(
+-    ${ESPEAKNG_INSTALL_DIR}/include
+-)
++# --- onnxruntime (system) ---
++set(ONNXRUNTIME_DIR "" CACHE PATH "Path to onnxruntime install prefix")
+ 
+-# ---- onnxruntime ---
+-
+-# Look for onnxruntime files in <root>/lib
+-if(NOT DEFINED ONNXRUNTIME_DIR)
+-    if(NOT DEFINED ONNXRUNTIME_VERSION)
+-        set(ONNXRUNTIME_VERSION "1.22.0")
+-    endif()
+-
+-    if(WIN32)
+-        # Windows x86-64
+-        set(ONNXRUNTIME_PREFIX "onnxruntime-win-x64-${ONNXRUNTIME_VERSION}")
+-        set(ONNXRUNTIME_EXT "zip")
+-    elseif (APPLE)
+-        if(CMAKE_SYSTEM_PROCESSOR STREQUAL x86_64)
+-            # MacOS x86-64
+-            set(ONNXRUNTIME_PREFIX "onnxruntime-osx-x86_64-${ONNXRUNTIME_VERSION}")
+-        elseif(CMAKE_SYSTEM_PROCESSOR STREQUAL arm64)
+-            # MacOS Apple Silicon
+-            set(ONNXRUNTIME_PREFIX "onnxruntime-osx-arm64-${ONNXRUNTIME_VERSION}")
+-        else()
+-            message(FATAL_ERROR "Unsupported architecture for onnxruntime")
+-        endif()
+-
+-        set(ONNXRUNTIME_EXT "tgz")
+-    else()
+-        if(CMAKE_SYSTEM_PROCESSOR STREQUAL x86_64)
+-            # Linux x86-64
+-            set(ONNXRUNTIME_PREFIX "onnxruntime-linux-x64-${ONNXRUNTIME_VERSION}")
+-        elseif(CMAKE_SYSTEM_PROCESSOR STREQUAL aarch64)
+-            # Linux ARM 64-bit
+-            set(ONNXRUNTIME_PREFIX "onnxruntime-linux-aarch64-${ONNXRUNTIME_VERSION}")
+-        elseif(CMAKE_SYSTEM_PROCESSOR STREQUAL armv7l)
+-            # Linux ARM 32-bit
+-            set(ONNXRUNTIME_PREFIX "onnxruntime-linux-arm32-${ONNXRUNTIME_VERSION}")
+-            set(ONNXRUNTIME_URL "https://github.com/synesthesiam/prebuilt-apps/releases/download/v1.0/onnxruntime-linux-arm32-${ONNXRUNTIME_VERSION}.tgz")
+-        else()
+-            message(FATAL_ERROR "Unsupported architecture for onnxruntime")
+-        endif()
+-
+-        set(ONNXRUNTIME_EXT "tgz")
+-    endif()
+-
+-    if(NOT DEFINED ONNXRUNTIME_URL)
+-        set(ONNXRUNTIME_URL "https://github.com/microsoft/onnxruntime/releases/download/v${ONNXRUNTIME_VERSION}/${ONNXRUNTIME_PREFIX}.${ONNXRUNTIME_EXT}")
+-    endif()
+-
+-    set(ONNXRUNTIME_FILENAME "${ONNXRUNTIME_PREFIX}.${ONNXRUNTIME_EXT}")
+-    set(ONNXRUNTIME_DIR "${CMAKE_CURRENT_LIST_DIR}/lib/${ONNXRUNTIME_PREFIX}")
+-
+-    if(NOT EXISTS "${ONNXRUNTIME_DIR}")
+-        if(NOT EXISTS "download/${ONNXRUNTIME_FILENAME}")
+-            # Download onnxruntime release
+-            message("Downloading ${ONNXRUNTIME_URL}")
+-            file(DOWNLOAD "${ONNXRUNTIME_URL}" "download/${ONNXRUNTIME_FILENAME}")
+-        endif()
+-
+-        # Extract .zip or .tgz to a directory like lib/onnxruntime-linux-x64-1.22.0/
+-        file(ARCHIVE_EXTRACT INPUT "download/${ONNXRUNTIME_FILENAME}" DESTINATION "${CMAKE_CURRENT_LIST_DIR}/lib")
+-    endif()
++if(NOT ONNXRUNTIME_DIR)
++    message(FATAL_ERROR "ONNXRUNTIME_DIR must be set")
+ endif()
+ 
+ # ---- libpiper ---
+@@ -132,17 +26,16 @@ add_library(piper SHARED
+     ${CMAKE_CURRENT_SOURCE_DIR}/src/piper.cpp
+ )
+ 
+-add_dependencies(piper espeak_ng_external)
+ target_include_directories(piper PUBLIC
+-    ${ESPEAKNG_INSTALL_DIR}/include
+     ${ONNXRUNTIME_DIR}/include
+     ${CMAKE_CURRENT_SOURCE_DIR}/include
+ )
+ target_link_directories(piper PUBLIC
+     ${ONNXRUNTIME_DIR}/lib
++    ${ESPEAKNG_LIBRARY_DIRS}
+ )
+ target_link_libraries(piper
+-    ${ESPEAKNG_STATIC_LIB}
++    ${ESPEAKNG_LIBRARIES}
+     ${UCD_STATIC_LIB}
+     onnxruntime
+ )
+@@ -175,20 +68,6 @@ install(
+     DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
+ )
+ 
+-install(
+-    DIRECTORY ${ONNXRUNTIME_DIR}/lib/
+-    DESTINATION ${CMAKE_INSTALL_LIBDIR}
+-)
+-
+-# Copy espeak-ng-data
+-set(ESPEAKNG_DATA_SRC ${CMAKE_BINARY_DIR}/espeak_ng-install/share/espeak-ng-data)
+-set(ESPEAKNG_DATA_DST ${CMAKE_INSTALL_PREFIX}/espeak-ng-data)
+-
+-install(
+-    DIRECTORY ${ESPEAKNG_DATA_SRC}
+-    DESTINATION ${CMAKE_INSTALL_PREFIX}
+-)
+-
+ # ----------------
+ # Testing
+ # ----------------
diff --git a/pkgs/by-name/pi/piper-tts/libpiper-cmake-test.patch b/pkgs/by-name/pi/piper-tts/libpiper-cmake-test.patch
new file mode 100644
index 000000000000..e9dd6d914dd4
--- /dev/null
+++ b/pkgs/by-name/pi/piper-tts/libpiper-cmake-test.patch
@@ -0,0 +1,59 @@
+diff --git a/libpiper/tests/CMakeLists.txt b/libpiper/tests/CMakeLists.txt
+index 2f5a6b4..276ca57 100644
+--- a/libpiper/tests/CMakeLists.txt
++++ b/libpiper/tests/CMakeLists.txt
+@@ -1,23 +1,21 @@
+ cmake_minimum_required(VERSION 3.26)
+ 
+ message(STATUS "Building piper tests")
+-include(FetchContent)
+-FetchContent_Declare(
+-    googletest
+-    GIT_REPOSITORY https://github.com/google/googletest.git
+-    GIT_TAG v1.17.0
+-)
+-
+-# For Windows: Prevent overriding the parent project's compiler/linker settings
+-set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
+-FetchContent_MakeAvailable(googletest)
+ 
+ enable_testing()
+ 
+-include(DownloadModel.cmake)
++find_package(GTest CONFIG QUIET)
+ 
+-download_piper_model(VOICE "en/en_US/lessac/medium/en_US-lessac-medium"
+-                     OUTPUT_DIR EN_MODEL_DIR)
++if(NOT GTest_FOUND)
++    message(FATAL_ERROR "No system GTest")
++endif()
++
++if(PIPER_TEST_MODEL_DIR)
++    message(STATUS "Using pre-supplied test model at ${PIPER_TEST_MODEL_DIR}")
++    set(EN_MODEL_DIR ${PIPER_TEST_MODEL_DIR})
++else()
++    message(FATAL_ERROR "No pre-supplied test model")
++endif()
+ 
+ add_executable(piper_test
+    test_piper.cpp
+@@ -44,19 +42,6 @@ target_link_directories(piper_test PUBLIC
+     ${ONNXRUNTIME_DIR}/lib
+ )
+ 
+-if(WIN32)
+-    add_custom_command(TARGET piper_test POST_BUILD
+-        COMMAND ${CMAKE_COMMAND} -E copy_if_different
+-        "$<TARGET_FILE:piper>"
+-        "$<TARGET_FILE_DIR:piper_test>"
+-    )
+-    add_custom_command(TARGET piper_test POST_BUILD
+-        COMMAND ${CMAKE_COMMAND} -E copy_if_different
+-        "${ONNXRUNTIME_DIR}/lib/onnxruntime.dll"
+-        "$<TARGET_FILE_DIR:piper_test>"
+-    )
+-endif()
+-
+ include(GoogleTest)
+ get_target_property(PIPER_BINARY_DIR piper BINARY_DIR)
+ get_target_property(PIPER_EXE_BINARY_DIR piper_exe BINARY_DIR)
diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index 332cf9e1cf3c..00000dc0d5f4 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -10,6 +10,10 @@
 
   # runtime
   espeak-ng,
+  onnxruntime,
+
+  # check
+  gtest,
 
   # extras
   withTrain ? true,
@@ -46,8 +50,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   patches = [
     # https://github.com/OHF-Voice/piper1-gpl/pull/17
+    # This is a strips out cmake file
     ./cmake-system-libs.patch
 
+    # This is a stript out cmake file
+    ./libpiper-cmake-system-libs.patch
+
+    # This is a stript out cmake file
+    ./libpiper-cmake-test.patch
+
     # Add --version/-V flag; remove once merged upstream.
     # https://github.com/OHF-Voice/piper1-gpl/pull/239
     ./add-version-flag.patch
@@ -78,16 +89,34 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     espeak-ng'
+    onnxruntime.dev
   ];
 
-  postBuild = lib.optionalString withTrain ''
+  postBuild = ''
+    # Stage the checked-in test voice under the filenames PiperTestAssets
+    # expects, so libpiper's tests don't need to download a model.
+    # FIXME use a packaged piper voice, when they get packaged
+    mkdir -p $TMPDIR/piper-test-model
+    ln -s $(pwd)/tests/test_voice.onnx $TMPDIR/piper-test-model/model.onnx
+    ln -s $(pwd)/tests/test_voice.onnx.json $TMPDIR/piper-test-model/model.onnx.json
+
+    # Build libpiper
+    cmake -S libpiper -B libpiper-build \
+      -DUCD_STATIC_LIB=${espeak-ng'.ucd-tools}/libucd.a \
+      -DONNXRUNTIME_DIR=${onnxruntime} \
+      -DPIPER_TEST_MODEL_DIR=$TMPDIR/piper-test-model \
+      -DPIPER_BUILD_TESTS=ON \
+      -DCMAKE_BUILD_TYPE=Release
+    cmake --build libpiper-build
+  ''
+  + lib.optionalString withTrain ''
     cythonize --inplace src/piper/train/vits/monotonic_align/core.pyx
   '';
 
   dependencies =
     with python3Packages;
     [
-      onnxruntime
+      python3Packages.onnxruntime
       pathvalidate
     ]
     ++ lib.optionals withTrain finalAttrs.passthru.optional-dependencies.train
@@ -117,15 +146,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = true;
 
+  checkInputs = [ gtest ];
+
   nativeCheckInputs = [
     python3Packages.pytest
   ];
 
   checkPhase = ''
-    export NUMBA_CACHE_DIR=$(mktemp -d)/numba-cache
-    pytest tests
+    cmake --build libpiper-build --target piper_test
+    ctest --test-dir libpiper-build/tests --output-on-failure
   '';
 
+  outputs = [
+    "out"
+    "libpiper"
+  ];
+
   postInstall = ''
     ln -s ${espeak-ng'}/share/espeak-ng-data $out/${python3Packages.python.sitePackages}/piper/
   ''
@@ -144,12 +180,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  postFixup = ''
+    # Must run after fixupPhase's automatic dev-output mover
+    # (multiple-outputs.sh _moveToOutput), which otherwise sweeps any
+    # include/ directory it finds into $outputDev (= $out),
+    # regardless of which output we placed it in.
+    install -Dm755 libpiper-build/libpiper.so $libpiper/lib/libpiper.so
+    cp -r libpiper/include $libpiper/include
+  '';
+
   meta = {
     changelog = "https://github.com/OHF-Voice/piper1-gpl/releases/tag/v${finalAttrs.version}";
     description = "Fast, local neural text to speech system";
     homepage = "https://github.com/OHF-Voice/piper1-gpl";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ hexa ];
+    maintainers = with lib.maintainers; [
+      hexa
+      WiredMic
+    ];
     mainProgram = "piper";
+    outputsToInstall = [ "out" ];
   };
 })
