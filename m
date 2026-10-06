From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy_1: drop
Date: Tue, 06 Oct 2026 12:33:06 +0000
Message-ID: <570863.patch.2aa494e20897@nixpkgs.nixlore.dev>
In-Reply-To: <570863@nixpkgs.nixlore.dev>
References: <570863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570863/commits/2aa494e2089755909be69a94bb59915c2ca0a3b9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linien-gui/package.nix        |  24 +-
 .../python-modules/blis/default.nix           |   6 -
 .../python-modules/linien-common/default.nix  |  18 --
 pkgs/development/python-modules/numpy/1.nix   | 201 ---------------
 pkgs/development/python-modules/numpy/2.nix   | 235 ------------------
 .../python-modules/numpy/default.nix          | 235 ++++++++++++++++++
 ...e-failing-long-double-test-Rosetta-2.patch |  23 --
 pkgs/top-level/python-aliases.nix             |   2 +
 pkgs/top-level/python-packages.nix            |   6 +-
 9 files changed, 243 insertions(+), 507 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numpy/1.nix
 delete mode 100644 pkgs/development/python-modules/numpy/2.nix
 create mode 100644 pkgs/development/python-modules/numpy/default.nix
 delete mode 100644 pkgs/development/python-modules/numpy/disable-failing-long-double-test-Rosetta-2.patch

diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
index 213c4174db1c..2819eceb7e79 100644
--- a/pkgs/by-name/li/linien-gui/package.nix
+++ b/pkgs/by-name/li/linien-gui/package.nix
@@ -1,26 +1,18 @@
 {
   lib,
-  python3,
+  python3Packages,
   qt5,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      numpy = super.numpy_1;
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "linien-gui";
   pyproject = true;
 
-  inherit (python.pkgs.linien-common) src version;
+  inherit (python3Packages.linien-common) src version;
 
   sourceRoot = "${src.name}/linien-gui";
 
-  build-system = with python.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
   nativeBuildInputs = [
@@ -33,7 +25,7 @@ python.pkgs.buildPythonApplication rec {
     qt5.qtwayland
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3Packages; [
     appdirs
     click
     pyqtgraph
@@ -49,12 +41,6 @@ python.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  passthru = {
-    # Useful for creating .withPackages environments, see NOTE near
-    # `python3Packages.linien-common.meta.broken`.
-    inherit python;
-  };
-
   meta = {
     description = "Graphical user interface of the Linien spectroscopy lock application";
     mainProgram = "linien";
diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
index 27777bd680b9..2d0ed4969304 100644
--- a/pkgs/development/python-modules/blis/default.nix
+++ b/pkgs/development/python-modules/blis/default.nix
@@ -16,7 +16,6 @@
 
   # passthru
   blis,
-  numpy_1,
   gitUpdater,
 }:
 
@@ -87,11 +86,6 @@ buildPythonPackage rec {
   ];
 
   passthru = {
-    tests = {
-      numpy_1 = blis.overridePythonAttrs (old: {
-        numpy = numpy_1;
-      });
-    };
     updateScript = gitUpdater {
       rev-prefix = "release-v";
     };
diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index b599340e0a5a..db55c6476753 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -70,24 +70,6 @@ buildPythonPackage rec {
     #
     # - https://github.com/linien-org/linien/commit/ebbb2276b500a18826d11893bb43699b65692c5e
     # - https://github.com/linien-org/linien/issues/377
-    #
-    # To evaluate this package with python3.withPackages, use:
-    #
-    # pythonEnv = pkgs.linien-gui.passthru.python.withPackages(ps: {
-    #   ps.linien-common
-    #   # Other packages...
-    # });
-    #
-    # NOTE that the above Python environment will use Numpy 1 throughout all
-    # packages wrapped there (see expression in linien-gui), and this may
-    # trigger rebuilds for dependencies that depend on Numpy too. Be ready to
-    # also add more `packageOverrides` to make sure these other dependencies do
-    # build with numpy_1.
-    #
-    # Last NOTE: If you need more packageOverrides besides those provided in
-    # the `linien-gui` expression, beware of:
-    #
-    # - https://github.com/NixOS/nixpkgs/issues/44426
     broken = lib.versionAtLeast numpy.version "2";
   };
 }
diff --git a/pkgs/development/python-modules/numpy/1.nix b/pkgs/development/python-modules/numpy/1.nix
deleted file mode 100644
index c1c9cb2bed6e..000000000000
--- a/pkgs/development/python-modules/numpy/1.nix
+++ /dev/null
@@ -1,201 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchPypi,
-  python,
-  pythonAtLeast,
-  buildPythonPackage,
-  writeTextFile,
-
-  # build-system
-  cython,
-  gfortran,
-  meson-python,
-  mesonEmulatorHook,
-  pkg-config,
-
-  # native dependencies
-  blas,
-  lapack,
-
-  checkPhaseThreadLimitHook,
-
-  # Reverse dependency
-  sage,
-
-  # tests
-  hypothesis,
-  pytest-xdist,
-  pytestCheckHook,
-  setuptools,
-  typing-extensions,
-}:
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-buildPythonPackage (finalAttrs: {
-  pname = "numpy";
-  version = "1.26.4";
-  pyproject = true;
-  disabled = pythonAtLeast "3.13";
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    extension = "tar.gz";
-    hash = "sha256-KgKrqe0S5KxOs+qUIcQgMBoMZGDZgw10qd+H76SRIBA=";
-  };
-
-  patches = [
-    # Disable `numpy/core/tests/test_umath.py::TestComplexFunctions::test_loss_of_precision[complex256]`
-    # on x86_64-darwin because it fails under Rosetta 2 due to issues with trig functions and
-    # 80-bit long double complex numbers.
-    ./disable-failing-long-double-test-Rosetta-2.patch
-  ]
-  # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
-  # Patching of numpy.distutils is needed to prevent it from undoing the
-  # patch to distutils.
-  ++ lib.optionals python.hasDistutilsCxxPatch [ ./numpy-distutils-C++.patch ];
-
-  postPatch = ''
-    # fails with multiple errors because we are not using the pinned setuptools version
-    # see https://github.com/numpy/numpy/blob/v1.25.0/pyproject.toml#L7
-    #   error: option --single-version-externally-managed not recognized
-    #   TypeError: dist must be a Distribution instance
-    rm numpy/core/tests/test_cython.py
-
-    patchShebangs numpy/_build_utils/*.py
-
-    # remove needless reference to full Python path stored in built wheel
-    substituteInPlace numpy/meson.build \
-      --replace 'py.full_path()' "'python'"
-
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=0.29.34,<3.1" Cython \
-      --replace-fail "meson-python>=0.15.0,<0.16.0" "meson-python"
-  '';
-
-  nativeBuildInputs = [
-    cython
-    gfortran
-    meson-python
-    pkg-config
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
-
-  buildInputs = [
-    blas
-    lapack
-  ];
-
-  # Causes `error: argument unused during compilation: '-fno-strict-overflow'` due to `-Werror`.
-  hardeningDisable = lib.optionals stdenv.cc.isClang [ "strictoverflow" ];
-
-  # we default openblas to build with 64 threads
-  # if a machine has more than 64 threads, it will segfault
-  # see https://github.com/OpenMathLib/OpenBLAS/issues/2993
-  preConfigure = ''
-    sed -i 's/-faltivec//' numpy/distutils/system_info.py
-  '';
-
-  preBuild = ''
-    ln -s ${finalAttrs.passthru.cfg} site.cfg
-  '';
-
-  enableParallelBuilding = true;
-
-  nativeCheckInputs = [
-    pytest-xdist
-    pytestCheckHook
-    hypothesis
-    setuptools
-    typing-extensions
-  ];
-
-  propagatedNativeBuildInputs = [
-    checkPhaseThreadLimitHook
-  ];
-
-  preCheck = ''
-    cd "$out"
-  '';
-
-  # https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L180
-  disabledTestMarks = [
-    "slow" # fast test suite
-  ];
-
-  # https://github.com/numpy/numpy/issues/24548
-  disabledTests = [
-    # Tries to import numpy.distutils.msvccompiler, removed in setuptools 74.0
-    "test_api_importable"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isi686 [
-    "test_new_policy" # AssertionError: assert False
-    "test_identityless_reduction_huge_array" # ValueError: Maximum allowed dimension exceeded
-    "test_float_remainder_overflow" # AssertionError: FloatingPointError not raised by divmod
-    "test_int" # AssertionError: selectedintkind(19): expected 16 but got -1
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch32 [
-    "test_impossible_feature_enable" # AssertionError: Failed to generate error
-    "test_features" # AssertionError: Failure Detection
-    "test_new_policy" # AssertionError: assert False
-    "test_identityless_reduction_huge_array" # ValueError: Maximum allowed dimension exceeded
-    "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage object at 0xd1197430>]
-    "test_int" # AssertionError: selectedintkind(19): expected 16 but got -1
-    "test_real" # AssertionError: selectedrealkind(16): expected 10 but got -1
-    "test_quad_precision" # AssertionError: selectedrealkind(32): expected 16 but got -1
-    "test_big_arrays" # ValueError: array is too big; `arr.size * arr.dtype.itemsize` is larger tha...
-    "test_multinomial_pvals_float32" # Failed: DID NOT RAISE <class 'ValueError'>
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    "test_big_arrays" # OOM on a 16G machine
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # can fail on virtualized machines confused over their cpu identity
-    "test_dispatcher"
-  ];
-
-  passthru = {
-    # just for backwards compatibility
-    blas = blas.provider;
-    blasImplementation = blas.implementation;
-    buildConfig = {
-      ${blas.implementation} = {
-        include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
-        library_dirs = "${blas}/lib:${lapack}/lib";
-        runtime_library_dirs = "${blas}/lib:${lapack}/lib";
-        libraries = "lapack,lapacke,blas,cblas";
-      };
-      lapack = {
-        include_dirs = "${lib.getDev lapack}/include";
-        library_dirs = "${lapack}/lib";
-        runtime_library_dirs = "${lapack}/lib";
-      };
-      blas = {
-        include_dirs = "${lib.getDev blas}/include";
-        library_dirs = "${blas}/lib";
-        runtime_library_dirs = "${blas}/lib";
-      };
-    };
-    cfg = writeTextFile {
-      name = "site.cfg";
-      text = lib.generators.toINI { } finalAttrs.finalPackage.buildConfig;
-    };
-    coreIncludeDir = "${finalAttrs.finalPackage}/${python.sitePackages}/numpy/core/include";
-    tests = {
-      inherit sage;
-    };
-  };
-
-  # Disable test
-  # - test_large_file_support: takes a long time and can cause the machine to run out of disk space
-  env.NOSE_EXCLUDE = "test_large_file_support";
-
-  meta = {
-    changelog = "https://github.com/numpy/numpy/releases/tag/v${finalAttrs.version}";
-    description = "Scientific tools for Python";
-    mainProgram = "f2py";
-    homepage = "https://numpy.org/";
-    license = lib.licenses.bsd3;
-  };
-})
diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
deleted file mode 100644
index e06b936414e1..000000000000
--- a/pkgs/development/python-modules/numpy/2.nix
+++ /dev/null
@@ -1,235 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  python,
-  pythonAtLeast,
-  buildPythonPackage,
-  writeTextFile,
-
-  # build-system
-  cython,
-  gfortran,
-  meson-python,
-  mesonEmulatorHook,
-  pkg-config,
-
-  # native dependencies
-  blas,
-  coreutils,
-  lapack,
-
-  checkPhaseThreadLimitHook,
-
-  # Reverse dependency
-  astropy,
-  numba,
-  pandas,
-  sage,
-  xarray,
-
-  # tests
-  hypothesis,
-  pytest-xdist,
-  pytestCheckHook,
-  setuptools,
-  typing-extensions,
-}:
-
-# Verify these are compatible
-assert blas.isILP64 == lapack.isILP64;
-
-buildPythonPackage (finalAttrs: {
-  pname = "numpy";
-  version = "2.5.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "numpy";
-    repo = "numpy";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-ydxCnoWsWc+1z1GT0BGq1APdUGlDx6fTMFNcJZdH+JM=";
-  };
-
-  patches = [
-    # Fix for test failure on i686. Remove with next release.
-    # Upstream report: https://github.com/numpy/numpy/issues/32060
-    # Upstream PR: https://github.com/numpy/numpy/pull/32064
-    (fetchpatch {
-      url = "https://github.com/numpy/numpy/commit/0e1dce62e27f79be9d6552487787a19b7f95cfbf.patch";
-      hash = "sha256-mQjf6y/mLSgx9+G70/r9U3VJg5zIrl/6ANQhpP2LGmg=";
-    })
-  ];
-
-  postPatch = ''
-    # remove needless reference to full Python path stored in built wheel
-    substituteInPlace numpy/meson.build \
-      --replace-fail 'py.full_path()' "'python'"
-
-    # Test_POWER_Features::test_features - FileNotFoundError: [Errno 2] No such file or directory: '/bin/true'
-    substituteInPlace numpy/_core/tests/test_cpu_features.py \
-      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
-  '';
-
-  mesonFlags = [
-    # See https://numpy.org/devdocs/building/blas_lapack.html
-    "-Duse-ilp64=${if blas.isILP64 then "true" else "false"}"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLoongArch64) [
-    # This is required to support CPUs with feature-sets earlier than x86-64-v2
-    # (before 2009). This will still build optimizations for newer features, but
-    # allow for importing with older machines. See:
-    #
-    #  - https://github.com/NixOS/nixpkgs/issues/496822
-    #  - https://numpy.org/devdocs/reference/simd/build-options.html
-    #  - https://github.com/numpy/numpy/issues/31073
-    #
-    # NOTE: It is possible to enable CPU features based upon attributes defined
-    # in `lib/systems/architectures.nix`, but that might trigger tons of
-    # rebuilds on old x86_64 CPU machines, and it will be too complex for
-    # maintenance.
-    (lib.mesonOption "cpu-baseline" "none")
-  ];
-
-  build-system = [
-    cython
-    gfortran
-    meson-python
-    pkg-config
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
-
-  buildInputs = [
-    blas
-    lapack
-  ];
-
-  preBuild = ''
-    ln -s ${finalAttrs.finalPackage.passthru.cfg} site.cfg
-  '';
-
-  enableParallelBuilding = true;
-
-  nativeCheckInputs = [
-    hypothesis
-    pytestCheckHook
-    pytest-xdist
-    setuptools
-    typing-extensions
-  ];
-
-  # Enables any dependent package to easily find numpy.pc via standard
-  # pkg-config call. The `$out/include` symlink matches what's written in the
-  # numpy.pc file.
-  postInstall = ''
-    ln -s $out/${python.sitePackages}/numpy/_core/lib/pkgconfig $out/lib/pkgconfig
-    ln -s ${placeholder "out"}/${finalAttrs.passthru.coreIncludeInnerDir} $out/include
-  '';
-
-  propagatedNativeBuildInputs = [
-    checkPhaseThreadLimitHook
-  ];
-
-  preCheck = ''
-    pushd $out
-    # For numpy-config executable to be available during tests
-    export PATH=$PATH:$out/bin
-  '';
-
-  postCheck = ''
-    popd
-  '';
-
-  # https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L180
-  disabledTestMarks = [
-    "slow" # fast test suite
-  ];
-
-  disabledTests = [
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch32 [
-    # https://github.com/numpy/numpy/issues/24548
-    "test_impossible_feature_enable" # AssertionError: Failed to generate error
-    "test_features" # AssertionError: Failure Detection
-    "test_new_policy" # AssertionError: assert False
-    "test_identityless_reduction_huge_array" # ValueError: Maximum allowed dimension exceeded
-    "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage object at 0xd1197430>]
-    "test_int" # AssertionError: selectedintkind(19): expected 16 but got -1
-    "test_real" # AssertionError: selectedrealkind(16): expected 10 but got -1
-    "test_quad_precision" # AssertionError: selectedrealkind(32): expected 16 but got -1
-    "test_big_arrays" # ValueError: array is too big; `arr.size * arr.dtype.itemsize` is larger tha...
-    "test_multinomial_pvals_float32" # Failed: DID NOT RAISE <class 'ValueError'>
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
-    "test_floor_division_errors" # FloatingPointError: invalid value encountered in floor_divide
-    "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage ...>]
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # AssertionError: (np.int64(0), np.longdouble('9.9999999999999994515e-21'), np.longdouble('3.9696755572509052902e+20'), 'arctanh')
-    "test_loss_of_precision"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
-    # https://github.com/numpy/numpy/issues/29918
-    "test_sq_cases"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform ? gcc.arch) [
-    # remove if https://github.com/numpy/numpy/issues/27460 is resolved
-    "test_validate_transcendentals"
-  ];
-
-  passthru = {
-    # just for backwards compatibility
-    blas = blas.provider;
-    blasImplementation = blas.implementation;
-    buildConfig = {
-      ${blas.implementation} = {
-        include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
-        library_dirs = "${blas}/lib:${lapack}/lib";
-        runtime_library_dirs = "${blas}/lib:${lapack}/lib";
-        libraries = "lapack,lapacke,blas,cblas";
-      };
-      lapack = {
-        include_dirs = "${lib.getDev lapack}/include";
-        library_dirs = "${lapack}/lib";
-        runtime_library_dirs = "${lapack}/lib";
-      };
-      blas = {
-        include_dirs = "${lib.getDev blas}/include";
-        library_dirs = "${blas}/lib";
-        runtime_library_dirs = "${blas}/lib";
-      };
-    };
-    cfg = writeTextFile {
-      name = "site.cfg";
-      text = lib.generators.toINI { } finalAttrs.finalPackage.buildConfig;
-    };
-    # Need to be defined with two variables for postInstall to use `placeholder
-    # "out"` where here we have to use `${finalAttrs.finalPackage}`, that would
-    # cause infinite recursion if used in postInstall too.
-    coreIncludeInnerDir = "${python.sitePackages}/numpy/_core/include";
-    coreIncludeDir = "${finalAttrs.finalPackage}/${finalAttrs.finalPackage.passthru.coreIncludeInnerDir}";
-    tests = {
-      # NOTE: It is important to check these central dependent packages when
-      # issuing Numpy PRs and especially version bumps (even minor version
-      # bumps) - evidently these have caused issues in staging-next in the
-      # past.
-      inherit
-        astropy
-        numba
-        pandas
-        sage
-        xarray
-        ;
-    };
-  };
-
-  meta = {
-    changelog = "https://github.com/numpy/numpy/releases/tag/${finalAttrs.src.tag}";
-    description = "Scientific tools for Python";
-    homepage = "https://numpy.org/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
new file mode 100644
index 000000000000..e06b936414e1
--- /dev/null
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -0,0 +1,235 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  python,
+  pythonAtLeast,
+  buildPythonPackage,
+  writeTextFile,
+
+  # build-system
+  cython,
+  gfortran,
+  meson-python,
+  mesonEmulatorHook,
+  pkg-config,
+
+  # native dependencies
+  blas,
+  coreutils,
+  lapack,
+
+  checkPhaseThreadLimitHook,
+
+  # Reverse dependency
+  astropy,
+  numba,
+  pandas,
+  sage,
+  xarray,
+
+  # tests
+  hypothesis,
+  pytest-xdist,
+  pytestCheckHook,
+  setuptools,
+  typing-extensions,
+}:
+
+# Verify these are compatible
+assert blas.isILP64 == lapack.isILP64;
+
+buildPythonPackage (finalAttrs: {
+  pname = "numpy";
+  version = "2.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "numpy";
+    repo = "numpy";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-ydxCnoWsWc+1z1GT0BGq1APdUGlDx6fTMFNcJZdH+JM=";
+  };
+
+  patches = [
+    # Fix for test failure on i686. Remove with next release.
+    # Upstream report: https://github.com/numpy/numpy/issues/32060
+    # Upstream PR: https://github.com/numpy/numpy/pull/32064
+    (fetchpatch {
+      url = "https://github.com/numpy/numpy/commit/0e1dce62e27f79be9d6552487787a19b7f95cfbf.patch";
+      hash = "sha256-mQjf6y/mLSgx9+G70/r9U3VJg5zIrl/6ANQhpP2LGmg=";
+    })
+  ];
+
+  postPatch = ''
+    # remove needless reference to full Python path stored in built wheel
+    substituteInPlace numpy/meson.build \
+      --replace-fail 'py.full_path()' "'python'"
+
+    # Test_POWER_Features::test_features - FileNotFoundError: [Errno 2] No such file or directory: '/bin/true'
+    substituteInPlace numpy/_core/tests/test_cpu_features.py \
+      --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
+  '';
+
+  mesonFlags = [
+    # See https://numpy.org/devdocs/building/blas_lapack.html
+    "-Duse-ilp64=${if blas.isILP64 then "true" else "false"}"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLoongArch64) [
+    # This is required to support CPUs with feature-sets earlier than x86-64-v2
+    # (before 2009). This will still build optimizations for newer features, but
+    # allow for importing with older machines. See:
+    #
+    #  - https://github.com/NixOS/nixpkgs/issues/496822
+    #  - https://numpy.org/devdocs/reference/simd/build-options.html
+    #  - https://github.com/numpy/numpy/issues/31073
+    #
+    # NOTE: It is possible to enable CPU features based upon attributes defined
+    # in `lib/systems/architectures.nix`, but that might trigger tons of
+    # rebuilds on old x86_64 CPU machines, and it will be too complex for
+    # maintenance.
+    (lib.mesonOption "cpu-baseline" "none")
+  ];
+
+  build-system = [
+    cython
+    gfortran
+    meson-python
+    pkg-config
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  preBuild = ''
+    ln -s ${finalAttrs.finalPackage.passthru.cfg} site.cfg
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+    pytest-xdist
+    setuptools
+    typing-extensions
+  ];
+
+  # Enables any dependent package to easily find numpy.pc via standard
+  # pkg-config call. The `$out/include` symlink matches what's written in the
+  # numpy.pc file.
+  postInstall = ''
+    ln -s $out/${python.sitePackages}/numpy/_core/lib/pkgconfig $out/lib/pkgconfig
+    ln -s ${placeholder "out"}/${finalAttrs.passthru.coreIncludeInnerDir} $out/include
+  '';
+
+  propagatedNativeBuildInputs = [
+    checkPhaseThreadLimitHook
+  ];
+
+  preCheck = ''
+    pushd $out
+    # For numpy-config executable to be available during tests
+    export PATH=$PATH:$out/bin
+  '';
+
+  postCheck = ''
+    popd
+  '';
+
+  # https://github.com/numpy/numpy/blob/a277f6210739c11028f281b8495faf7da298dbef/numpy/_pytesttester.py#L180
+  disabledTestMarks = [
+    "slow" # fast test suite
+  ];
+
+  disabledTests = [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch32 [
+    # https://github.com/numpy/numpy/issues/24548
+    "test_impossible_feature_enable" # AssertionError: Failed to generate error
+    "test_features" # AssertionError: Failure Detection
+    "test_new_policy" # AssertionError: assert False
+    "test_identityless_reduction_huge_array" # ValueError: Maximum allowed dimension exceeded
+    "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage object at 0xd1197430>]
+    "test_int" # AssertionError: selectedintkind(19): expected 16 but got -1
+    "test_real" # AssertionError: selectedrealkind(16): expected 10 but got -1
+    "test_quad_precision" # AssertionError: selectedrealkind(32): expected 16 but got -1
+    "test_big_arrays" # ValueError: array is too big; `arr.size * arr.dtype.itemsize` is larger tha...
+    "test_multinomial_pvals_float32" # Failed: DID NOT RAISE <class 'ValueError'>
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+    "test_floor_division_errors" # FloatingPointError: invalid value encountered in floor_divide
+    "test_unary_spurious_fpexception" # AssertionError: Got warnings: [<warnings.WarningMessage ...>]
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # AssertionError: (np.int64(0), np.longdouble('9.9999999999999994515e-21'), np.longdouble('3.9696755572509052902e+20'), 'arctanh')
+    "test_loss_of_precision"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
+    # https://github.com/numpy/numpy/issues/29918
+    "test_sq_cases"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform ? gcc.arch) [
+    # remove if https://github.com/numpy/numpy/issues/27460 is resolved
+    "test_validate_transcendentals"
+  ];
+
+  passthru = {
+    # just for backwards compatibility
+    blas = blas.provider;
+    blasImplementation = blas.implementation;
+    buildConfig = {
+      ${blas.implementation} = {
+        include_dirs = "${lib.getDev blas}/include:${lib.getDev lapack}/include";
+        library_dirs = "${blas}/lib:${lapack}/lib";
+        runtime_library_dirs = "${blas}/lib:${lapack}/lib";
+        libraries = "lapack,lapacke,blas,cblas";
+      };
+      lapack = {
+        include_dirs = "${lib.getDev lapack}/include";
+        library_dirs = "${lapack}/lib";
+        runtime_library_dirs = "${lapack}/lib";
+      };
+      blas = {
+        include_dirs = "${lib.getDev blas}/include";
+        library_dirs = "${blas}/lib";
+        runtime_library_dirs = "${blas}/lib";
+      };
+    };
+    cfg = writeTextFile {
+      name = "site.cfg";
+      text = lib.generators.toINI { } finalAttrs.finalPackage.buildConfig;
+    };
+    # Need to be defined with two variables for postInstall to use `placeholder
+    # "out"` where here we have to use `${finalAttrs.finalPackage}`, that would
+    # cause infinite recursion if used in postInstall too.
+    coreIncludeInnerDir = "${python.sitePackages}/numpy/_core/include";
+    coreIncludeDir = "${finalAttrs.finalPackage}/${finalAttrs.finalPackage.passthru.coreIncludeInnerDir}";
+    tests = {
+      # NOTE: It is important to check these central dependent packages when
+      # issuing Numpy PRs and especially version bumps (even minor version
+      # bumps) - evidently these have caused issues in staging-next in the
+      # past.
+      inherit
+        astropy
+        numba
+        pandas
+        sage
+        xarray
+        ;
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/numpy/numpy/releases/tag/${finalAttrs.src.tag}";
+    description = "Scientific tools for Python";
+    homepage = "https://numpy.org/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/development/python-modules/numpy/disable-failing-long-double-test-Rosetta-2.patch b/pkgs/development/python-modules/numpy/disable-failing-long-double-test-Rosetta-2.patch
deleted file mode 100644
index 3e446745f58c..000000000000
--- a/pkgs/development/python-modules/numpy/disable-failing-long-double-test-Rosetta-2.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/numpy/core/tests/test_umath.py b/numpy/core/tests/test_umath.py
-index 6951d41e4..eefe86ad4 100644
---- a/numpy/core/tests/test_umath.py
-+++ b/numpy/core/tests/test_umath.py
-@@ -4180,7 +4180,17 @@ def test_against_cmath(self):
-     )
-     @pytest.mark.xfail(IS_MUSL, reason="gh23049")
-     @pytest.mark.xfail(IS_WASM, reason="doesn't work")
--    @pytest.mark.parametrize('dtype', [np.complex64, np.complex_, np.longcomplex])
-+    @pytest.mark.parametrize('dtype', [
-+        np.complex64,
-+        np.complex_,
-+        pytest.param(
-+            np.longcomplex,
-+            marks=pytest.mark.skipif(
-+                sys.platform == "darwin" and platform.machine() == "x86_64",
-+                reason="doesn’t work under Rosetta 2",
-+            ),
-+        ),
-+    ])
-     def test_loss_of_precision(self, dtype):
-         """Check loss of precision in complex arc* functions"""
- 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 838b6ef2a9a1..6003d3d7463e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -457,6 +457,8 @@ mapAliases {
   nonbloat-db = throw "nonbloat-db has been removed because the upstream project was archived."; # added 2025-05-16
   nptyping = throw "nptyping has been removed because it was broken, unmaintained upstream, and unused."; # added 2025-08-29
   Nuitka = throw "'Nuitka' has been renamed to/replaced by 'nuitka'"; # Converted to throw 2025-10-29
+  numpy_1 = throw "'numpy_1' has been deprecated in favor of 'numpy', as an old unmaintained version."; # added 2026-10-06
+  numpy_2 = warnAlias "'numpy_2' has been renamed to 'numpy'"; # added 2026-10-06
   oauth2 = throw "oauth2 has been removed as it is unmaintained"; # added 2025-05-16
   oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
   objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b8e2496e56a..1d0d3990d4ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12305,7 +12305,7 @@ self: super: with self; {
 
   numkong = callPackage ../development/python-modules/numkong { };
 
-  numpy = numpy_2;
+  numpy = callPackage ../development/python-modules/numpy { };
 
   numpy-financial = callPackage ../development/python-modules/numpy-financial { };
 
@@ -12317,10 +12317,6 @@ self: super: with self; {
 
   numpy-typing-compat = callPackage ../development/python-modules/numpy-typing-compat { };
 
-  numpy_1 = callPackage ../development/python-modules/numpy/1.nix { };
-
-  numpy_2 = callPackage ../development/python-modules/numpy/2.nix { };
-
   numpydoc = callPackage ../development/python-modules/numpydoc { };
 
   numpyro = callPackage ../development/python-modules/numpyro { };
