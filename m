From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymatgen{,-core}: update
Date: Sun, 17 May 2026 06:58:54 +0000
Message-ID: <521171.patch.c5651f92912a@nixpkgs.nixlore.dev>
In-Reply-To: <521171@nixpkgs.nixlore.dev>
References: <521171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521171/commits/c5651f92912aab13e3c6f83cf67116e85d6998fe
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatgen-core/default.nix  | 159 ++++++++++++++++++
 .../python-modules/pymatgen/default.nix       | 130 +-------------
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 167 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymatgen-core/default.nix

diff --git a/pkgs/development/python-modules/pymatgen-core/default.nix b/pkgs/development/python-modules/pymatgen-core/default.nix
new file mode 100644
index 000000000000..ec594277eedf
--- /dev/null
+++ b/pkgs/development/python-modules/pymatgen-core/default.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # nativeBuildInputs
+  cython,
+  glibcLocales,
+
+  # dependencies
+  bibtexparser,
+  joblib,
+  matplotlib,
+  monty,
+  networkx,
+  numpy,
+  orjson,
+  palettable,
+  pandas,
+  plotly,
+  pybtex,
+  requests,
+  ruamel-yaml,
+  scipy,
+  spglib,
+  sympy,
+  tabulate,
+  tqdm,
+  uncertainties,
+  lxml,
+
+  # optional-dependencies
+  netcdf4,
+  ase,
+  numba,
+  vtk,
+
+  # tests
+  addBinToPathHook,
+  moyopy,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pymatgen-core";
+  version = "2026.4.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "materialsproject";
+    repo = "pymatgen-core";
+    tag = "v${version}";
+    hash = "sha256-pQVrQ6sniBYmRDCJT+gwHwbfJYjLhiAatgazQcUD07o=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    cython
+    glibcLocales
+  ];
+
+  dependencies = [
+    bibtexparser
+    joblib
+    matplotlib
+    monty
+    networkx
+    numpy
+    orjson
+    palettable
+    pandas
+    plotly
+    pybtex
+    requests
+    ruamel-yaml
+    scipy
+    spglib
+    sympy
+    tabulate
+    tqdm
+    uncertainties
+    lxml
+  ];
+
+  optional-dependencies = {
+    abinit = [ netcdf4 ];
+    ase = [ ase ];
+    electronic_structure = [
+      # fdint
+    ];
+    mlp = [
+      # chgnet
+      # matgl
+    ];
+    numba = [ numba ];
+    vis = [ vtk ];
+  };
+
+  pythonImportsCheck = [ "pymatgen.core" ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    moyopy
+    pytestCheckHook
+    pytest-xdist
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  preCheck =
+    # ensure tests can find these
+    ''
+      export PMG_TEST_FILES_DIR="$(realpath ./test-files)"
+    ''
+    # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export MPLBACKEND="Agg"
+    '';
+
+  disabledTests = [
+    # Flaky
+    "test_numerical_eos_values"
+    "test_pca"
+    "test_static_si_no_kgrid"
+    "test_thermal_conductivity"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # AttributeError: 'NoneType' object has no attribute 'items'
+    "test_mean_field"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # attempt to insert nil object from objects[1]
+    "test_timer_10_2_7"
+    "test_timer"
+  ];
+
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Crash when running the pmg command
+    # Critical error: required built-in appearance SystemAppearance not found
+    "tests/cli/test_pmg_plot.py"
+
+    # attempt to insert nil object from objects[1]
+    # https://github.com/materialsproject/pymatgen/issues/4452
+    "tests/io/abinit/test_abitimer.py"
+  ];
+
+  meta = {
+    description = "Robust materials analysis code that defines core object representations for structures and molecules";
+    homepage = "https://pymatgen.org/";
+    changelog = "https://github.com/materialsproject/pymatgen/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psyanticy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index a8aacff33e8d..fe8afdb9084a 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -1,155 +1,37 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
   setuptools,
-
-  # nativeBuildInputs
   cython,
-  glibcLocales,
 
   # dependencies
-  bibtexparser,
-  joblib,
-  matplotlib,
-  monty,
-  networkx,
-  numpy,
-  orjson,
-  palettable,
-  pandas,
-  plotly,
-  pybtex,
-  requests,
-  ruamel-yaml,
-  scipy,
-  spglib,
-  sympy,
-  tabulate,
-  tqdm,
-  uncertainties,
-
-  # optional-dependencies
-  netcdf4,
-  ase,
-  numba,
-  vtk,
-
-  # tests
-  addBinToPathHook,
-  moyopy,
-  pytest-xdist,
-  pytestCheckHook,
+  pymatgen-core,
 }:
 
 buildPythonPackage rec {
   pname = "pymatgen";
-  version = "2025.10.7";
+  version = "2026.5.4";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "materialsproject";
     repo = "pymatgen";
     tag = "v${version}";
-    hash = "sha256-pbnWSmU2rtqUbjZBmzJz3HE1t5zZTJv7HSfrcVUFxmU=";
+    hash = "sha256-BT50dhPI5/g3/a6jwLen5uOcpTTAfzAzlo5erUnqnZ8=";
   };
 
-  build-system = [ setuptools ];
-
-  nativeBuildInputs = [
+  build-system = [
+    setuptools
     cython
-    glibcLocales
-  ];
-
-  dependencies = [
-    bibtexparser
-    joblib
-    matplotlib
-    monty
-    networkx
-    numpy
-    orjson
-    palettable
-    pandas
-    plotly
-    pybtex
-    requests
-    ruamel-yaml
-    scipy
-    spglib
-    sympy
-    tabulate
-    tqdm
-    uncertainties
   ];
 
-  optional-dependencies = {
-    abinit = [ netcdf4 ];
-    ase = [ ase ];
-    electronic_structure = [
-      # fdint
-    ];
-    mlp = [
-      # chgnet
-      # matgl
-    ];
-    numba = [ numba ];
-    vis = [ vtk ];
-  };
+  dependencies = [ pymatgen-core ];
 
   pythonImportsCheck = [ "pymatgen" ];
 
-  nativeCheckInputs = [
-    addBinToPathHook
-    moyopy
-    pytestCheckHook
-    pytest-xdist
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  preCheck =
-    # ensure tests can find these
-    ''
-      export PMG_TEST_FILES_DIR="$(realpath ./tests/files)"
-    ''
-    # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      export MPLBACKEND="Agg"
-    '';
-
-  disabledTests = [
-    # Flaky
-    "test_numerical_eos_values"
-    "test_pca"
-    "test_static_si_no_kgrid"
-    "test_thermal_conductivity"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # AttributeError: 'NoneType' object has no attribute 'items'
-    "test_mean_field"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # attempt to insert nil object from objects[1]
-    "test_timer_10_2_7"
-    "test_timer"
-  ];
-
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Crash when running the pmg command
-    # Critical error: required built-in appearance SystemAppearance not found
-    "tests/cli/test_pmg_plot.py"
-
-    # attempt to insert nil object from objects[1]
-    # https://github.com/materialsproject/pymatgen/issues/4452
-    "tests/io/abinit/test_abitimer.py"
-  ];
-
   meta = {
     description = "Robust materials analysis code that defines core object representations for structures and molecules";
     homepage = "https://pymatgen.org/";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ec0db49583a..216ea4280eae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14388,6 +14388,8 @@ self: super: with self; {
 
   pymatgen = callPackage ../development/python-modules/pymatgen { };
 
+  pymatgen-core = callPackage ../development/python-modules/pymatgen-core { };
+
   pymatreader = callPackage ../development/python-modules/pymatreader { };
 
   pymatting = callPackage ../development/python-modules/pymatting { };
