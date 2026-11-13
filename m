From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fast-array-utils: 1.4.1 -> 1.5.1
Date: Fri, 13 Nov 2026 15:09:10 +0000
Message-ID: <587720.patch.03e676ef8154@nixpkgs.nixlore.dev>
In-Reply-To: <587720@nixpkgs.nixlore.dev>
References: <587720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587720/commits/03e676ef8154c62ece0b1abe39706198ada81f81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/fast-array-utils/compare/v1.4.1...v1.5.1

Changelog: https://github.com/scverse/fast-array-utils/releases/tag/v1.5.1
---
 .../fast-array-utils/default.nix              | 44 ++++---------------
 1 file changed, 8 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/fast-array-utils/default.nix b/pkgs/development/python-modules/fast-array-utils/default.nix
index d3505e34895e..7e98c324c793 100644
--- a/pkgs/development/python-modules/fast-array-utils/default.nix
+++ b/pkgs/development/python-modules/fast-array-utils/default.nix
@@ -10,6 +10,7 @@
   hatchling,
 
   # dependencies
+  array-api-compat,
   numpy,
 
   # optional-dependencies
@@ -17,39 +18,30 @@
   numba,
   # dask
   dask,
-  # doc
-  furo,
-  pytest,
-  sphinx,
   # full
   h5py,
   zarr,
-  # test
-  anndata,
-  scikit-learn,
-  # test-min
-  coverage,
-  pytest-codspeed,
-  pytest-doctestplus,
-  pytest-xdist,
+  # sparse
+  scipy,
   # testing
   packaging,
 
   # tests
+  pytest-codspeed,
+  pytest-doctestplus,
   pytestCheckHook,
-  scipy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "fast-array-utils";
-  version = "1.4.1";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "fast-array-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9tB8cV3i9WPbdLeS5/FmQzLu8rk/jRVtUZ35X/XSCx8=";
+    hash = "sha256-qOFq0xzi7ylmSqLhGv1QoDQPQW56qsf8dA2A0wcMK3M=";
   };
 
   # hatch-min-requirements tries to talk to PyPI by default. See https://github.com/tlambert03/hatch-min-requirements?tab=readme-ov-file#environment-variables.
@@ -63,6 +55,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    array-api-compat
     numpy
   ];
 
@@ -73,12 +66,6 @@ buildPythonPackage (finalAttrs: {
     dask = [
       dask
     ];
-    doc = [
-      furo
-      pytest
-      sphinx
-      # sphinx-autofixture
-    ];
     full = [
       h5py
       zarr
@@ -89,21 +76,6 @@ buildPythonPackage (finalAttrs: {
     sparse = [
       scipy
     ];
-    test = [
-      anndata
-      scikit-learn
-      zarr
-    ]
-    ++ self.accel;
-    test-min = [
-      coverage
-      pytest
-      pytest-codspeed
-      pytest-doctestplus
-      pytest-xdist
-    ]
-    ++ self.sparse
-    ++ self.testing;
     testing = [
       packaging
     ];
