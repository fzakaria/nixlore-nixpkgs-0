From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hotdoc: move to pkgs/by-name
Date: Tue, 05 Aug 2025 10:06:22 +0000
Message-ID: <431131.patch.00c938cad9fb@nixpkgs.nixlore.dev>
In-Reply-To: <431131@nixpkgs.nixlore.dev>
References: <431131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431131/commits/00c938cad9fb1ad0f5e332811ea923879f2a1c7b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hotdoc/clang.patch            |  78 +++++++++++
 pkgs/by-name/ho/hotdoc/fix-cmake-4.patch      |  69 ++++++++++
 pkgs/by-name/ho/hotdoc/package.nix            | 121 ++++++++++++++++++
 pkgs/development/tools/hotdoc/clang.patch     |  78 -----------
 pkgs/development/tools/hotdoc/default.nix     | 121 ------------------
 .../tools/hotdoc/fix-cmake-4.patch            |  69 ----------
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 268 insertions(+), 270 deletions(-)
 create mode 100644 pkgs/by-name/ho/hotdoc/clang.patch
 create mode 100644 pkgs/by-name/ho/hotdoc/fix-cmake-4.patch
 create mode 100644 pkgs/by-name/ho/hotdoc/package.nix
 delete mode 100644 pkgs/development/tools/hotdoc/clang.patch
 delete mode 100644 pkgs/development/tools/hotdoc/default.nix
 delete mode 100644 pkgs/development/tools/hotdoc/fix-cmake-4.patch

diff --git a/pkgs/by-name/ho/hotdoc/clang.patch b/pkgs/by-name/ho/hotdoc/clang.patch
new file mode 100644
index 000000000000..cf5c10fca3d4
--- /dev/null
+++ b/pkgs/by-name/ho/hotdoc/clang.patch
@@ -0,0 +1,78 @@
+diff --git a/hotdoc/extensions/c/c_extension.py b/hotdoc/extensions/c/c_extension.py
+index 1cfd5b3..1e1926f 100644
+--- a/hotdoc/extensions/c/c_extension.py
++++ b/hotdoc/extensions/c/c_extension.py
+@@ -44,14 +44,6 @@ from hotdoc.utils.loggable import (info as core_info, warn, Logger,
+                                    debug as core_debug)
+ 
+ 
+-LLVM_CONFIG = os.environ.get("LLVM_CONFIG")
+-if LLVM_CONFIG is None:
+-    LLVM_CONFIG = shutil.which('llvm-config')
+-
+-if LLVM_CONFIG is None:
+-    raise ImportError()
+-
+-
+ def ast_node_is_function_pointer(ast_node):
+     if ast_node.kind == cindex.TypeKind.POINTER and \
+             ast_node.get_pointee().get_result().kind != \
+@@ -80,42 +72,26 @@ Logger.register_warning_code('clang-headers-not-found', HotdocException,
+                              'c-extension')
+ 
+ 
+-CLANG_HEADERS_WARNING = (
+-    'Did not find clang headers. Please report a bug with the output of the'
+-    '\'llvm-config --version\' and \'llvm-config --prefix\' commands')
+-
+-
+ def get_clang_headers():
+     try:
+         # Clang 5.0+ can tell us directly
+         resource_dir = subprocess.check_output(
+-            ['clang', '--print-resource-dir']).strip().decode()
++            ['@clang@', '--print-resource-dir']).strip().decode()
+         if len(resource_dir) > 0:
+             include_dir = os.path.join(resource_dir, 'include')
+             if os.path.exists(include_dir):
+                 return include_dir
+     except subprocess.CalledProcessError:
+         pass
+-    version = subprocess.check_output(
+-        [LLVM_CONFIG, '--version']).strip().decode()
+-    prefix = subprocess.check_output(
+-        [LLVM_CONFIG, '--prefix']).strip().decode()
+-    versions = (version, version.split('.').pop(0))
+-    for (ver, lib) in itertools.product(
+-            versions,
+-            ['lib', 'lib64']):
+-        p = os.path.join(prefix, lib, 'clang', ver, 'include')
+-        if os.path.exists(p):
+-            return p
+ 
+-    warn('clang-headers-not-found', CLANG_HEADERS_WARNING)
++    warn('clang-headers-not-found', 'Did not find clang headers. Make sure you\'re using Clang 5.0+')
+ 
+ 
+ CLANG_HEADERS = get_clang_headers()
+ 
+ 
+ def get_clang_libdir():
+-    return subprocess.check_output([LLVM_CONFIG, '--libdir']).strip().decode()
++    return '@libclang_lib_dir@'
+ 
+ 
+ class ClangScanner(object):
+diff --git a/hotdoc/extensions/c/clang/cindex.py b/hotdoc/extensions/c/clang/cindex.py
+index fc93fda..0a16651 100644
+--- a/hotdoc/extensions/c/clang/cindex.py
++++ b/hotdoc/extensions/c/clang/cindex.py
+@@ -3949,6 +3949,8 @@ class Config:
+ 
+         if Config.library_path:
+             file = Config.library_path + '/' + file
++        else:
++            file = "@libclang_lib_dir@" + '/' + file
+ 
+         return file
+ 
diff --git a/pkgs/by-name/ho/hotdoc/fix-cmake-4.patch b/pkgs/by-name/ho/hotdoc/fix-cmake-4.patch
new file mode 100644
index 000000000000..d9617793f481
--- /dev/null
+++ b/pkgs/by-name/ho/hotdoc/fix-cmake-4.patch
@@ -0,0 +1,69 @@
+From 60cac435fb801b3efce4f85643ac42cef5b22805 Mon Sep 17 00:00:00 2001
+From: Saleem Abdulrasool <compnerd@compnerd.org>
+Date: Sun, 22 Dec 2019 11:32:37 -0800
+Subject: [PATCH 1/2] build: chmod -x CMakeLists.txt (NFC)
+
+Remove the unnecessary execute permission on CMakeLists.txt.
+---
+ CMakeLists.txt | 0
+ 1 file changed, 0 insertions(+), 0 deletions(-)
+ mode change 100755 => 100644 CMakeLists.txt
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+old mode 100755
+new mode 100644
+
+From e922e337bf405b043788dd5febf9957e19d11300 Mon Sep 17 00:00:00 2001
+From: Chris Mayo <aklhfex@gmail.com>
+Date: Wed, 13 Aug 2025 19:27:03 +0100
+Subject: [PATCH 2/2] CMake 4 compatibility
+
+All CMake versions older than 3.10 are deprecated.
+---
+ CMakeLists.txt            | 17 ++---------------
+ extensions/CMakeLists.txt |  2 +-
+ 2 files changed, 3 insertions(+), 16 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ff97419f8..83d44f0a3 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,12 +1,6 @@
+-cmake_minimum_required(VERSION 2.8.9)
++cmake_minimum_required(VERSION 3.10)
+ 
+-# prevent ugly developer warnings because version is set directly, not through project()
+-# it should be redone properly by using VERSION in project() if on CMake 3.x
+-if(CMAKE_MAJOR_VERSION GREATER 2)
+-    cmake_policy(SET CMP0048 OLD)
+-endif()
+-
+-project(cmark)
++project(cmark VERSION 0.28.3)
+ 
+ include("FindAsan.cmake")
+ 
+@@ -14,13 +8,6 @@ if("${CMAKE_SOURCE_DIR}" STREQUAL "${CMAKE_BINARY_DIR}")
+     message(FATAL_ERROR "Do not build in-source.\nPlease remove CMakeCache.txt and the CMakeFiles/ directory.\nThen: mkdir build ; cd build ; cmake .. ; make")
+ endif()
+ 
+-set(PROJECT_NAME "cmark")
+-
+-set(PROJECT_VERSION_MAJOR 0)
+-set(PROJECT_VERSION_MINOR 28)
+-set(PROJECT_VERSION_PATCH 3)
+-set(PROJECT_VERSION ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH} )
+-
+ option(CMARK_TESTS "Build cmark tests and enable testing" ON)
+ option(CMARK_STATIC "Build static libcmark library" ON)
+ option(CMARK_SHARED "Build shared libcmark library" ON)
+diff --git a/extensions/CMakeLists.txt b/extensions/CMakeLists.txt
+index e62d1550f..b6a1556e9 100644
+--- a/extensions/CMakeLists.txt
++++ b/extensions/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8)
++cmake_minimum_required(VERSION 3.10)
+ set(LIBRARY "cmarkextensions")
+ set(LIBRARY_SOURCES
+     core-extensions.c
diff --git a/pkgs/by-name/ho/hotdoc/package.nix b/pkgs/by-name/ho/hotdoc/package.nix
new file mode 100644
index 000000000000..47862db4d978
--- /dev/null
+++ b/pkgs/by-name/ho/hotdoc/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchpatch,
+  fetchPypi,
+  replaceVars,
+  pkg-config,
+  cmake,
+  flex,
+  glib,
+  json-glib,
+  libxml2,
+  llvmPackages,
+  gst_all_1,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "hotdoc";
+  version = "0.17.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-xNXf9kfwOqh6HS0GA10oGe3QmbkWNeOy7jkIKTV66fw=";
+  };
+
+  patches = [
+    (replaceVars ./clang.patch {
+      clang = lib.getExe llvmPackages.clang;
+      libclang_lib_dir = "${lib.getLib llvmPackages.libclang}/lib";
+    })
+
+    # Fix build with gcc15
+    (fetchpatch {
+      name = "hotdoc-fix-c_comment_scanner-function-prototypes-gcc15.patch";
+      url = "https://github.com/hotdoc/hotdoc/commit/adf8518431fafb78c9b47862a0a9a58824b6a421.patch";
+      hash = "sha256-5y50Yk+AjV3aSk8H3k9od/Yvy09FyQQOcVOAcstQnw8=";
+    })
+  ];
+
+  postPatch = ''
+    patch -p1 -d cmark -i ${./fix-cmake-4.patch}
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    flex
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    libxml2
+  ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    appdirs
+    backports-entry-points-selectable
+    dbus-deviation
+    faust-cchardet
+    feedgen
+    lxml
+    networkx
+    pkgconfig
+    pyyaml
+    schema
+    setuptools # for pkg_resources
+    toposort
+    wheezy-template
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  # CMake is used to build CMARK, but the build system is still python
+  dontUseCmakeConfigure = true;
+
+  # Ensure C+GI+GST extensions are built and can be imported
+  pythonImportsCheck = [
+    "hotdoc.extensions.c.c_extension"
+    "hotdoc.extensions.gi.gi_extension"
+    "hotdoc.extensions.gst.gst_extension"
+  ];
+
+  pytestFlags = [
+    # Run the tests by package instead of current dir
+    "--pyargs"
+    "hotdoc"
+  ];
+
+  disabledTests = [
+    # Test does not correctly handle path normalization for test comparison
+    "test_cli_overrides"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Test does not correctly handle absolute /home paths on Darwin (even fake ones)
+    "test_index"
+  ];
+
+  # Make pytest run from a temp dir to have it pick up installed package for cmark
+  preCheck = ''
+    pushd $TMPDIR
+  '';
+  postCheck = ''
+    popd
+  '';
+
+  passthru.tests = {
+    inherit (gst_all_1) gstreamer gst-plugins-base;
+  };
+
+  meta = {
+    description = "Tastiest API documentation system";
+    homepage = "https://hotdoc.github.io/";
+    license = [ lib.licenses.lgpl21Plus ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/hotdoc/clang.patch b/pkgs/development/tools/hotdoc/clang.patch
deleted file mode 100644
index cf5c10fca3d4..000000000000
--- a/pkgs/development/tools/hotdoc/clang.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-diff --git a/hotdoc/extensions/c/c_extension.py b/hotdoc/extensions/c/c_extension.py
-index 1cfd5b3..1e1926f 100644
---- a/hotdoc/extensions/c/c_extension.py
-+++ b/hotdoc/extensions/c/c_extension.py
-@@ -44,14 +44,6 @@ from hotdoc.utils.loggable import (info as core_info, warn, Logger,
-                                    debug as core_debug)
- 
- 
--LLVM_CONFIG = os.environ.get("LLVM_CONFIG")
--if LLVM_CONFIG is None:
--    LLVM_CONFIG = shutil.which('llvm-config')
--
--if LLVM_CONFIG is None:
--    raise ImportError()
--
--
- def ast_node_is_function_pointer(ast_node):
-     if ast_node.kind == cindex.TypeKind.POINTER and \
-             ast_node.get_pointee().get_result().kind != \
-@@ -80,42 +72,26 @@ Logger.register_warning_code('clang-headers-not-found', HotdocException,
-                              'c-extension')
- 
- 
--CLANG_HEADERS_WARNING = (
--    'Did not find clang headers. Please report a bug with the output of the'
--    '\'llvm-config --version\' and \'llvm-config --prefix\' commands')
--
--
- def get_clang_headers():
-     try:
-         # Clang 5.0+ can tell us directly
-         resource_dir = subprocess.check_output(
--            ['clang', '--print-resource-dir']).strip().decode()
-+            ['@clang@', '--print-resource-dir']).strip().decode()
-         if len(resource_dir) > 0:
-             include_dir = os.path.join(resource_dir, 'include')
-             if os.path.exists(include_dir):
-                 return include_dir
-     except subprocess.CalledProcessError:
-         pass
--    version = subprocess.check_output(
--        [LLVM_CONFIG, '--version']).strip().decode()
--    prefix = subprocess.check_output(
--        [LLVM_CONFIG, '--prefix']).strip().decode()
--    versions = (version, version.split('.').pop(0))
--    for (ver, lib) in itertools.product(
--            versions,
--            ['lib', 'lib64']):
--        p = os.path.join(prefix, lib, 'clang', ver, 'include')
--        if os.path.exists(p):
--            return p
- 
--    warn('clang-headers-not-found', CLANG_HEADERS_WARNING)
-+    warn('clang-headers-not-found', 'Did not find clang headers. Make sure you\'re using Clang 5.0+')
- 
- 
- CLANG_HEADERS = get_clang_headers()
- 
- 
- def get_clang_libdir():
--    return subprocess.check_output([LLVM_CONFIG, '--libdir']).strip().decode()
-+    return '@libclang_lib_dir@'
- 
- 
- class ClangScanner(object):
-diff --git a/hotdoc/extensions/c/clang/cindex.py b/hotdoc/extensions/c/clang/cindex.py
-index fc93fda..0a16651 100644
---- a/hotdoc/extensions/c/clang/cindex.py
-+++ b/hotdoc/extensions/c/clang/cindex.py
-@@ -3949,6 +3949,8 @@ class Config:
- 
-         if Config.library_path:
-             file = Config.library_path + '/' + file
-+        else:
-+            file = "@libclang_lib_dir@" + '/' + file
- 
-         return file
- 
diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
deleted file mode 100644
index 47862db4d978..000000000000
--- a/pkgs/development/tools/hotdoc/default.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchpatch,
-  fetchPypi,
-  replaceVars,
-  pkg-config,
-  cmake,
-  flex,
-  glib,
-  json-glib,
-  libxml2,
-  llvmPackages,
-  gst_all_1,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "hotdoc";
-  version = "0.17.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xNXf9kfwOqh6HS0GA10oGe3QmbkWNeOy7jkIKTV66fw=";
-  };
-
-  patches = [
-    (replaceVars ./clang.patch {
-      clang = lib.getExe llvmPackages.clang;
-      libclang_lib_dir = "${lib.getLib llvmPackages.libclang}/lib";
-    })
-
-    # Fix build with gcc15
-    (fetchpatch {
-      name = "hotdoc-fix-c_comment_scanner-function-prototypes-gcc15.patch";
-      url = "https://github.com/hotdoc/hotdoc/commit/adf8518431fafb78c9b47862a0a9a58824b6a421.patch";
-      hash = "sha256-5y50Yk+AjV3aSk8H3k9od/Yvy09FyQQOcVOAcstQnw8=";
-    })
-  ];
-
-  postPatch = ''
-    patch -p1 -d cmark -i ${./fix-cmake-4.patch}
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    flex
-  ];
-
-  buildInputs = [
-    glib
-    json-glib
-    libxml2
-  ];
-
-  build-system = with python3Packages; [ setuptools ];
-
-  dependencies = with python3Packages; [
-    appdirs
-    backports-entry-points-selectable
-    dbus-deviation
-    faust-cchardet
-    feedgen
-    lxml
-    networkx
-    pkgconfig
-    pyyaml
-    schema
-    setuptools # for pkg_resources
-    toposort
-    wheezy-template
-  ];
-
-  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
-
-  # CMake is used to build CMARK, but the build system is still python
-  dontUseCmakeConfigure = true;
-
-  # Ensure C+GI+GST extensions are built and can be imported
-  pythonImportsCheck = [
-    "hotdoc.extensions.c.c_extension"
-    "hotdoc.extensions.gi.gi_extension"
-    "hotdoc.extensions.gst.gst_extension"
-  ];
-
-  pytestFlags = [
-    # Run the tests by package instead of current dir
-    "--pyargs"
-    "hotdoc"
-  ];
-
-  disabledTests = [
-    # Test does not correctly handle path normalization for test comparison
-    "test_cli_overrides"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Test does not correctly handle absolute /home paths on Darwin (even fake ones)
-    "test_index"
-  ];
-
-  # Make pytest run from a temp dir to have it pick up installed package for cmark
-  preCheck = ''
-    pushd $TMPDIR
-  '';
-  postCheck = ''
-    popd
-  '';
-
-  passthru.tests = {
-    inherit (gst_all_1) gstreamer gst-plugins-base;
-  };
-
-  meta = {
-    description = "Tastiest API documentation system";
-    homepage = "https://hotdoc.github.io/";
-    license = [ lib.licenses.lgpl21Plus ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/tools/hotdoc/fix-cmake-4.patch b/pkgs/development/tools/hotdoc/fix-cmake-4.patch
deleted file mode 100644
index d9617793f481..000000000000
--- a/pkgs/development/tools/hotdoc/fix-cmake-4.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-From 60cac435fb801b3efce4f85643ac42cef5b22805 Mon Sep 17 00:00:00 2001
-From: Saleem Abdulrasool <compnerd@compnerd.org>
-Date: Sun, 22 Dec 2019 11:32:37 -0800
-Subject: [PATCH 1/2] build: chmod -x CMakeLists.txt (NFC)
-
-Remove the unnecessary execute permission on CMakeLists.txt.
----
- CMakeLists.txt | 0
- 1 file changed, 0 insertions(+), 0 deletions(-)
- mode change 100755 => 100644 CMakeLists.txt
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-old mode 100755
-new mode 100644
-
-From e922e337bf405b043788dd5febf9957e19d11300 Mon Sep 17 00:00:00 2001
-From: Chris Mayo <aklhfex@gmail.com>
-Date: Wed, 13 Aug 2025 19:27:03 +0100
-Subject: [PATCH 2/2] CMake 4 compatibility
-
-All CMake versions older than 3.10 are deprecated.
----
- CMakeLists.txt            | 17 ++---------------
- extensions/CMakeLists.txt |  2 +-
- 2 files changed, 3 insertions(+), 16 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ff97419f8..83d44f0a3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,12 +1,6 @@
--cmake_minimum_required(VERSION 2.8.9)
-+cmake_minimum_required(VERSION 3.10)
- 
--# prevent ugly developer warnings because version is set directly, not through project()
--# it should be redone properly by using VERSION in project() if on CMake 3.x
--if(CMAKE_MAJOR_VERSION GREATER 2)
--    cmake_policy(SET CMP0048 OLD)
--endif()
--
--project(cmark)
-+project(cmark VERSION 0.28.3)
- 
- include("FindAsan.cmake")
- 
-@@ -14,13 +8,6 @@ if("${CMAKE_SOURCE_DIR}" STREQUAL "${CMAKE_BINARY_DIR}")
-     message(FATAL_ERROR "Do not build in-source.\nPlease remove CMakeCache.txt and the CMakeFiles/ directory.\nThen: mkdir build ; cd build ; cmake .. ; make")
- endif()
- 
--set(PROJECT_NAME "cmark")
--
--set(PROJECT_VERSION_MAJOR 0)
--set(PROJECT_VERSION_MINOR 28)
--set(PROJECT_VERSION_PATCH 3)
--set(PROJECT_VERSION ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH} )
--
- option(CMARK_TESTS "Build cmark tests and enable testing" ON)
- option(CMARK_STATIC "Build static libcmark library" ON)
- option(CMARK_SHARED "Build shared libcmark library" ON)
-diff --git a/extensions/CMakeLists.txt b/extensions/CMakeLists.txt
-index e62d1550f..b6a1556e9 100644
---- a/extensions/CMakeLists.txt
-+++ b/extensions/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 2.8)
-+cmake_minimum_required(VERSION 3.10)
- set(LIBRARY "cmarkextensions")
- set(LIBRARY_SOURCES
-     core-extensions.c
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8420aa185a95..51279ac2fd72 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2505,8 +2505,6 @@ with pkgs;
 
   host = bind.host;
 
-  hotdoc = callPackage ../development/tools/hotdoc { };
-
   hpccm = with python3Packages; toPythonApplication hpccm;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
