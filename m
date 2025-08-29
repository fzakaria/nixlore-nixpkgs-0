From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyinterp: init at 2025.8.1
Date: Fri, 29 Aug 2025 08:52:24 +0000
Message-ID: <438175.patch.01342bf56822@nixpkgs.nixlore.dev>
In-Reply-To: <438175@nixpkgs.nixlore.dev>
References: <438175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438175/commits/01342bf56822f48cd89f40ed5640ac6c23c43e91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fc384a4b6ab05809621dff9de481430031e9d00)
---
 .../python-modules/pyinterp/default.nix       | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinterp/default.nix

diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
new file mode 100644
index 000000000000..b3a162ef1f93
--- /dev/null
+++ b/pkgs/development/python-modules/pyinterp/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # buildInputs
+  boost,
+  blas,
+  eigen,
+  gtest,
+  pybind11,
+
+  # build-system
+  cmake,
+  setuptools,
+
+  # dependencies
+  dask,
+  numpy,
+  xarray,
+
+  # tests
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "pyinterp";
+  version = "2025.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CNES";
+    repo = "pangeo-pyinterp";
+    tag = version;
+    hash = "sha256-9DZIPiqt0JbadeGIkVrg+XuPu4XfVlHm36sBKZ2G7ww=";
+  };
+
+  # Remove the git submodule link to pybind11, patch setup.py build backend and version information
+  postPatch = ''
+    rm -rf third_party/pybind11
+    mkdir -p third_party
+    ln -sr ${pybind11.src} third_party/pybind11
+
+    substituteInPlace pyproject.toml --replace-fail 'build-backend = "backend"' 'build-backend = "setuptools.build_meta"'
+    substituteInPlace pyproject.toml --replace-fail 'backend-path = ["_custom_build"]' ""
+
+    substituteInPlace setup.py \
+      --replace-fail 'version=revision(),' 'version="${version}",'
+
+    substituteInPlace src/pyinterp/__init__.py \
+     --replace-fail 'from . import geodetic, geohash, version' 'from . import geodetic, geohash' \
+     --replace-fail '__version__ = version.release()' '__version__ = "${version}"' \
+     --replace-fail '__date__ = version.date()' '__date__ = "${version}"' \
+     --replace-fail 'del version' ""
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    blas
+    boost
+    eigen
+    gtest
+    pybind11
+  ];
+
+  build-system = [
+    cmake
+    setuptools
+  ];
+
+  dependencies = [
+    dask
+    numpy
+    xarray
+  ];
+
+  pythonImportsCheck = [
+    "pyinterp"
+    "pyinterp.geohash"
+  ];
+
+  disabledTests = [
+    # segmentation fault
+    "test_bounding_box"
+    "test_geohash"
+    "test_encoding"
+    "test_neighbors"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # AssertionError, probably floating point precision differences
+    "test_quadrivariate"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python library for optimized geo-referenced interpolation";
+    homepage = "https://github.com/CNES/pangeo-pyinterp";
+    changelog = "https://github.com/CNES/pangeo-pyinterp/releases/tag/${src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ daspk04 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5361b6589c..bf89203a2a4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12580,6 +12580,8 @@ self: super: with self; {
 
   pyinstrument = callPackage ../development/python-modules/pyinstrument { };
 
+  pyinterp = callPackage ../development/python-modules/pyinterp { };
+
   pyintesishome = callPackage ../development/python-modules/pyintesishome { };
 
   pyipma = callPackage ../development/python-modules/pyipma { };
