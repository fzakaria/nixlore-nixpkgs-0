From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sunpy: 7.0.1 -> 7.0.2; unbreak
Date: Sat, 11 Oct 2025 19:07:07 +0000
Message-ID: <451089.patch.843ede398e20@nixpkgs.nixlore.dev>
In-Reply-To: <451089@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089/commits/843ede398e209da8f28708ffda8cf39a790a2b69
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sunpy/default.nix          | 194 +++++++++++-------
 1 file changed, 120 insertions(+), 74 deletions(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index e09eae34658e..e991d99cbab8 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -1,67 +1,103 @@
 {
   lib,
-  stdenv,
   asdf,
+  asdf-astropy,
   astropy,
-  astropy-extension-helpers,
-  astropy-helpers,
   beautifulsoup4,
   buildPythonPackage,
+  contourpy,
+  dask,
   drms,
-  fetchPypi,
+  extension-helpers,
+  fetchFromGitHub,
+  fsspec,
   glymur,
   h5netcdf,
+  h5py,
   hypothesis,
   lxml,
   matplotlib,
   numpy,
+  opencv-python,
+  packaging,
   pandas,
   parfive,
+  pyerfa,
   pytest-astropy,
   pytestCheckHook,
   pytest-mock,
   python-dateutil,
   pythonOlder,
+  reproject,
+  requests,
   scikit-image,
   scipy,
+  setuptools,
   setuptools-scm,
-  sqlalchemy,
   tqdm,
+  writableTmpDirAsHomeHook,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "sunpy";
-  version = "7.0.1";
-  format = "setuptools";
+  version = "7.0.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.11";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9ZCG9CtTpgGGlqtXcl2epRBzFcbVvIMzZcXk5CQ5/+A=";
+  src = fetchFromGitHub {
+    owner = "sunpy";
+    repo = "sunpy";
+    tag = "v${version}";
+    hash = "sha256-1LT6Dr9OZYIZkOICSYD8lt5v3Gn1gZGN4GWeJL6IH5w=";
   };
 
-  nativeBuildInputs = [
-    astropy-extension-helpers
-    setuptools-scm
+  # As of 2025-10-15, this requires numpy >=1.25.0,<2.3.
+  # (The >=1.25.0 constraint is in dependencies, the <2.3 in build-system)
+  # We can't use 1.x because it's not supported on Python 3.13+.
+  # And since numpy 2.x is at 2.3.2, it's not supported.
+  # However, the upper bound is "for matching the numpy deprecation policy",
+  # so relaxing it should be OK. (It silently was overridden previously,
+  # due to the use of `format = "setuptools"` instead of `pyproject = true`)
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "numpy>=2.0.0rc1,<2.3" "numpy"
+  '';
+
+  build-system = [
+    extension-helpers
+    setuptools
+    setuptools-scm # Technically needs setuptools-scm[toml], but that's our default.
+    numpy
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     astropy
-    astropy-helpers
+    fsspec
     numpy
+    packaging
     parfive
-  ];
+    pyerfa
+    requests
+  ]
+  ++ parfive.optional-dependencies.ftp;
 
   optional-dependencies = {
     asdf = [
       asdf
-      # asdf-astropy
+      asdf-astropy
     ];
-    database = [ sqlalchemy ];
-    image = [
-      scikit-image
+    dask = [ dask ] ++ dask.optional-dependencies.array;
+    image = [ scipy ];
+    jpeg2000 = [
+      glymur
+      lxml
+    ];
+    map = [
+      contourpy
+      matplotlib
+      # mpl-animators
+      reproject
       scipy
     ];
     net = [
@@ -71,93 +107,103 @@ buildPythonPackage rec {
       tqdm
       zeep
     ];
-    jpeg2000 = [
-      glymur
-      lxml
-    ];
+    opencv = [ opencv-python ];
+    scikit-image = [ scikit-image ];
+    # spice = [ spiceypy ];
     timeseries = [
       # cdflib
       h5netcdf
-      # h5py
+      h5py
       matplotlib
       pandas
     ];
+    visualization = [
+      matplotlib
+      # mpl-animators
+    ];
+
+    # We can't use `with` here because "map" would still be the builtin, and
+    # we can't below because scikit-image would still be this package's argument.
+    core = lib.concatLists [
+      optional-dependencies.image
+      optional-dependencies.map
+      optional-dependencies.net
+      optional-dependencies.timeseries
+      optional-dependencies.visualization
+    ];
+    all = lib.concatLists [
+      optional-dependencies.core
+      optional-dependencies.asdf
+      optional-dependencies.jpeg2000
+      optional-dependencies.opencv
+      # optional-dependencies.spice
+      optional-dependencies.scikit-image
+    ];
   };
 
   nativeCheckInputs = [
     hypothesis
     pytest-astropy
-    pytest-mock
     pytestCheckHook
+    pytest-mock
+    writableTmpDirAsHomeHook
   ]
-  ++ optional-dependencies.asdf
-  ++ optional-dependencies.database
-  ++ optional-dependencies.image
-  ++ optional-dependencies.net
-  ++ optional-dependencies.timeseries;
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace " --dist no" ""
-  '';
-
-  # darwin has write permission issues
-  doCheck = stdenv.hostPlatform.isLinux;
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  ++ optional-dependencies.all;
 
   disabledTests = [
-    "rst"
-    "test_sunpy_warnings_logging"
+    "rst" # Docs
+    "test_print_params" # Needs to be online
+    "test_find_dependencies" # Needs cdflib
+    # Needs mpl-animators
+    "sunpy.coordinates.utils.GreatArc"
+    "test_expand_list_generator_map"
+    "test_great_arc_different_observer"
+    "test_great_arc_points_differentiates"
+    "test_great_arc_wrongly_formatted_points"
+    "test_main_exclude_remote_data"
+    "test_main_include_remote_data"
     "test_main_nonexisting_module"
+    "test_main_only_remote_data"
     "test_main_stdlib_module"
-    "test_find_dependencies"
+    "test_main_submodule_map"
+    "test_tai_seconds"
+    "test_utime"
   ];
 
   disabledTestPaths = [
     # Tests are very slow
     "sunpy/net/tests/test_fido.py"
+    "sunpy/net/tests/test_scraper.py"
     # asdf.extensions plugin issue
+    "sunpy/io/special/asdf/resources/manifests/*.yaml"
     "sunpy/io/special/asdf/resources/schemas/"
-    "sunpy/io/special/asdf/resources/manifests/sunpy-1.0.0.yaml"
-    # Requires mpl-animators package
-    "sunpy/map/tests/test_compositemap.py"
-    "sunpy/map/tests/test_mapbase.py"
-    "sunpy/map/tests/test_mapsequence.py"
-    "sunpy/map/tests/test_plotting.py"
-    "sunpy/map/tests/test_reproject_to.py"
-    "sunpy/net/tests/test_helioviewer.py"
-    "sunpy/timeseries/tests/test_timeseriesbase.py"
-    "sunpy/visualization/animator/tests/test_basefuncanimator.py"
-    "sunpy/visualization/animator/tests/test_mapsequenceanimator.py"
-    "sunpy/visualization/animator/tests/test_wcs.py"
-    "sunpy/visualization/colormaps/tests/test_cm.py"
-    # Requires cdflib package
-    "sunpy/timeseries/tests/test_timeseries_factory.py"
-    # Requires jplephem
+    # Requires mpl-animators
+    "sunpy/coordinates/tests/test_wcs_utils.py"
+    "sunpy/image/tests/test_resample.py"
     "sunpy/image/tests/test_transform.py"
-    "sunpy/io/special/asdf/tests/test_coordinate_frames.py"
     "sunpy/io/special/asdf/tests/test_genericmap.py"
-    # distutils is deprecated
-    "sunpy/io/setup_package.py"
+    "sunpy/map"
+    "sunpy/net/jsoc/tests/test_jsoc.py"
+    "sunpy/physics/differential_rotation.py"
+    "sunpy/physics/tests/test_differential_rotation.py"
+    "sunpy/visualization"
+    # Requires cdflib
+    "sunpy/io/tests/test_cdf.py"
+    "sunpy/timeseries"
+    # Requires jplephem
+    "sunpy/io/special/asdf/tests/test_coordinate_frames.py"
+    # Requires spiceypy
+    "sunpy/coordinates/tests/test_spice.py"
   ];
 
-  pytestFlags = [
-    "-Wignore::DeprecationWarning"
-  ];
+  pytestFlags = [ "-Wignore::DeprecationWarning" ];
 
-  # Wants a configuration file
-  # pythonImportsCheck = [
-  #   "sunpy"
-  # ];
+  pythonImportsCheck = [ "sunpy" ];
 
   meta = with lib; {
     description = "Python for Solar Physics";
     homepage = "https://sunpy.org";
     license = licenses.bsd2;
     maintainers = [ ];
-    broken = true;
   };
 }
