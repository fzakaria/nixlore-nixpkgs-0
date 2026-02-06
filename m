From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.dask-image: fix tests
Date: Fri, 06 Feb 2026 16:14:18 +0000
Message-ID: <487673.patch.957016bb9ba4@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/957016bb9ba4a48b1a70c67f78f75e1c48396701
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-image/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index c022db21a26a..e17ebb975c62 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -16,7 +16,6 @@
 
   # tests
   pyarrow,
-  pytest-flake8,
   pytestCheckHook,
   scikit-image,
 }:
@@ -33,6 +32,14 @@ buildPythonPackage rec {
     hash = "sha256-+nzYthnobcemunMcAWwRpHOQy6yFtjdib/7VZqWEiqc=";
   };
 
+  postPatch = ''
+    sed -i "/--flake8/d" pyproject.toml
+
+    # https://numpy.org/doc/stable//release/2.4.0-notes.html#removed-numpy-in1d
+    substituteInPlace tests/test_dask_image/test_ndmeasure/test_core.py \
+      --replace-fail "np.in1d" "np.isin"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -48,7 +55,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pyarrow
-    pytest-flake8
     pytestCheckHook
     scikit-image
   ];
@@ -64,6 +70,11 @@ buildPythonPackage rec {
 
     # AssertionError (comparing slices)
     "test_find_objects_with_empty_chunks"
+
+    # scipy compat issue
+    # TypeError: only 0-dimensional arrays can be converted to Python scalars
+    "test_generic_filter_identity"
+    "test_generic_filter_comprehensions"
   ];
 
   meta = {
