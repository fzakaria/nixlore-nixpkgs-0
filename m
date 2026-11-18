From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtwebengine: 6.11.2 -> 6.140.0
Date: Wed, 18 Nov 2026 07:26:37 +0000
Message-ID: <589789.patch.fb9c29d27d43@nixpkgs.nixlore.dev>
In-Reply-To: <589789@nixpkgs.nixlore.dev>
References: <589789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589789/commits/fb9c29d27d43523555eb6cc45d53066f7b459f3d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of (parts of) the following commits:

    b513612b1e0b qt6.qtwebengine: 6.140.0-rc -> 6.140.0
    4bcd09ff0157 qt6.qtwebengine: clean up the patch situation
    67c8881f9154 qt6: 6.11.2 -> 6.12.0
    69bc46cd283c qt6.qtwebengine: add pipewire and pciutils to the runtime path
    9b356320bb2b qt6.qtwebengine: fix build on Darwin
    a34a1f233757 qt6.qtwebengine: skip Metal toolchain check on Darwin
    fdb820602ba4 treewide: drop simple `x86_64-darwin` mentions
    b0f611f9308f qt6.qtwebengine: fix darwin build
    6ad6f499ddc3 qt6.qtwebengine: drop obsolete patch

Not-cherry-picked-because: Can't fully backport Qt to 26.05
---
 .../clang-base-path-from-cmake-compiler.patch | 225 ++++++++++++++++++
 .../modules/qtwebengine/darwin-compiler.patch |  31 +++
 .../qtwebengine/darwin-no-debug-symbols.patch |  11 +
 .../modules/qtwebengine/darwin-no-metal.patch |  33 +++
 .../qt-6/modules/qtwebengine/default.nix      |  71 +++---
 ...lflags-remove-shtrip-darwin-isysroot.patch |  76 ++++++
 .../lflags-remove-strip-darwin-isysroot.patch |  76 ++++++
 .../modules/qtwebengine/locales-path.patch    |   4 +-
 .../modules/qtwebengine/split-prefix.patch    |   2 +-
 9 files changed, 492 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-compiler.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-debug-symbols.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-metal.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-shtrip-darwin-isysroot.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-strip-darwin-isysroot.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
new file mode 100644
index 000000000000..fe0d638fddff
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/clang-base-path-from-cmake-compiler.patch
@@ -0,0 +1,225 @@
+From 3f9ac6721aaeb9e9dd6347164219dc99bfde2a29 Mon Sep 17 00:00:00 2001
+From: Louis Opter <louis@opter.org>
+Date: Sat, 2 May 2026 22:22:03 +0000
+Subject: [PATCH 1/2] CMake: rename QWELibClang_{BIN,BASE}_PATH to
+ QWELibClang_LLVM_{BIN,BASE}_PATH
+
+These cache vars hold the LLVM installation prefix's bin dir and root
+directory -- where llvm-config and libclang.{so,dylib,dll} live -- but
+the unqualified names suggest "the path to the clang binary." Renaming
+makes the LLVM-prefix purpose explicit and frees the unqualified
+namespace for a separate compiler-invocation-prefix distinction
+introduced in a follow-up commit.
+
+No functional change.
+---
+ cmake/FindQWELibClang.cmake    | 24 ++++++++++++------------
+ cmake/QtToolchainHelpers.cmake |  4 ++--
+ 2 files changed, 14 insertions(+), 14 deletions(-)
+
+diff --git a/cmake/FindQWELibClang.cmake b/cmake/FindQWELibClang.cmake
+index 3f6f484..ef7d570 100644
+--- a/cmake/FindQWELibClang.cmake
++++ b/cmake/FindQWELibClang.cmake
+@@ -10,7 +10,7 @@ else()
+ endif()
+ 
+ function(try_clang_executable Clang_EXECUTABLE)
+-    if(NOT DEFINED QWELibClang_BIN_PATH)
++    if(NOT DEFINED QWELibClang_LLVM_BIN_PATH)
+         # Extract the base dir from the clang executable
+         if(MSVC)
+             set(CLANG_PRINT_PATH_COMMAND /clang:-print-prog-name=clang)
+@@ -28,13 +28,13 @@ function(try_clang_executable Clang_EXECUTABLE)
+         file(TO_CMAKE_PATH "${clang_output}" clang_output) # $base_path/bin/clang
+         get_filename_component(clang_output "${clang_output}" DIRECTORY) # $base_path/bin
+ 
+-        set(QWELibClang_BIN_PATH "${clang_output}" CACHE INTERNAL "internal")
++        set(QWELibClang_LLVM_BIN_PATH "${clang_output}" CACHE INTERNAL "internal")
+     endif()
+ 
+     # Try to find the llvm-config executable, and extract the library location from it
+     find_program(QWELibClang_LLVM_CONFIG_EXECUTABLE
+         NAMES llvm-config
+-        PATHS ${QWELibClang_BIN_PATH}
++        PATHS ${QWELibClang_LLVM_BIN_PATH}
+         NO_DEFAULT_PATH)
+ 
+     if (QWELibClang_LLVM_CONFIG_EXECUTABLE)
+@@ -45,17 +45,17 @@ function(try_clang_executable Clang_EXECUTABLE)
+             OUTPUT_STRIP_TRAILING_WHITESPACE
+         )
+         file(TO_CMAKE_PATH "${llvm_config_output}" llvm_config_output)
+-        get_filename_component(QWELibClang_BAS_PATH "${llvm_config_output}" DIRECTORY)
++        get_filename_component(QWELibClang_LLVM_BAS_PATH "${llvm_config_output}" DIRECTORY)
+     else()
+         # No llvm-config. Get the base path from the binary directory
+         # This is the expected path for Windows and macOS
+-        get_filename_component(QWELibClang_BAS_PATH "${QWELibClang_BIN_PATH}" DIRECTORY)
++        get_filename_component(QWELibClang_LLVM_BAS_PATH "${QWELibClang_LLVM_BIN_PATH}" DIRECTORY)
+     endif()
+-    set(QWELibClang_BASE_PATH ${QWELibClang_BAS_PATH} CACHE INTERNAL "internal")
++    set(QWELibClang_LLVM_BASE_PATH ${QWELibClang_LLVM_BAS_PATH} CACHE INTERNAL "internal")
+ 
+     find_file(Libclang_LIBRARY
+         NAMES libclang.dll libclang.dylib libclang.so
+-        PATHS ${llvm_config_output} ${QWELibClang_BIN_PATH} ${QWELibClang_BASE_PATH}/lib ${QWELibClang_BASE_PATH}/lib64
++        PATHS ${llvm_config_output} ${QWELibClang_LLVM_BIN_PATH} ${QWELibClang_LLVM_BASE_PATH}/lib ${QWELibClang_LLVM_BASE_PATH}/lib64
+         NO_DEFAULT_PATH)
+ 
+     get_filename_component(Libclang_LIBRARY_DIR "${Libclang_LIBRARY}" DIRECTORY)
+@@ -110,9 +110,9 @@ if(Clang_EXECUTABLE)
+ endif()
+ 
+ # As a backup find the clang version used by pyside on CI
+-if(NOT (QWELibClang_LIBRARY_DIR AND QWELibClang_BASE_PATH AND QWELibClang_BIN_PATH) AND DEFINED ENV{LLVM_DYNAMIC_LIBS_100})
++if(NOT (QWELibClang_LIBRARY_DIR AND QWELibClang_LLVM_BASE_PATH AND QWELibClang_LLVM_BIN_PATH) AND DEFINED ENV{LLVM_DYNAMIC_LIBS_100})
+     unset(Clang_EXECUTABLE)
+-    unset(QWELibClang_BIN_PATH CACHE)
++    unset(QWELibClang_LLVM_BIN_PATH CACHE)
+     find_program(Clang_EXECUTABLE NAMES clang PATHS $ENV{LLVM_DYNAMIC_LIBS_100}/bin)
+     if(Clang_EXECUTABLE)
+         try_clang_executable(${Clang_EXECUTABLE})
+@@ -122,12 +122,12 @@ endif()
+ include(FindPackageHandleStandardArgs)
+ 
+ find_package_handle_standard_args(QWELibClang
+-    REQUIRED_VARS QWELibClang_LIBRARY_DIR QWELibClang_BASE_PATH QWELibClang_BIN_PATH
++    REQUIRED_VARS QWELibClang_LIBRARY_DIR QWELibClang_LLVM_BASE_PATH QWELibClang_LLVM_BIN_PATH
+     VERSION_VAR QWELibClang_VERSION
+ )
+ 
+-mark_as_advanced(QWELibClang_BIN_PATH)
+-mark_as_advanced(QWELibClang_BASE_PATH)
++mark_as_advanced(QWELibClang_LLVM_BIN_PATH)
++mark_as_advanced(QWELibClang_LLVM_BASE_PATH)
+ mark_as_advanced(QWELibClang_LIBRARY_DIR)
+ mark_as_advanced(QWELibClang_RUNTIME_PATH)
+ mark_as_advanced(QWELibClang_RESOURCE_PATH)
+diff --git a/cmake/QtToolchainHelpers.cmake b/cmake/QtToolchainHelpers.cmake
+index b0cd2dd..885fd53 100644
+--- a/cmake/QtToolchainHelpers.cmake
++++ b/cmake/QtToolchainHelpers.cmake
+@@ -404,7 +404,7 @@ macro(append_compiler_linker_sdk_setup)
+             )
+         endif()
+         list(APPEND gnArgArg
+-            clang_base_path="${QWELibClang_BASE_PATH}"
++            clang_base_path="${QWELibClang_LLVM_BASE_PATH}"
+             clang_version="${clang_runtime_path_version}"
+             clang_use_chrome_plugins=false
+             fatal_linker_warnings=false
+@@ -455,7 +455,7 @@ macro(append_compiler_linker_sdk_setup)
+         endif()
+     else()
+         if(QT_FEATURE_use_lld_linker OR QT_FEATURE_webengine_rust_build)
+-            list(APPEND gnArgArg clang_base_path="${QWELibClang_BASE_PATH}")
++            list(APPEND gnArgArg clang_base_path="${QWELibClang_LLVM_BASE_PATH}")
+             if (QT_FEATURE_webengine_rust_build)
+                 get_clang_runtime_path_version(clang_runtime_path_version)
+                 list(APPEND gnArgArg clang_version="${clang_runtime_path_version}")
+
+From 76d33954567d9d96a738a4f1e8baea69d66286b2 Mon Sep 17 00:00:00 2001
+From: Louis Opter <louis@opter.org>
+Date: Sat, 2 May 2026 22:22:55 +0000
+Subject: [PATCH 2/2] CMake: source clang_base_path from CMake-detected
+ compiler dir
+
+The clang_base_path argument fed to Chromium's build system is used to
+invoke ${clang_base_path}/bin/clang++ when compiling chromium sources.
+Since 695dd68f8 ("Optionally build using rust"), it has been derived
+from QWELibClang_LLVM_BIN_PATH, which in turn is computed by running
+"clang -print-prog-name=clang" and taking dirname twice. That
+indirection produces wrong results on wrapped toolchains (ccache,
+distcc, sccache, nixpkgs cc-wrapper) where the wrapper script and the
+underlying clang live in different directories: the wrapper forwards
+the flag, the bare clang reports its own absolute path, and
+clang_base_path ends up at the bare LLVM prefix. The downstream
+chromium compilation then invokes the unwrapped clang, bypassing
+wrapper-injected flags such as -isystem for the libc++ headers, and
+fails on "'atomic' file not found".
+
+The print-prog-name indirection has a legitimate other purpose in this
+file: locating llvm-config and libclang.{so,dylib,dll}. These live in
+the bare LLVM prefix, not the wrapper directory, because wrappers are
+deliberately scoped to compile-driver flag injection: they ship the
+cc/c++/cpp shims plus bintools symlinks, nothing else -- no lib/ and
+no LLVM dev tools alongside. So we cannot simply revert the
+indirection; QWELibClang_LLVM_BIN_PATH and QWELibClang_LLVM_BASE_PATH
+remain unchanged for the libclang/llvm-config lookups they feed.
+
+Instead, introduce QWELibClang_COMPILER_BIN_PATH and
+QWELibClang_COMPILER_BASE_PATH, derived directly from Clang_EXECUTABLE
+via dirname, and route clang_base_path in QtToolchainHelpers.cmake
+through them. On a non-wrapped toolchain the two paths are identical,
+so this change is a no-op there.
+
+Reproduced on x86_64-darwin with nixpkgs (Qt 6.10.2 worked because the
+pre-695dd68f8 inline "dirname dirname ${CMAKE_OBJCXX_COMPILER}" ended
+up at the wrapper directory; Qt 6.11.0 fails). After this change,
+chromium compilation invokes the wrapper, NIX_CFLAGS_COMPILE flows
+through, and qtwebengine builds successfully.
+---
+ cmake/FindQWELibClang.cmake    | 12 ++++++++++++
+ cmake/QtToolchainHelpers.cmake |  4 ++--
+ 2 files changed, 14 insertions(+), 2 deletions(-)
+
+diff --git a/cmake/FindQWELibClang.cmake b/cmake/FindQWELibClang.cmake
+index ef7d570..62c87be 100644
+--- a/cmake/FindQWELibClang.cmake
++++ b/cmake/FindQWELibClang.cmake
+@@ -31,6 +31,15 @@ function(try_clang_executable Clang_EXECUTABLE)
+         set(QWELibClang_LLVM_BIN_PATH "${clang_output}" CACHE INTERNAL "internal")
+     endif()
+ 
++    if(NOT DEFINED QWELibClang_COMPILER_BIN_PATH)
++        # Directory of the compiler that CMake invokes; on a wrapped toolchain
++        # this differs from QWELibClang_LLVM_BIN_PATH.
++        get_filename_component(compiler_bin_path "${Clang_EXECUTABLE}" DIRECTORY) # $compiler_base_path/bin
++        get_filename_component(compiler_base_path "${compiler_bin_path}" DIRECTORY) # $compiler_base_path
++        set(QWELibClang_COMPILER_BIN_PATH "${compiler_bin_path}" CACHE INTERNAL "internal")
++        set(QWELibClang_COMPILER_BASE_PATH "${compiler_base_path}" CACHE INTERNAL "internal")
++    endif()
++
+     # Try to find the llvm-config executable, and extract the library location from it
+     find_program(QWELibClang_LLVM_CONFIG_EXECUTABLE
+         NAMES llvm-config
+@@ -113,6 +122,7 @@ endif()
+ if(NOT (QWELibClang_LIBRARY_DIR AND QWELibClang_LLVM_BASE_PATH AND QWELibClang_LLVM_BIN_PATH) AND DEFINED ENV{LLVM_DYNAMIC_LIBS_100})
+     unset(Clang_EXECUTABLE)
+     unset(QWELibClang_LLVM_BIN_PATH CACHE)
++    unset(QWELibClang_COMPILER_BIN_PATH CACHE)
+     find_program(Clang_EXECUTABLE NAMES clang PATHS $ENV{LLVM_DYNAMIC_LIBS_100}/bin)
+     if(Clang_EXECUTABLE)
+         try_clang_executable(${Clang_EXECUTABLE})
+@@ -128,6 +138,8 @@ find_package_handle_standard_args(QWELibClang
+ 
+ mark_as_advanced(QWELibClang_LLVM_BIN_PATH)
+ mark_as_advanced(QWELibClang_LLVM_BASE_PATH)
++mark_as_advanced(QWELibClang_COMPILER_BIN_PATH)
++mark_as_advanced(QWELibClang_COMPILER_BASE_PATH)
+ mark_as_advanced(QWELibClang_LIBRARY_DIR)
+ mark_as_advanced(QWELibClang_RUNTIME_PATH)
+ mark_as_advanced(QWELibClang_RESOURCE_PATH)
+diff --git a/cmake/QtToolchainHelpers.cmake b/cmake/QtToolchainHelpers.cmake
+index 885fd53..3c86a03 100644
+--- a/cmake/QtToolchainHelpers.cmake
++++ b/cmake/QtToolchainHelpers.cmake
+@@ -404,7 +404,7 @@ macro(append_compiler_linker_sdk_setup)
+             )
+         endif()
+         list(APPEND gnArgArg
+-            clang_base_path="${QWELibClang_LLVM_BASE_PATH}"
++            clang_base_path="${QWELibClang_COMPILER_BASE_PATH}"
+             clang_version="${clang_runtime_path_version}"
+             clang_use_chrome_plugins=false
+             fatal_linker_warnings=false
+@@ -455,7 +455,7 @@ macro(append_compiler_linker_sdk_setup)
+         endif()
+     else()
+         if(QT_FEATURE_use_lld_linker OR QT_FEATURE_webengine_rust_build)
+-            list(APPEND gnArgArg clang_base_path="${QWELibClang_LLVM_BASE_PATH}")
++            list(APPEND gnArgArg clang_base_path="${QWELibClang_COMPILER_BASE_PATH}")
+             if (QT_FEATURE_webengine_rust_build)
+                 get_clang_runtime_path_version(clang_runtime_path_version)
+                 list(APPEND gnArgArg clang_version="${clang_runtime_path_version}")
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-compiler.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-compiler.patch
new file mode 100644
index 000000000000..ce666e42d0cf
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-compiler.patch
@@ -0,0 +1,31 @@
+--- a/configure.cmake
++++ b/configure.cmake
+@@ -434,7 +434,7 @@ qt_webengine_configure_check("compiler"
+     CONDITION MSVC OR
+         (LINUX AND CMAKE_CXX_COMPILER_ID STREQUAL "GNU") OR
+         (LINUX AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang") OR
+-        (MACOS AND CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang")
++        MACOS
+     MESSAGE
+         "${CMAKE_CXX_COMPILER_ID} compiler is not supported."
+ )
+@@ -443,7 +443,7 @@ qt_webengine_configure_check("compiler"
+     CONDITION MSVC OR
+         (LINUX AND CMAKE_CXX_COMPILER_ID STREQUAL "GNU") OR
+         (LINUX AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang") OR
+-        (APPLE AND CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang") OR
++        APPLE OR
+         (ANDROID AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang") OR
+         (MINGW AND CMAKE_CXX_COMPILER_ID STREQUAL "GNU") OR
+         (MINGW AND CMAKE_CXX_COMPILER_ID STREQUAL "Clang") OR
+--- a/src/gn/CMakeLists.txt
++++ b/src/gn/CMakeLists.txt
+@@ -49,7 +49,7 @@ elseif(MSVC)
+     set(platform msvc)
+ elseif(MINGW)
+     set(platform mingw)
+-elseif(APPLE AND CMAKE_CXX_COMPILER_ID STREQUAL AppleClang)
++elseif(APPLE)
+     set(platform darwin)
+ else()
+     message(FATAL_ERROR "Unsupported gn platform !")
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-debug-symbols.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-debug-symbols.patch
new file mode 100644
index 000000000000..e941a9c69304
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-debug-symbols.patch
@@ -0,0 +1,11 @@
+--- a/src/3rdparty/chromium/build/config/apple/symbols.gni
++++ b/src/3rdparty/chromium/build/config/apple/symbols.gni
+@@ -14,7 +14,7 @@ declare_args() {
+   # the //build/toolchain/apple/linker_driver.py. Enabling this will result in
+   # all shared library, loadable module, and executable targets having a dSYM
+   # generated.
+-  enable_dsyms = is_official_build || using_sanitizer
++  enable_dsyms = false
+
+   # Strip symbols from linked targets by default. If this is enabled, the
+   # //build/config/apple:strip_all config will be applied to all linked targets.
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-metal.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-metal.patch
new file mode 100644
index 000000000000..f748f04f6e23
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/darwin-no-metal.patch
@@ -0,0 +1,33 @@
+--- a/configure.cmake
++++ b/configure.cmake
+@@ -533,18 +533,6 @@ qt_webengine_configure_check("windows-sdk"
+ )
+ unset(sdk_minor)
+ 
+-if(APPLE)
+-    qt_webengine_check_for_metal_toolchain()
+-endif()
+-
+-qt_webengine_configure_check("metal-toolchain"
+-    MODULES QtWebEngine
+-    CONDITION NOT APPLE OR ${TEST_metal_toolchain}
+-    MESSAGE "Build requires Metal Toolchain to be installed via 'xcodebuild -downloadComponent MetalToolchain'"
+-    DOCUMENTATION "Metal Toolchain needs to be installed"
+-    TAGS APPLE_PLATFORM
+-)
+-
+ ### Support Checks (optional)
+ 
+ # Only check for the 'xcb' feature if the Gui targets exists, aka Qt was not configured with
+--- a/src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni
++++ b/src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni
+@@ -90,8 +90,7 @@ metal_backend_sources = [
+ # We can build the ANGLE internal shaders at build-time if we have access to the Mac SDK in the "build" dir.
+ # Building internal shaders for iOS is not supported. The Chromium Mac SDK does not have all the required files.
+ # This is also an issue when cross-compiling for mac.
+-metal_internal_shader_compilation_supported =
+-    angle_has_build && !is_ios && target_os == host_os
++metal_internal_shader_compilation_supported = false
+ 
+ metal_internal_shaders_header =
+     "$root_gen_dir/angle/mtl_internal_shaders_metallib.h"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index f44f46171300..c7225706272f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -1,5 +1,6 @@
 {
   qtModule,
+  fetchzip,
   qtdeclarative,
   qtwebchannel,
   qtpositioning,
@@ -7,7 +8,6 @@
   buildPackages,
   bison,
   coreutils,
-  fetchpatch2,
   flex,
   gperf,
   ninja,
@@ -53,7 +53,6 @@
   pulseaudio,
   libcap,
   pciutils,
-  systemd,
   pipewire,
   gn,
   ffmpeg,
@@ -75,6 +74,13 @@
 
 qtModule {
   pname = "qtwebengine";
+
+  version = "6.140.0";
+  src = fetchzip {
+    url = "https://download.qt.io/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz";
+    hash = "sha256-t8n34Ica4VIfe026Ubk4hvdJvIPMWrm6eKMITd6evJs=";
+  };
+
   nativeBuildInputs = [
     bison
     coreutils
@@ -115,41 +121,31 @@ qtModule {
     # Override locales install path so they go to QtWebEngine's $out
     ./locales-path.patch
 
+    # Look for things in the right places in our split-prefix config
+    ./split-prefix.patch
+
     # Reproducibility QTBUG-136068
     ./gn-object-sorted.patch
 
-    ./split-prefix.patch
+    # Don't require compiler to identify as AppleClang on Darwin
+    ./darwin-compiler.patch
+
+    # Disable Metal shader precompilation, which requires Apple proprietary tools
+    ./darwin-no-metal.patch
+
+    # Generating debug symbols fails the build because it can't find dsymutil
+    # FIXME: figure out how to fix this properly
+    ./darwin-no-debug-symbols.patch
+
+    # Darwin toolchain fixes
+    # FIXME: do we still need these?
+    ./clang-base-path-from-cmake-compiler.patch
+    ./lflags-remove-strip-darwin-isysroot.patch
   ];
 
   postPatch = ''
     # Patch Chromium build tools
-    (
-      cd src/3rdparty/chromium;
-
-      # Manually fix unsupported shebangs
-      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
-        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
-      substituteInPlace third_party/webgpu-cts/src/tools/run_deno \
-        --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
-      patchShebangs .
-    )
-
-    substituteInPlace cmake/Functions.cmake \
-      --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
-
-    substituteInPlace configure.cmake src/gn/CMakeLists.txt \
-      --replace "AppleClang" "Clang"
-
-    # Disable metal shader compilation, Xcode only
-    substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
-      --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-      src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
-
-    sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
-      src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
+    (cd src/3rdparty/chromium; patchShebangs .)
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/QtToolchainHelpers.cmake \
@@ -170,7 +166,6 @@ qtModule {
     "-DQT_FEATURE_webengine_system_ffmpeg=ON"
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
-    "-DQT_FEATURE_webengine_sanitizer=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -185,7 +180,8 @@ qtModule {
     "-DQT_FEATURE_webengine_proprietary_codecs=ON"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=12.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
+    "-DCMAKE_CXX_COMPILER=${lib.getExe' stdenv.cc "clang++"}"
   ];
 
   propagatedBuildInputs = [
@@ -277,10 +273,19 @@ qtModule {
   # Debug info is too big to link with LTO.
   separateDebugInfo = false;
 
+  # Add dlopen-only dependencies after shrink-rpath, which would remove them.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        pipewire
+        pciutils
+      ]
+    }" "$out/lib/libQt6WebEngineCore.so"
+  '';
+
   meta = {
     description = "Web engine based on the Chromium web browser";
     platforms = [
-      "x86_64-darwin"
       "aarch64-darwin"
       "aarch64-linux"
       "armv7a-linux"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-shtrip-darwin-isysroot.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-shtrip-darwin-isysroot.patch
new file mode 100644
index 000000000000..0fd6b75e6109
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-shtrip-darwin-isysroot.patch
@@ -0,0 +1,76 @@
+Subject: Build: strip relative -isysroot from chromium-emitted lflags
+
+In src/{core,pdf}/configure/BUILD.root.gn.in, lflags_remove is fed to
+the rsp writer in our gn fork
+(src/3rdparty/gn/src/gn/rsp_target_writer.cc, LFLAGS case) where it
+runs std::regex_replace over the accumulated ldflags before writing
+the rsp file. The intent, per the inline comment, is to drop sysroot
+flags whose path was emitted as relative.
+
+Such relative paths are produced by chromium's mac/linux toolchain
+configs via rebase_path(sysroot, root_build_dir). For qtwebengine, the
+chromium root_build_dir is build/src/core/Release/$arch, so the
+rebased path is correct when read from there -- but the rsp file is
+consumed by the *cmake*-driven ninja link, which runs from build/. The
+two cwds differ by four levels, so the rebased path resolves to a
+non-existent location, triggering -Wmissing-sysroot and a subsequent
+"framework not found CoreFoundation" failure (linker falls back to a
+bogus sysroot, can't find /System/Library/Frameworks under it).
+
+The existing pattern only matched the Linux --sysroot=PATH single-
+token form, so the Apple two-token form '-isysroot PATH' slipped
+through untouched. Extend the alternation to cover both, and tighten
+the path match to \.\./\S+ (the prior \.\./.*\S*? was effectively
+\.\./.* and worked only because --sysroot= was the last token in
+the Linux ldflags string -- on macOS -isysroot is followed by more
+flags like -mmacos-version-min, so we need a match that stops at the
+next whitespace).
+
+Also add lflags_remove to the convert_dict target, which declares
+rsp_types but had no filter; on macOS it hits the same relative
+-isysroot issue as QtWebEngineCore (the linker fails on -lbsm because
+the bogus sysroot wins last and ld can't resolve system libs under
+it). QtWebEngineCore and QtPdf had the filter; convert_dict appears
+to have been overlooked.
+
+The good absolute -isysroot is already injected on the clang++ command
+line by cmake earlier, so stripping the bad one is sufficient
+(-isysroot is last-wins, and now only the good one remains).
+
+Reproduced on aarch64-darwin with nixpkgs's apple-sdk-15.5, on
+Qt 6.11.0. After this change qtwebengine builds successfully.
+
+diff --git a/src/core/configure/BUILD.root.gn.in b/src/core/configure/BUILD.root.gn.in
+index cf9a3fe..3b01162 100644
+--- a/src/core/configure/BUILD.root.gn.in
++++ b/src/core/configure/BUILD.root.gn.in
+@@ -107,7 +107,7 @@ if (ozone_platform_x11) {
+ 
+ shared_library("QtWebEngineCore") {
+   rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
+-  lflags_remove = "(--sysroot=)(\\.\\./.*\\S*?)" # ignore sysroot with realative path
++  lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+   configs += [
+     ":cpp20_config",
+     ":QtWebEngineCore_config",
+@@ -846,6 +846,7 @@ if (enable_extensions) {
+ if (enable_spellcheck) {
+   shared_library("convert_dict") {
+     rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
++    lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+     configs += [ "//build/config/compiler:wexit_time_destructors" ]
+     deps = [
+       "//chrome/tools/convert_dict:lib",
+diff --git a/src/pdf/configure/BUILD.root.gn.in b/src/pdf/configure/BUILD.root.gn.in
+index 72d4558..c63cfda 100644
+--- a/src/pdf/configure/BUILD.root.gn.in
++++ b/src/pdf/configure/BUILD.root.gn.in
+@@ -51,7 +51,7 @@ config("cpp20_config") {
+ static_library("QtPdf") {
+   complete_static_lib = true
+   rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
+-  lflags_remove = "(--sysroot=)(\\.\\./.*\\S*?)" # ignore sysroot with realative path
++  lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+   configs += [
+     ":cpp20_config",
+     ":QtPdf_config"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-strip-darwin-isysroot.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-strip-darwin-isysroot.patch
new file mode 100644
index 000000000000..0fd6b75e6109
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/lflags-remove-strip-darwin-isysroot.patch
@@ -0,0 +1,76 @@
+Subject: Build: strip relative -isysroot from chromium-emitted lflags
+
+In src/{core,pdf}/configure/BUILD.root.gn.in, lflags_remove is fed to
+the rsp writer in our gn fork
+(src/3rdparty/gn/src/gn/rsp_target_writer.cc, LFLAGS case) where it
+runs std::regex_replace over the accumulated ldflags before writing
+the rsp file. The intent, per the inline comment, is to drop sysroot
+flags whose path was emitted as relative.
+
+Such relative paths are produced by chromium's mac/linux toolchain
+configs via rebase_path(sysroot, root_build_dir). For qtwebengine, the
+chromium root_build_dir is build/src/core/Release/$arch, so the
+rebased path is correct when read from there -- but the rsp file is
+consumed by the *cmake*-driven ninja link, which runs from build/. The
+two cwds differ by four levels, so the rebased path resolves to a
+non-existent location, triggering -Wmissing-sysroot and a subsequent
+"framework not found CoreFoundation" failure (linker falls back to a
+bogus sysroot, can't find /System/Library/Frameworks under it).
+
+The existing pattern only matched the Linux --sysroot=PATH single-
+token form, so the Apple two-token form '-isysroot PATH' slipped
+through untouched. Extend the alternation to cover both, and tighten
+the path match to \.\./\S+ (the prior \.\./.*\S*? was effectively
+\.\./.* and worked only because --sysroot= was the last token in
+the Linux ldflags string -- on macOS -isysroot is followed by more
+flags like -mmacos-version-min, so we need a match that stops at the
+next whitespace).
+
+Also add lflags_remove to the convert_dict target, which declares
+rsp_types but had no filter; on macOS it hits the same relative
+-isysroot issue as QtWebEngineCore (the linker fails on -lbsm because
+the bogus sysroot wins last and ld can't resolve system libs under
+it). QtWebEngineCore and QtPdf had the filter; convert_dict appears
+to have been overlooked.
+
+The good absolute -isysroot is already injected on the clang++ command
+line by cmake earlier, so stripping the bad one is sufficient
+(-isysroot is last-wins, and now only the good one remains).
+
+Reproduced on aarch64-darwin with nixpkgs's apple-sdk-15.5, on
+Qt 6.11.0. After this change qtwebengine builds successfully.
+
+diff --git a/src/core/configure/BUILD.root.gn.in b/src/core/configure/BUILD.root.gn.in
+index cf9a3fe..3b01162 100644
+--- a/src/core/configure/BUILD.root.gn.in
++++ b/src/core/configure/BUILD.root.gn.in
+@@ -107,7 +107,7 @@ if (ozone_platform_x11) {
+ 
+ shared_library("QtWebEngineCore") {
+   rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
+-  lflags_remove = "(--sysroot=)(\\.\\./.*\\S*?)" # ignore sysroot with realative path
++  lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+   configs += [
+     ":cpp20_config",
+     ":QtWebEngineCore_config",
+@@ -846,6 +846,7 @@ if (enable_extensions) {
+ if (enable_spellcheck) {
+   shared_library("convert_dict") {
+     rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
++    lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+     configs += [ "//build/config/compiler:wexit_time_destructors" ]
+     deps = [
+       "//chrome/tools/convert_dict:lib",
+diff --git a/src/pdf/configure/BUILD.root.gn.in b/src/pdf/configure/BUILD.root.gn.in
+index 72d4558..c63cfda 100644
+--- a/src/pdf/configure/BUILD.root.gn.in
++++ b/src/pdf/configure/BUILD.root.gn.in
+@@ -51,7 +51,7 @@ config("cpp20_config") {
+ static_library("QtPdf") {
+   complete_static_lib = true
+   rsp_types = [ "objects", "archives", "libs", "ldir", "lflags" ]
+-  lflags_remove = "(--sysroot=)(\\.\\./.*\\S*?)" # ignore sysroot with realative path
++  lflags_remove = "(--sysroot=|-isysroot )\\.\\./\\S+" # ignore sysroot with relative path
+   configs += [
+     ":cpp20_config",
+     ":QtPdf_config"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
index 832adad11828..763f8d94b1ff 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -1,8 +1,6 @@
-diff --git a/src/core/api/CMakeLists.txt b/src/core/api/CMakeLists.txt
-index dbe881ecf..9ba6ceffe 100644
 --- a/src/core/api/CMakeLists.txt
 +++ b/src/core/api/CMakeLists.txt
-@@ -214,7 +214,7 @@ if(QT_FEATURE_framework)
+@@ -227,7 +227,7 @@ if(QT_FEATURE_framework)
      )
  
  else()
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch
index deb78798fe09..e4767b0c1d0e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch
@@ -5,9 +5,9 @@
                  QTWEBENGINECORE_VERSION_STR=${QT_REPO_MODULE_VERSION}
                  QTWEBENGINEPROCESS_NAME=${qtWebEngineProcessName}
 +                QTWEBENGINE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}
-                 BUILDING_CHROMIUM
                  "${forwardDeclarationMacro}"
              CXX_COMPILE_OPTIONS
+                 ${gnCxxCompileOptions}
 diff --git a/src/core/api/qtwebenginecoreglobal.h b/src/core/api/qtwebenginecoreglobal.h
 index 334d53d8e..9df9276bb 100644
 --- a/src/core/api/qtwebenginecoreglobal.h
