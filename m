From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pybind11_3: init at 3.0.1
Date: Fri, 29 Aug 2025 08:35:22 +0000
Message-ID: <438171.patch.95f87ff90266@nixpkgs.nixlore.dev>
In-Reply-To: <438171@nixpkgs.nixlore.dev>
References: <438171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438171/commits/95f87ff90266d91ba587eff26e165a31fbe411a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pybind/pybind11/compare/v2.13.6...v3.0.1

Changelog: https://github.com/pybind/pybind11/releases/tag/v3.0.1

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 .../python-modules/pybind11_3/default.nix     | 153 ++++++++++++++++++
 .../python-modules/pybind11_3/setup-hook.sh   |  12 ++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 167 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybind11_3/default.nix
 create mode 100644 pkgs/development/python-modules/pybind11_3/setup-hook.sh

diff --git a/pkgs/development/python-modules/pybind11_3/default.nix b/pkgs/development/python-modules/pybind11_3/default.nix
new file mode 100644
index 000000000000..dcc0651942af
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11_3/default.nix
@@ -0,0 +1,153 @@
+{
+  stdenv,
+  lib,
+  makeSetupHook,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  ninja,
+  scikit-build-core,
+
+  # cmakeFlags
+  boost,
+  eigen,
+
+  # tests
+  catch2,
+  numpy,
+  pytestCheckHook,
+
+  pytest,
+  pybind11_3,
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
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11";
+    tag = "v${version}";
+    hash = "sha256-ZiwNGsE1FOkhnWv/1ib1akhQ4FZvrXRCDnnBZoPp6r4=";
+  };
+
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
+  ];
+
+  buildInputs = [
+    boost
+
+    # Used only for building tests, something we do even when cross compiling
+    catch2
+
+    eigen
+  ];
+
+  propagatedNativeBuildInputs = [ setupHook ];
+
+  dontUseCmakeBuildDir = true;
+
+  env = {
+    SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" [
+      # Always build tests, because even when cross compiling building the tests
+      # is another confirmation that everything is OK.
+      (lib.cmakeBool "BUILD_TESTING" true)
+
+      # From some reason this is needed for tests
+      (lib.cmakeBool "PYBIND11_NOPYTHON" false)
+    ];
+  };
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
+  doCheck = false;
+
+  hardeningDisable = lib.optional stdenv.hostPlatform.isMusl "fortify";
+
+  passthru = {
+    tests.pytest = buildPythonPackage {
+      pname = "pybind11_tests";
+      inherit version src;
+      pyproject = true;
+
+      sourceRoot = "${src.name}/tests";
+
+      buildInputs = [
+        pybind11_3
+      ]
+      ++ buildInputs;
+
+      inherit build-system dontUseCmakeBuildDir;
+
+      dependencies = [ pytest ];
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/pybind/pybind11";
+    changelog = "https://github.com/pybind/pybind11/blob/${src.rev}/docs/changelog.rst";
+    description = "Seamless operability between C++11 and Python";
+    mainProgram = "pybind11-config";
+    longDescription = ''
+      Pybind11 is a lightweight header-only library that exposes
+      C++ types in Python and vice versa, mainly to create Python
+      bindings of existing C++ code.
+    '';
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      yuriaisaka
+      dotlambda
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/pybind11_3/setup-hook.sh b/pkgs/development/python-modules/pybind11_3/setup-hook.sh
new file mode 100644
index 000000000000..a86eed36f1ec
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11_3/setup-hook.sh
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
index ea29d7b04c7a..cadc2ec3c806 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12543,6 +12543,8 @@ self: super: with self; {
 
   pybind11_2 = callPackage ../development/python-modules/pybind11_2 { };
 
+  pybind11_3 = callPackage ../development/python-modules/pybind11_3 { };
+
   pybindgen = callPackage ../development/python-modules/pybindgen { };
 
   pyblackbird = callPackage ../development/python-modules/pyblackbird { };
