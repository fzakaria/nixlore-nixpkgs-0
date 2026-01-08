From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] assimp: enable MinGW
Date: Thu, 08 Jan 2026 16:07:00 +0000
Message-ID: <478115.patch.3a798a3921b1@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/3a798a3921b1966e57b1ab3399823b6235328b43
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Allow Windows in meta.platforms
- Apply MSYS2 version-compat patch (AnyNewerVersion) for Qt3D
- Apply MinGW patches:
  - Use GnuInstallDirs for correct lib/bin layout
  - Use unique import library names (avoid assimp_cmd collision)
  - Export ASSIMP_DLL for correct dllimport semantics
- Disable tools on MinGW (avoid import-lib overwrite of libassimp.dll.a)
- Needed for Qt6 qt3d on MinGW
Refs: MSYS2 mingw-w64-assimp.
---
 .../as/assimp/cmake-any-newer-version.patch   | 12 ++++++++
 .../mingw-assimp-cmd-unique-importlib.patch   | 17 +++++++++++
 .../as/assimp/mingw-use-gnuinstalldirs.patch  | 28 +++++++++++++++++++
 pkgs/by-name/as/assimp/package.nix            | 27 +++++++++++++++++-
 .../as/assimp/windows-export-assimp-dll.patch | 15 ++++++++++
 5 files changed, 98 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/as/assimp/cmake-any-newer-version.patch
 create mode 100644 pkgs/by-name/as/assimp/mingw-assimp-cmd-unique-importlib.patch
 create mode 100644 pkgs/by-name/as/assimp/mingw-use-gnuinstalldirs.patch
 create mode 100644 pkgs/by-name/as/assimp/windows-export-assimp-dll.patch

diff --git a/pkgs/by-name/as/assimp/cmake-any-newer-version.patch b/pkgs/by-name/as/assimp/cmake-any-newer-version.patch
new file mode 100644
index 000000000000..ae2071d7722e
--- /dev/null
+++ b/pkgs/by-name/as/assimp/cmake-any-newer-version.patch
@@ -0,0 +1,12 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -506,7 +506,7 @@
+ include(CMakePackageConfigHelpers)
+ 
+ # Note: PROJECT_VERSION is used as a VERSION
+-write_basic_package_version_file("${VERSION_CONFIG}" COMPATIBILITY SameMajorVersion)
++write_basic_package_version_file("${VERSION_CONFIG}" COMPATIBILITY AnyNewerVersion)
+ 
+ configure_package_config_file(
+     ${CMAKE_CONFIG_TEMPLATE_FILE}
+
diff --git a/pkgs/by-name/as/assimp/mingw-assimp-cmd-unique-importlib.patch b/pkgs/by-name/as/assimp/mingw-assimp-cmd-unique-importlib.patch
new file mode 100644
index 000000000000..8198588cad4c
--- /dev/null
+++ b/pkgs/by-name/as/assimp/mingw-assimp-cmd-unique-importlib.patch
@@ -0,0 +1,17 @@
+--- a/tools/assimp_cmd/CMakeLists.txt
++++ b/tools/assimp_cmd/CMakeLists.txt
+@@ -73,6 +73,12 @@
+ 
+ SET_PROPERTY(TARGET assimp_cmd PROPERTY DEBUG_POSTFIX ${CMAKE_DEBUG_POSTFIX})
+ 
+ TARGET_LINK_LIBRARIES( assimp_cmd assimp ${ZLIB_LIBRARIES} )
++# MinGW: keep the user-facing executable name as `assimp`, but avoid clobbering
++# the assimp DLL import library (libassimp.dll.a). CMake emits an import library
++# for executables on MinGW; give that archive a distinct name.
++IF (MINGW)
++  SET_TARGET_PROPERTIES(assimp_cmd PROPERTIES ARCHIVE_OUTPUT_NAME assimp_cmd)
++ENDIF()
+ SET_TARGET_PROPERTIES( assimp_cmd PROPERTIES
+   OUTPUT_NAME assimp
+ )
+
diff --git a/pkgs/by-name/as/assimp/mingw-use-gnuinstalldirs.patch b/pkgs/by-name/as/assimp/mingw-use-gnuinstalldirs.patch
new file mode 100644
index 000000000000..b5d176a79fcb
--- /dev/null
+++ b/pkgs/by-name/as/assimp/mingw-use-gnuinstalldirs.patch
@@ -0,0 +1,28 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -460,7 +460,7 @@
+   ADD_CUSTOM_TARGET(uninstall "${CMAKE_COMMAND}" -P "${CMAKE_CURRENT_BINARY_DIR}/cmake_uninstall.cmake")
+ ENDIF()
+ 
+-IF( UNIX )
++IF( UNIX OR MINGW )
+   # Use GNUInstallDirs for Unix predefined directories
+   INCLUDE(GNUInstallDirs)
+ 
+   SET( ASSIMP_LIB_INSTALL_DIR ${CMAKE_INSTALL_LIBDIR})
+   SET( ASSIMP_INCLUDE_INSTALL_DIR ${CMAKE_INSTALL_INCLUDEDIR})
+   SET( ASSIMP_BIN_INSTALL_DIR ${CMAKE_INSTALL_BINDIR})
+ ELSE()
+   # Cache these to allow the user to override them on non-Unix platforms
+   SET( ASSIMP_LIB_INSTALL_DIR "lib" CACHE STRING
+     "Path the built library files are installed to." )
+   SET( ASSIMP_INCLUDE_INSTALL_DIR "include" CACHE STRING
+     "Path the header files are installed to." )
+   SET( ASSIMP_BIN_INSTALL_DIR "bin" CACHE STRING
+     "Path the tool executables are installed to." )
+ 
+   SET(CMAKE_INSTALL_FULL_INCLUDEDIR ${CMAKE_INSTALL_PREFIX}/${ASSIMP_INCLUDE_INSTALL_DIR})
+   SET(CMAKE_INSTALL_FULL_LIBDIR ${CMAKE_INSTALL_PREFIX}/${ASSIMP_LIB_INSTALL_DIR})
+   SET(CMAKE_INSTALL_FULL_BINDIR ${CMAKE_INSTALL_PREFIX}/${ASSIMP_BIN_INSTALL_DIR})
+ ENDIF()
+
diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index e09e2ed5723f..f28c95351dbd 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -32,6 +32,24 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/assimp/assimp/commit/59bc03d931270b6354690512d0c881eec8b97678.patch";
       hash = "sha256-O+JPwcOdyFtmFE7eZojHo1DUavF5EhLYlUyxtYo/KF4=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # Qt3D uses the system assimp and needs assimp's exported CMake package to
+    # accept newer assimp versions (e.g. 6.x) when requesting an older major.
+    # Matches MSYS2 mingw-w64-assimp.
+    ./cmake-any-newer-version.patch
+
+    # MinGW: make Assimp respect GNUInstallDirs (and therefore Nixpkgs' multi-output
+    # install dirs) instead of its non-Unix fallback cache vars.
+    ./mingw-use-gnuinstalldirs.patch
+
+    # MinGW: prevent assimp_cmd's executable import library from clobbering
+    # libassimp.dll.a when OUTPUT_NAME is `assimp`.
+    ./mingw-assimp-cmd-unique-importlib.patch
+
+    # Windows/MinGW: export ASSIMP_DLL to consumers when building shared libs so
+    # downstreams compile with correct dllimport semantics.
+    ./windows-export-assimp-dll.patch
   ];
 
   nativeBuildInputs = [ cmake ];
@@ -46,6 +64,13 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "ASSIMP_BUILD_ASSIMP_TOOLS" true)
     (lib.cmakeBool "ASSIMP_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # MinGW: don't build/install the bundled zlib; use nixpkgs zlib instead.
+    # Matches MSYS2 mingw-w64-assimp.
+    (lib.cmakeBool "ASSIMP_BUILD_ZLIB" false)
+    # Keep MinGW builds robust across compilers (MSYS2 disables Werror).
+    (lib.cmakeBool "ASSIMP_WARNINGS_AS_ERRORS" false)
   ];
 
   # Some matrix tests fail on non-86_64-linux:
@@ -71,6 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.assimp.org/";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
diff --git a/pkgs/by-name/as/assimp/windows-export-assimp-dll.patch b/pkgs/by-name/as/assimp/windows-export-assimp-dll.patch
new file mode 100644
index 000000000000..a9f2fe0a9333
--- /dev/null
+++ b/pkgs/by-name/as/assimp/windows-export-assimp-dll.patch
@@ -0,0 +1,15 @@
+--- a/code/CMakeLists.txt
++++ b/code/CMakeLists.txt
+@@ -1402,6 +1402,11 @@
+ # Add or remove dllexport tags depending on the library type.
+ IF (BUILD_SHARED_LIBS)
+   TARGET_COMPILE_DEFINITIONS(assimp PRIVATE ASSIMP_BUILD_DLL_EXPORT)
++  # On Windows, consumers must define ASSIMP_DLL so headers use dllimport
++  # semantics. Export it via the CMake target for downstreams (e.g. Qt3D).
++  IF (WIN32)
++    TARGET_COMPILE_DEFINITIONS(assimp INTERFACE ASSIMP_DLL)
++  ENDIF()
+ ELSE ()
+   TARGET_COMPILE_DEFINITIONS(assimp PRIVATE OPENDDL_STATIC_LIBARY P2T_STATIC_EXPORTS)
+ ENDIF ()
+
