From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hotdoc: migrate to by-name
Date: Tue, 12 May 2026 01:06:03 +0000
Message-ID: <519211.patch.c2a10ebfbe61@nixpkgs.nixlore.dev>
In-Reply-To: <519211@nixpkgs.nixlore.dev>
References: <519211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519211/commits/c2a10ebfbe611c8ccc4ea90bf613f306fd245e8e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hotdoc/clang.patch            |  52 ++++++
 pkgs/by-name/ho/hotdoc/fix-cmake-4.patch      |  69 ++++++++
 pkgs/by-name/ho/hotdoc/package.nix            | 138 ++++++++++++++++
 pkgs/development/tools/hotdoc/clang.patch     |  52 ------
 pkgs/development/tools/hotdoc/default.nix     | 155 ------------------
 .../tools/hotdoc/fix-cmake-4.patch            |  69 --------
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 259 insertions(+), 278 deletions(-)
 create mode 100644 pkgs/by-name/ho/hotdoc/clang.patch
 create mode 100644 pkgs/by-name/ho/hotdoc/fix-cmake-4.patch
 create mode 100644 pkgs/by-name/ho/hotdoc/package.nix
 delete mode 100644 pkgs/development/tools/hotdoc/clang.patch
 delete mode 100644 pkgs/development/tools/hotdoc/default.nix
 delete mode 100644 pkgs/development/tools/hotdoc/fix-cmake-4.patch

diff --git a/pkgs/by-name/ho/hotdoc/clang.patch b/pkgs/by-name/ho/hotdoc/clang.patch
new file mode 100644
index 000000000000..53334206b7d5
--- /dev/null
+++ b/pkgs/by-name/ho/hotdoc/clang.patch
@@ -0,0 +1,52 @@
+diff --git a/hotdoc/extensions/c/c_extension.py b/hotdoc/extensions/c/c_extension.py
+index 1cfd5b3..cff20c8 100644
+--- a/hotdoc/extensions/c/c_extension.py
++++ b/hotdoc/extensions/c/c_extension.py
+@@ -89,7 +89,7 @@ def get_clang_headers():
+     try:
+         # Clang 5.0+ can tell us directly
+         resource_dir = subprocess.check_output(
+-            ['clang', '--print-resource-dir']).strip().decode()
++            ['@clang@', '--print-resource-dir']).strip().decode()
+         if len(resource_dir) > 0:
+             include_dir = os.path.join(resource_dir, 'include')
+             if os.path.exists(include_dir):
+diff --git a/hotdoc/extensions/c/clang/cindex.py b/hotdoc/extensions/c/clang/cindex.py
+index fc93fda..2eb8eaf 100644
+--- a/hotdoc/extensions/c/clang/cindex.py
++++ b/hotdoc/extensions/c/clang/cindex.py
+@@ -3937,20 +3937,23 @@ class Config:
+         if Config.library_file:
+             return Config.library_file
+ 
+-        import platform
+-        name = platform.system()
++        if Config.library_path:
++            import platform
++            name = platform.system()
+ 
+-        if name == 'Darwin':
+-            file = 'libclang.dylib'
+-        elif name == 'Windows':
+-            file = 'libclang.dll'
+-        else:
+-            file = 'libclang.so'
++            if name == 'Darwin':
++                file = 'libclang.dylib'
++            elif name == 'Windows':
++                file = 'libclang.dll'
++            else:
++                file = 'libclang.so'
+ 
+-        if Config.library_path:
+-            file = Config.library_path + '/' + file
++            if Config.library_path:
++                file = Config.library_path + '/' + file
++
++            return file
+ 
+-        return file
++        return "@libclang@"
+ 
+     def get_cindex_library(self):
+         try:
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
index 000000000000..02d7b29bbd35
--- /dev/null
+++ b/pkgs/by-name/ho/hotdoc/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchpatch,
+  fetchPypi,
+  replaceVars,
+  clang,
+  pkg-config,
+  flex,
+  glib,
+  json-glib,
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
+      clang = lib.getExe clang;
+      libclang = "${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}";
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
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [
+    pkg-config
+    python3Packages.cmake
+    flex
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    python3Packages.libxml2.dev
+  ];
+
+  dependencies = [
+    python3Packages.appdirs
+    python3Packages.backports-entry-points-selectable
+    python3Packages.dbus-deviation
+    python3Packages.faust-cchardet
+    python3Packages.feedgen
+    python3Packages.lxml
+    python3Packages.networkx
+    python3Packages.pkgconfig
+    python3Packages.pyyaml
+    python3Packages.schema
+    python3Packages.setuptools # for pkg_resources
+    python3Packages.toposort
+    python3Packages.wheezy-template
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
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
+  disabledTestPaths = [
+    # Executing hotdoc exits with code 1
+    "tests/test_hotdoc.py::TestHotdoc::test_basic"
+    "tests/test_hotdoc.py::TestHotdoc::test_explicit_conf_file"
+    "tests/test_hotdoc.py::TestHotdoc::test_implicit_conf_file"
+    "tests/test_hotdoc.py::TestHotdoc::test_private_folder"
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
+  postPatch =
+    # Hardcode libclang paths
+    ''
+      substituteInPlace hotdoc/extensions/c/c_extension.py \
+        --replace "shutil.which('llvm-config')" 'True' \
+        --replace "subprocess.check_output(['llvm-config', '--version']).strip().decode()" '"${lib.versions.major llvmPackages.libclang.version}"' \
+        --replace "subprocess.check_output(['llvm-config', '--prefix']).strip().decode()" '"${lib.getLib llvmPackages.libclang}"' \
+        --replace "subprocess.check_output(['llvm-config', '--libdir']).strip().decode()" '"${lib.getLib llvmPackages.libclang}/lib"'
+    ''
+    # <https://github.com/MathieuDuponchelle/cmark/pull/2>
+    + ''
+      patch -p1 -d cmark -i ${./fix-cmake-4.patch}
+    '';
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
index 53334206b7d5..000000000000
--- a/pkgs/development/tools/hotdoc/clang.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/hotdoc/extensions/c/c_extension.py b/hotdoc/extensions/c/c_extension.py
-index 1cfd5b3..cff20c8 100644
---- a/hotdoc/extensions/c/c_extension.py
-+++ b/hotdoc/extensions/c/c_extension.py
-@@ -89,7 +89,7 @@ def get_clang_headers():
-     try:
-         # Clang 5.0+ can tell us directly
-         resource_dir = subprocess.check_output(
--            ['clang', '--print-resource-dir']).strip().decode()
-+            ['@clang@', '--print-resource-dir']).strip().decode()
-         if len(resource_dir) > 0:
-             include_dir = os.path.join(resource_dir, 'include')
-             if os.path.exists(include_dir):
-diff --git a/hotdoc/extensions/c/clang/cindex.py b/hotdoc/extensions/c/clang/cindex.py
-index fc93fda..2eb8eaf 100644
---- a/hotdoc/extensions/c/clang/cindex.py
-+++ b/hotdoc/extensions/c/clang/cindex.py
-@@ -3937,20 +3937,23 @@ class Config:
-         if Config.library_file:
-             return Config.library_file
- 
--        import platform
--        name = platform.system()
-+        if Config.library_path:
-+            import platform
-+            name = platform.system()
- 
--        if name == 'Darwin':
--            file = 'libclang.dylib'
--        elif name == 'Windows':
--            file = 'libclang.dll'
--        else:
--            file = 'libclang.so'
-+            if name == 'Darwin':
-+                file = 'libclang.dylib'
-+            elif name == 'Windows':
-+                file = 'libclang.dll'
-+            else:
-+                file = 'libclang.so'
- 
--        if Config.library_path:
--            file = Config.library_path + '/' + file
-+            if Config.library_path:
-+                file = Config.library_path + '/' + file
-+
-+            return file
- 
--        return file
-+        return "@libclang@"
- 
-     def get_cindex_library(self):
-         try:
diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
deleted file mode 100644
index 64f7538ca37b..000000000000
--- a/pkgs/development/tools/hotdoc/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonApplication,
-  fetchpatch,
-  fetchPypi,
-  replaceVars,
-  clang,
-  libclang,
-  pytestCheckHook,
-  pkg-config,
-  cmake,
-  flex,
-  glib,
-  json-glib,
-  libxml2,
-  appdirs,
-  backports-entry-points-selectable,
-  dbus-deviation,
-  faust-cchardet,
-  feedgen,
-  lxml,
-  networkx,
-  pkgconfig,
-  pyyaml,
-  schema,
-  setuptools,
-  toposort,
-  wheezy-template,
-  llvmPackages,
-  gst_all_1,
-}:
-
-buildPythonApplication rec {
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
-      clang = lib.getExe clang;
-      libclang = "${lib.getLib libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}";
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
-  build-system = [ setuptools ];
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
-    libxml2.dev
-  ];
-
-  dependencies = [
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
-  nativeCheckInputs = [ pytestCheckHook ];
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
-  disabledTestPaths = [
-    # Executing hotdoc exits with code 1
-    "tests/test_hotdoc.py::TestHotdoc::test_basic"
-    "tests/test_hotdoc.py::TestHotdoc::test_explicit_conf_file"
-    "tests/test_hotdoc.py::TestHotdoc::test_implicit_conf_file"
-    "tests/test_hotdoc.py::TestHotdoc::test_private_folder"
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
-  postPatch =
-    # Hardcode libclang paths
-    ''
-      substituteInPlace hotdoc/extensions/c/c_extension.py \
-        --replace "shutil.which('llvm-config')" 'True' \
-        --replace "subprocess.check_output(['llvm-config', '--version']).strip().decode()" '"${lib.versions.major llvmPackages.libclang.version}"' \
-        --replace "subprocess.check_output(['llvm-config', '--prefix']).strip().decode()" '"${lib.getLib llvmPackages.libclang}"' \
-        --replace "subprocess.check_output(['llvm-config', '--libdir']).strip().decode()" '"${lib.getLib llvmPackages.libclang}/lib"'
-    ''
-    # <https://github.com/MathieuDuponchelle/cmark/pull/2>
-    + ''
-      patch -p1 -d cmark -i ${./fix-cmake-4.patch}
-    '';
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
index adf47d22ea28..65ccfe2f27c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2506,8 +2506,6 @@ with pkgs;
 
   host = bind.host;
 
-  hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
-
   hpccm = with python3Packages; toPythonApplication hpccm;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
