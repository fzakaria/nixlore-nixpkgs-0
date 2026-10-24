From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lenstronomy: init at 1.14.2
Date: Sat, 24 Oct 2026 10:33:26 +0000
Message-ID: <578273.patch.812d8c90742c@nixpkgs.nixlore.dev>
In-Reply-To: <578273@nixpkgs.nixlore.dev>
References: <578273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578273/commits/812d8c90742c1bc23732ad9b804506e2ac69449f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/lenstronomy/default.nix    | 149 ++++++++++++++++++
 .../lenstronomy/lazy-import-jampy.patch       |  40 +++++
 .../lenstronomy/numpy-2.5-compat.patch        |  61 +++++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 252 insertions(+)
 create mode 100644 pkgs/development/python-modules/lenstronomy/default.nix
 create mode 100644 pkgs/development/python-modules/lenstronomy/lazy-import-jampy.patch
 create mode 100644 pkgs/development/python-modules/lenstronomy/numpy-2.5-compat.patch

diff --git a/pkgs/development/python-modules/lenstronomy/default.nix b/pkgs/development/python-modules/lenstronomy/default.nix
new file mode 100644
index 000000000000..98cb63a9f9c1
--- /dev/null
+++ b/pkgs/development/python-modules/lenstronomy/default.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  python,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  astropy,
+  corner,
+  h5py,
+  matplotlib,
+  mpmath,
+  multiprocess,
+  numba,
+  numpy,
+  pyxdg,
+  pyyaml,
+  schwimmbad,
+  scikit-image,
+  scikit-learn,
+  scipy,
+  tqdm,
+
+  # tests
+  emcee,
+  mock,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "lenstronomy";
+  version = "1.14.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lenstronomy";
+    repo = "lenstronomy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-99NQwHpjQnwDH1TRGAAzF5IDMbvGjlS8QEMuMshmk3U=";
+  };
+
+  patches = [
+    # jampy and mgefit are unfree and non-redistributable: only import them when actually used
+    ./lazy-import-jampy.patch
+
+    # NumPy 2.5 compatibility: np.linalg.eig now always returns complex values.
+    # Taken from upstream main: https://github.com/lenstronomy/lenstronomy/pull/882
+    ./numpy-2.5-compat.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    # Pinned to <1.18 upstream, but the test suite passes with scipy 1.18
+    "scipy"
+  ];
+  pythonRemoveDeps = [
+    # Only needed for the optional "jampy" kinematics backend and MGE fitting.
+    # Both are unfree and non-redistributable.
+    "jampy"
+    "mgefit"
+    # Python 2 backport
+    "configparser"
+  ];
+  dependencies = [
+    astropy
+    corner
+    h5py
+    matplotlib
+    mpmath
+    multiprocess
+    numba
+    numpy
+    pyxdg
+    pyyaml
+    schwimmbad
+    scikit-image
+    scikit-learn
+    scipy
+    # Imported by the PSO sampler, but missing from setup.py
+    tqdm
+  ];
+
+  # The top-level `test` package gets installed alongside `lenstronomy`
+  postInstall = ''
+    rm -r $out/${python.sitePackages}/test
+  '';
+
+  pythonImportsCheck = [ "lenstronomy" ];
+
+  nativeCheckInputs = [
+    emcee
+    mock
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Unpackaged optional dependencies:
+    # - jampy and mgefit are unfree and non-redistributable
+    # - coolest, slitronomy, colossus, cobaya, zeus-mcmc, jaxtronomy, dynesty, nautilus-sampler
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_interpolated_sersic"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_jam_settings_symmetry"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_kinematic_lens_profiles"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_kinematic_light_profile"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_multi_obs_dispersion"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_velocity_dispersion"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPI::test_velocity_dispersion_map_direct_convolved_against_jampy"
+    "test/test_Analysis/test_kinematics_api.py::TestKinematicsAPIJAMPy"
+    "test/test_Cosmo/test_nfw_param.py::TestNFWParam::test_against_colossus"
+    "test/test_ImSim/test_image_model_pixelbased.py"
+    "test/test_JAMPy"
+    "test/test_Sampling/test_Samplers/test_cobaya_sampler.py"
+    "test/test_Sampling/test_Samplers/test_dynesty_sampler.py"
+    "test/test_Sampling/test_Samplers/test_nautilus_sampler.py"
+    "test/test_Sampling/test_likelihood.py::TestLikelihood::test_pixelbased_modelling"
+    "test/test_Sampling/test_parameters.py::TestParam::test_jax_flag"
+    "test/test_Sampling/test_sampler.py::TestSampler::test_mcmc_zeus"
+    "test/test_Util/test_COOLEST"
+    "test/test_Util/test_package_util.py::test_short_and_laconic"
+    "test/test_Workflow/test_fitting_sequence.py::TestFittingSequence::test_cobaya"
+    "test/test_Workflow/test_fitting_sequence.py::TestFittingSequence::test_dynesty"
+    "test/test_Workflow/test_fitting_sequence.py::TestFittingSequence::test_nautilus"
+    "test/test_Workflow/test_fitting_sequence.py::TestFittingSequence::test_zeus"
+
+    # Slow (> 45s each)
+    "test/test_GalKin/test_galkin.py::TestGalkin::test_dispersion_map_grid_convolved"
+    "test/test_LensModel/test_convergence_integrals.py::TestConvergenceIntegrals::test_pdpl"
+    "test/test_LensModel/test_convergence_integrals.py::TestConvergenceIntegrals::test_potential_from_kappa"
+    "test/test_LensModel/test_convergence_integrals.py::TestConvergenceIntegrals::test_tnfwc"
+
+    # Stochastic fit, flaky
+    "test/test_Workflow/test_tracer_model_fit.py::TestTracerModelFit::test_run_fit"
+  ];
+
+  meta = {
+    description = "Multi-purpose gravitational lens modelling software package";
+    homepage = "https://github.com/lenstronomy/lenstronomy";
+    changelog = "https://github.com/lenstronomy/lenstronomy/blob/${finalAttrs.src.tag}/HISTORY.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/lenstronomy/lazy-import-jampy.patch b/pkgs/development/python-modules/lenstronomy/lazy-import-jampy.patch
new file mode 100644
index 000000000000..f826eece4af6
--- /dev/null
+++ b/pkgs/development/python-modules/lenstronomy/lazy-import-jampy.patch
@@ -0,0 +1,40 @@
+diff --git a/lenstronomy/Analysis/kinematics_api.py b/lenstronomy/Analysis/kinematics_api.py
+index 57d6c36a..50aaa92b 100644
+--- a/lenstronomy/Analysis/kinematics_api.py
++++ b/lenstronomy/Analysis/kinematics_api.py
+@@ -4,8 +4,6 @@ import numpy as np
+ import copy
+ from lenstronomy.GalKin.galkin import Galkin
+ from lenstronomy.GalKin.galkin_shells import GalkinShells
+-from lenstronomy.JAMPy.jam_wrapper import JAMWrapper
+-from lenstronomy.JAMPy.mge import MGEMass, MGELight
+ from lenstronomy.Cosmo.lens_cosmo import LensCosmo
+ from lenstronomy.Util import class_creator
+ from lenstronomy.Analysis.lens_profile import LensProfileAnalysis
+@@ -464,6 +462,8 @@ class KinematicsAPI(object):
+                     )
+             elif self.kinematics_backend == "jampy":
+                 kwargs_model["symmetry"] = self.axial_symmetry
++                from lenstronomy.JAMPy.jam_wrapper import JAMWrapper
++
+                 jam_model_i = JAMWrapper(
+                     kwargs_model=kwargs_model,
+                     kwargs_aperture=self._kwargs_aperture_kin[i],
+@@ -591,6 +591,8 @@ class KinematicsAPI(object):
+                 if model_kinematics_bool[i]
+                 and lens_model not in ["POINT_MASS", "POINT_MASS_LOG_SCALED"]
+             ]
++            from lenstronomy.JAMPy.mge import MGEMass
++
+             MGE_mass_fitter = MGEMass(mass_profile_list, kwargs_mge)
+             amps, sigmas = MGE_mass_fitter.mge_fit(kwargs_lens_mge, theta_E)
+             kwargs_profile = [{"amp": amps, "sigma": sigmas}]
+@@ -789,6 +791,8 @@ class KinematicsAPI(object):
+                 kwargs_light.append(kwargs_lens_light_i)
+ 
+         if MGE_fit is True:
++            from lenstronomy.JAMPy.mge import MGELight
++
+             MGE_light_fitter = MGELight(light_profile_list, kwargs_mge)
+             amps, sigmas = MGE_light_fitter.mge_fit(kwargs_lens_light, r_eff)
+             kwargs_light = [{"amp": amps, "sigma": sigmas}]
diff --git a/pkgs/development/python-modules/lenstronomy/numpy-2.5-compat.patch b/pkgs/development/python-modules/lenstronomy/numpy-2.5-compat.patch
new file mode 100644
index 000000000000..4ed8798e49d2
--- /dev/null
+++ b/pkgs/development/python-modules/lenstronomy/numpy-2.5-compat.patch
@@ -0,0 +1,61 @@
+diff --git a/lenstronomy/LensModel/lens_model_extensions.py b/lenstronomy/LensModel/lens_model_extensions.py
+index ff8d213f..301a1758 100644
+--- a/lenstronomy/LensModel/lens_model_extensions.py
++++ b/lenstronomy/LensModel/lens_model_extensions.py
+@@ -116,13 +116,14 @@ class LensModelExtensions(object):
+ 
+                 rotation_angle = np.arctan(v[1] / v[0]) - np.pi / 2
+                 grid_x, grid_y = util.rotate(grid_x_0, grid_y_0, rotation_angle)
+-
++                x_ = np.array(grid_x, dtype=float)
+                 if axis_ratio == 0:
+                     sort = np.argsort(_w)
+                     q = _w[sort[0]] / _w[sort[1]]
+-                    grid_r = np.hypot(grid_x, grid_y / q).ravel()
++                    y_ = np.array(grid_y / q, dtype=float)
+                 else:
+-                    grid_r = np.hypot(grid_x, grid_y / axis_ratio).ravel()
++                    y_ = np.array(grid_y / axis_ratio, dtype=float)
++                grid_r = np.hypot(x_, y_).ravel()
+ 
+             flux_array = np.zeros_like(grid_x_0)
+             step = step_size * grid_radius_arcsec
+@@ -531,24 +532,33 @@ class LensModelExtensions(object):
+         :param kwargs_lens: lens model keyword arguments
+         :return: radial stretch, tangential stretch
+         """
++
+         f_xx, f_xy, f_yx, f_yy = self._lensModel.hessian(x, y, kwargs_lens, diff=diff)
+         if isinstance(x, int) or isinstance(x, float):
+             A = np.array([[1 - f_xx, f_xy], [f_yx, 1 - f_yy]])
+             w, v = np.linalg.eig(A)
+-            v11, v12, v21, v22 = v[0, 0], v[0, 1], v[1, 0], v[1, 1]
+-            w1, w2 = w[0], w[1]
++            v11, v12, v21, v22 = (
++                np.real(v[0, 0]),
++                np.real(v[0, 1]),
++                np.real(v[1, 0]),
++                np.real(v[1, 1]),
++            )
++            w1, w2 = np.real(w[0]), np.real(w[1])
+         else:
++            len_x = len(np.atleast_1d(x))
+             w1, w2, v11, v12, v21, v22 = (
+-                np.empty(len(x), dtype=float),
+-                np.empty(len(x), dtype=float),
++                np.empty(len_x, dtype=float),
++                np.empty(len_x, dtype=float),
+                 np.empty_like(x),
+                 np.empty_like(x),
+                 np.empty_like(x),
+                 np.empty_like(x),
+             )
+-            for i in range(len(x)):
++            for i in range(len_x):
+                 A = np.array([[1 - f_xx[i], f_xy[i]], [f_yx[i], 1 - f_yy[i]]])
+                 w, v = np.linalg.eig(A)
++                w = np.real(w)
++                v = np.real(v)
+                 w1[i], w2[i] = w[0], w[1]
+                 v11[i], v12[i], v21[i], v22[i] = v[0, 0], v[0, 1], v[1, 0], v[1, 1]
+         return w1, w2, v11, v12, v21, v22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a9ee5d2b498..ce423d3eef35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9593,6 +9593,8 @@ self: super: with self; {
 
   lektricowifi = callPackage ../development/python-modules/lektricowifi { };
 
+  lenstronomy = callPackage ../development/python-modules/lenstronomy { };
+
   lerobot = callPackage ../development/python-modules/lerobot { };
 
   letpot = callPackage ../development/python-modules/letpot { };
