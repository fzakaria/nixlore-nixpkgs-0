From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.emerge: init at 2.8.1
Date: Tue, 28 Jul 2026 11:23:44 +0000
Message-ID: <546633.patch.88d88d6c4c84@nixpkgs.nixlore.dev>
In-Reply-To: <546633@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633/commits/88d88d6c4c8403fbba0bb3d507dff08cccf98c21
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 .../python-modules/emerge/default.nix         | 157 ++++++++++++++++++
 .../python-modules/emerge/tests/default.nix   |  69 ++++++++
 .../emerge/tests/first-simulation.py          |  40 +++++
 .../emerge/tests/resonant-cavity.py           |  36 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 5 files changed, 304 insertions(+)
 create mode 100644 pkgs/development/python-modules/emerge/default.nix
 create mode 100644 pkgs/development/python-modules/emerge/tests/default.nix
 create mode 100644 pkgs/development/python-modules/emerge/tests/first-simulation.py
 create mode 100644 pkgs/development/python-modules/emerge/tests/resonant-cavity.py

diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
new file mode 100644
index 000000000000..810182d8afbb
--- /dev/null
+++ b/pkgs/development/python-modules/emerge/default.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+
+  cudaPackages,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  emsutil,
+  gmsh,
+  joblib,
+  loguru,
+  matplotlib,
+  mkl,
+  msgpack,
+  msgpack-numpy,
+  numba,
+  numpy,
+  psutil,
+  pyvista,
+  scipy,
+
+  # optional-dependencies
+  cupy,
+  nvmath-python,
+  ezdxf,
+  pygerber,
+  #scikit-umfpack,
+
+  # tests
+  callPackage,
+
+  cudaSupport ? config.cudaSupport,
+}:
+
+let
+  # NOTE:
+  # `nvmath.bindings.cudss.AlgType` has been removed in newer versions of
+  # `nvmath-python`, but `emerge` still uses it. See:
+  #   - https://docs.nvidia.com/cuda/nvmath-python/latest/bindings/generated/nvmath.bindings.cudss.AlgType.html
+  #   - https://docs.nvidia.com/cuda/nvmath-python/1.0.0/release-notes.html
+  nvmath-python' = nvmath-python.overrideAttrs rec {
+    version = "0.9.0";
+    src = fetchFromGitHub {
+      owner = "NVIDIA";
+      repo = "nvmath-python";
+      tag = "v${version}";
+      hash = "sha256-sIVvehCmkPvpPbHxhUPbKZ1cHnHTSlrgBHKSsHbUJPg=";
+    };
+    pythonRelaxDeps = [
+      "cuda-core"
+    ];
+  };
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "emerge";
+  version = "2.8.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "EMerge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TArhxtPAGEmPI4L+/pgy+RhV9atAZ5Ig0TkUDoV+eXQ=";
+  };
+
+  postPatch = ''
+    # TODO: get from pypi?
+    # https://pypi.org/project/mkl
+    sed -i '/mkl!=2024.0;/d' pyproject.toml
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    emsutil
+    gmsh
+    joblib
+    loguru
+    matplotlib
+    msgpack
+    msgpack-numpy
+    numba
+    numpy
+    psutil
+    pyvista
+    scipy
+  ]
+  ++ lib.optionals cudaSupport finalAttrs.passthru.optional-dependencies.cudss;
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isx86_64 [
+      mkl
+    ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.libcudss
+    ];
+
+  optional-dependencies = {
+    cudss = [
+      cupy
+      cudaPackages.libcudss
+      nvmath-python'
+    ];
+    dxf = [
+      ezdxf
+    ];
+    gerber = [
+      pygerber
+    ];
+    umfpack = [
+      #scikit-umfpack # TODO: package
+    ];
+  };
+
+  pythonRelaxDeps = [
+    "gmsh"
+    "numpy"
+  ];
+
+  pythonImportsCheck = [
+    "emerge"
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  passthru = {
+    inherit
+      cudaSupport
+      ;
+
+    tests = callPackage ./tests { };
+  };
+
+  meta = {
+    description = "Electromagnetic field computation program";
+    homepage = "https://github.com/FennisRobert/EMerge";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/development/python-modules/emerge/tests/default.nix b/pkgs/development/python-modules/emerge/tests/default.nix
new file mode 100644
index 000000000000..7604fbd4037c
--- /dev/null
+++ b/pkgs/development/python-modules/emerge/tests/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  runCommand,
+  python,
+  writableTmpDirAsHomeHook,
+  xvfb-run,
+  pkgs,
+}:
+
+let
+  testRoot = ./.;
+  fs = lib.fileset;
+
+  testFiles = lib.pipe testRoot [
+    (fs.fileFilter (file: file.hasExt "py"))
+    (fs.toList)
+  ];
+
+  brokenTests = [
+    # FIX:
+    # scipy.sparse.linalg._eigen.arpack.arpack.ArpackNoConvergence: ARPACK
+    # error -1: No convergence (20221 iterations, 1/3 eigenvectors converged)
+    ./resonant-cavity.py
+  ];
+
+  # /path/to/foo.py -> "foo"
+  nameOf = file: lib.removeSuffix ".py" (lib.baseNameOf file);
+
+  mkTest =
+    file:
+    runCommand "test-${nameOf file}"
+      {
+        nativeBuildInputs =
+          let
+            pyEnv = python.withPackages (ps: with ps; [ emerge ]);
+
+            # Since we're calling this file using python's `callPackage`, it tries to use
+            # `python3Packages.mesa` rather than the toplevel one. However, the former has
+            # been removed because it's broken.
+            #
+            # As a workaround, we're getting the toplevel `mesa` through `pkgs`.
+            mesa = pkgs.mesa;
+          in
+          [
+            pyEnv
+            writableTmpDirAsHomeHook
+            xvfb-run
+            mesa.llvmpipeHook # OpenGL context
+          ];
+
+        env.EMERGE_MP_SOLVER = lib.optionalString python.pkgs.emerge.cudaSupport "CUDSS";
+        env.NUMBA_DISABLE_JIT = 1; # quite slow and won't be cached anyways
+
+        meta.broken = lib.elem file brokenTests;
+      }
+      ''
+        xvfb-run python ${file}
+        mkdir -p $out
+        cp *.png $out
+      '';
+
+  testAttrs = lib.listToAttrs (
+    map (file: {
+      name = nameOf file;
+      value = mkTest file;
+    }) testFiles
+  );
+in
+testAttrs
diff --git a/pkgs/development/python-modules/emerge/tests/first-simulation.py b/pkgs/development/python-modules/emerge/tests/first-simulation.py
new file mode 100644
index 000000000000..19363f3eddd7
--- /dev/null
+++ b/pkgs/development/python-modules/emerge/tests/first-simulation.py
@@ -0,0 +1,40 @@
+import emerge as em
+
+mm = 0.001  # Define a millimeter
+wg_width = 22.86 * mm  # Width of WR90 waveguide
+wg_height = 10.16 * mm  # Height of WR90 waveguide
+wg_length = 50 * mm  # Arbitrary length
+
+model = em.Simulation("MyFirstModel")
+
+box = em.geo.Box(wg_width, wg_length, wg_height)
+
+model.commit_geometry()
+
+model.view(screenshot="001-01.png", off_screen=True)
+
+model.mw.set_frequency_range(8e9, 10e9, 21)
+
+model.generate_mesh()
+
+model.view(plot_mesh=True, screenshot="001-02.png", off_screen=True)
+
+port1 = model.mw.bc.RectangularWaveguide(box.front, 1)
+port2 = model.mw.bc.RectangularWaveguide(box.back, 2)
+
+fdata = model.mw.run_sweep()
+
+freqs = fdata.scalar.grid.freq
+S11 = fdata.scalar.grid.S(1, 1)
+S21 = fdata.scalar.grid.S(2, 1)
+
+from emerge.plot import plot_sp
+
+plot_sp(
+    freqs,
+    [S11, S21],
+    labels=["S11", "S21"],
+    dblim=[-60, 3],
+    show_plot=False,
+    filename="001-03.png",
+)
diff --git a/pkgs/development/python-modules/emerge/tests/resonant-cavity.py b/pkgs/development/python-modules/emerge/tests/resonant-cavity.py
new file mode 100644
index 000000000000..bdbc9560a9a6
--- /dev/null
+++ b/pkgs/development/python-modules/emerge/tests/resonant-cavity.py
@@ -0,0 +1,36 @@
+import emerge as em
+import numpy as np
+
+model = em.Simulation("ResonanceCavity")
+cm = 0.01
+width = 6 * cm
+height = 2 * cm
+length = 10 * cm
+Nmodes = 3  # Amount of modes to solve for
+f = 2e9  # First eigenfreq at around 21GHz
+
+box = em.geo.Box(width, length, height, alignment=em.CENTER)
+model.commit_geometry()
+
+model.mw.set_frequency(f)
+model.mw.set_resolution(0.1)
+model.generate_mesh()
+model.view(plot_mesh=True, screenshot="002-01.png", off_screen=True)
+
+data = model.mw.eigenmode(f, nmodes=Nmodes)
+# Example: Access the eigenfrequency of the first solution
+field = data.field[0]
+print(f"Frequency = {field.freq / 1e9:.2f} GHz")
+# 2.91GHz
+
+model.display.add_field(
+    field.cutplane(ds=0.05 * cm, z=0).scalar("Ez", "real"), cmap="rainbow"
+)
+model.display.add_field(
+    field.cutplane(ds=0.05 * cm, z=height / 3).scalar("Ez", "real"), cmap="rainbow"
+)
+model.display.add_field(
+    field.cutplane(ds=0.05 * cm, z=-height / 3).scalar("Ez", "real"), cmap="rainbow"
+)
+model.display.populate()
+model.display.show(screenshot="002-02.png", off_screen=True)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa62be3087ed..c289159cd9bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5405,6 +5405,8 @@ self: super: with self; {
 
   emcee = callPackage ../development/python-modules/emcee { };
 
+  emerge = callPackage ../development/python-modules/emerge { };
+
   emmiai-noether = callPackage ../development/python-modules/emmiai-noether { };
 
   emoji = callPackage ../development/python-modules/emoji { };
