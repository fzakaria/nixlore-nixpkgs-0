From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pybind11: rename to pybind11_2, add alias
Date: Fri, 29 Aug 2025 08:35:21 +0000
Message-ID: <438171.patch.1061406a1e24@nixpkgs.nixlore.dev>
In-Reply-To: <438171@nixpkgs.nixlore.dev>
References: <438171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438171/commits/1061406a1e24532e558dd16eb3bf4d1b3d4e1d55
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybind11/default.nix       | 120 ------------------
 .../python-modules/pybind11/setup-hook.sh     |  12 --
 .../python-modules/pybind11_2/default.nix     | 120 ++++++++++++++++++
 .../python-modules/pybind11_2/setup-hook.sh   |  12 ++
 pkgs/top-level/python-packages.nix            |   4 +-
 5 files changed, 135 insertions(+), 133 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pybind11/default.nix
 delete mode 100644 pkgs/development/python-modules/pybind11/setup-hook.sh
 create mode 100644 pkgs/development/python-modules/pybind11_2/default.nix
 create mode 100644 pkgs/development/python-modules/pybind11_2/setup-hook.sh

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
deleted file mode 100644
index e4ba0f17a025..000000000000
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  setuptools,
-  boost,
-  eigen,
-  python,
-  catch,
-  numpy,
-  pytestCheckHook,
-  libxcrypt,
-  makeSetupHook,
-}:
-let
-  setupHook = makeSetupHook {
-    name = "pybind11-setup-hook";
-    substitutions = {
-      out = placeholder "out";
-      pythonInterpreter = python.pythonOnBuildForHost.interpreter;
-      pythonIncludeDir = "${python}/include/python${python.pythonVersion}";
-      pythonSitePackages = "${python}/${python.sitePackages}";
-    };
-  } ./setup-hook.sh;
-in
-buildPythonPackage rec {
-  pname = "pybind11";
-  version = "2.13.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11";
-    tag = "v${version}";
-    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
-  };
-
-  build-system = [
-    cmake
-    ninja
-    setuptools
-  ];
-
-  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
-  propagatedNativeBuildInputs = [ setupHook ];
-
-  dontUseCmakeBuildDir = true;
-
-  # Don't build tests if not needed, read the doInstallCheck value at runtime
-  preConfigure = ''
-    if [ -n "$doInstallCheck" ]; then
-      cmakeFlagsArray+=("-DBUILD_TESTING=ON")
-    fi
-  '';
-
-  cmakeFlags = [
-    "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
-    "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
-  ]
-  ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [ "-DPYBIND11_CXX_STANDARD=-std=c++17" ];
-
-  postBuild = ''
-    # build tests
-    make -j $NIX_BUILD_CORES
-  '';
-
-  postInstall = ''
-    make install
-    # Symlink the CMake-installed headers to the location expected by setuptools
-    mkdir -p $out/include/${python.libPrefix}
-    ln -sf $out/include/pybind11 $out/include/${python.libPrefix}/pybind11
-  '';
-
-  nativeCheckInputs = [
-    catch
-    numpy
-    pytestCheckHook
-  ];
-
-  disabledTestPaths = [
-    # require dependencies not available in nixpkgs
-    "tests/test_embed/test_trampoline.py"
-    "tests/test_embed/test_interpreter.py"
-    # numpy changed __repr__ output of numpy dtypes
-    "tests/test_numpy_dtypes.py"
-    # no need to test internal packaging
-    "tests/extra_python_package/test_files.py"
-    # tests that try to parse setuptools stdout
-    "tests/extra_setuptools/test_setuphelper.py"
-  ];
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # expects KeyError, gets RuntimeError
-    # https://github.com/pybind/pybind11/issues/4243
-    "test_cross_module_exception_translator"
-  ];
-
-  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
-
-  meta = with lib; {
-    homepage = "https://github.com/pybind/pybind11";
-    changelog = "https://github.com/pybind/pybind11/blob/${src.rev}/docs/changelog.rst";
-    description = "Seamless operability between C++11 and Python";
-    mainProgram = "pybind11-config";
-    longDescription = ''
-      Pybind11 is a lightweight header-only library that exposes
-      C++ types in Python and vice versa, mainly to create Python
-      bindings of existing C++ code.
-    '';
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      yuriaisaka
-      dotlambda
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/pybind11/setup-hook.sh b/pkgs/development/python-modules/pybind11/setup-hook.sh
deleted file mode 100644
index a86eed36f1ec..000000000000
--- a/pkgs/development/python-modules/pybind11/setup-hook.sh
+++ /dev/null
@@ -1,12 +0,0 @@
-# Tell the pybind11 CMake module where to find host platform Python. This is
-# required when cross-compiling.
-pybind11CMakeFlags () {
-  cmakeFlagsArray+=(
-    '-DPYBIND11_PYTHONLIBS_OVERWRITE=OFF'
-    '-DPYTHON_EXECUTABLE=@pythonInterpreter@'
-    '-DPYTHON_INCLUDE_DIR=@pythonIncludeDir@'
-    '-DPYTHON_SITE_PACKAGES=@pythonSitePackages@'
-  )
-}
-
-preConfigureHooks+=(pybind11CMakeFlags)
diff --git a/pkgs/development/python-modules/pybind11_2/default.nix b/pkgs/development/python-modules/pybind11_2/default.nix
new file mode 100644
index 000000000000..e4ba0f17a025
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11_2/default.nix
@@ -0,0 +1,120 @@
+{
+  stdenv,
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  setuptools,
+  boost,
+  eigen,
+  python,
+  catch,
+  numpy,
+  pytestCheckHook,
+  libxcrypt,
+  makeSetupHook,
+}:
+let
+  setupHook = makeSetupHook {
+    name = "pybind11-setup-hook";
+    substitutions = {
+      out = placeholder "out";
+      pythonInterpreter = python.pythonOnBuildForHost.interpreter;
+      pythonIncludeDir = "${python}/include/python${python.pythonVersion}";
+      pythonSitePackages = "${python}/${python.sitePackages}";
+    };
+  } ./setup-hook.sh;
+in
+buildPythonPackage rec {
+  pname = "pybind11";
+  version = "2.13.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    tag = "v${version}";
+    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+  };
+
+  build-system = [
+    cmake
+    ninja
+    setuptools
+  ];
+
+  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
+  propagatedNativeBuildInputs = [ setupHook ];
+
+  dontUseCmakeBuildDir = true;
+
+  # Don't build tests if not needed, read the doInstallCheck value at runtime
+  preConfigure = ''
+    if [ -n "$doInstallCheck" ]; then
+      cmakeFlagsArray+=("-DBUILD_TESTING=ON")
+    fi
+  '';
+
+  cmakeFlags = [
+    "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
+    "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
+  ]
+  ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [ "-DPYBIND11_CXX_STANDARD=-std=c++17" ];
+
+  postBuild = ''
+    # build tests
+    make -j $NIX_BUILD_CORES
+  '';
+
+  postInstall = ''
+    make install
+    # Symlink the CMake-installed headers to the location expected by setuptools
+    mkdir -p $out/include/${python.libPrefix}
+    ln -sf $out/include/pybind11 $out/include/${python.libPrefix}/pybind11
+  '';
+
+  nativeCheckInputs = [
+    catch
+    numpy
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # require dependencies not available in nixpkgs
+    "tests/test_embed/test_trampoline.py"
+    "tests/test_embed/test_interpreter.py"
+    # numpy changed __repr__ output of numpy dtypes
+    "tests/test_numpy_dtypes.py"
+    # no need to test internal packaging
+    "tests/extra_python_package/test_files.py"
+    # tests that try to parse setuptools stdout
+    "tests/extra_setuptools/test_setuphelper.py"
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # expects KeyError, gets RuntimeError
+    # https://github.com/pybind/pybind11/issues/4243
+    "test_cross_module_exception_translator"
+  ];
+
+  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  meta = with lib; {
+    homepage = "https://github.com/pybind/pybind11";
+    changelog = "https://github.com/pybind/pybind11/blob/${src.rev}/docs/changelog.rst";
+    description = "Seamless operability between C++11 and Python";
+    mainProgram = "pybind11-config";
+    longDescription = ''
+      Pybind11 is a lightweight header-only library that exposes
+      C++ types in Python and vice versa, mainly to create Python
+      bindings of existing C++ code.
+    '';
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      yuriaisaka
+      dotlambda
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/pybind11_2/setup-hook.sh b/pkgs/development/python-modules/pybind11_2/setup-hook.sh
new file mode 100644
index 000000000000..a86eed36f1ec
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11_2/setup-hook.sh
@@ -0,0 +1,12 @@
+# Tell the pybind11 CMake module where to find host platform Python. This is
+# required when cross-compiling.
+pybind11CMakeFlags () {
+  cmakeFlagsArray+=(
+    '-DPYBIND11_PYTHONLIBS_OVERWRITE=OFF'
+    '-DPYTHON_EXECUTABLE=@pythonInterpreter@'
+    '-DPYTHON_INCLUDE_DIR=@pythonIncludeDir@'
+    '-DPYTHON_SITE_PACKAGES=@pythonSitePackages@'
+  )
+}
+
+preConfigureHooks+=(pybind11CMakeFlags)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e722cfc7ae0c..ea29d7b04c7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12533,7 +12533,7 @@ self: super: with self; {
 
   pybigwig = callPackage ../development/python-modules/pybigwig { };
 
-  pybind11 = callPackage ../development/python-modules/pybind11 { };
+  pybind11 = pybind11_2;
 
   pybind11-abseil = callPackage ../development/python-modules/pybind11-abseil { };
 
@@ -12541,6 +12541,8 @@ self: super: with self; {
 
   pybind11-stubgen = callPackage ../development/python-modules/pybind11-stubgen { };
 
+  pybind11_2 = callPackage ../development/python-modules/pybind11_2 { };
+
   pybindgen = callPackage ../development/python-modules/pybindgen { };
 
   pyblackbird = callPackage ../development/python-modules/pyblackbird { };
