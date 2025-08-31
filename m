From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.reproject: fix build
Date: Sun, 31 Aug 2025 13:50:23 +0000
Message-ID: <438911.patch.e7e16bde4759@nixpkgs.nixlore.dev>
In-Reply-To: <438911@nixpkgs.nixlore.dev>
References: <438911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438911/commits/e7e16bde4759862bb9f2bad082ee83442dcd4ac7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reproject/default.nix      | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
index 46f718077684..786a76f84066 100644
--- a/pkgs/development/python-modules/reproject/default.nix
+++ b/pkgs/development/python-modules/reproject/default.nix
@@ -1,21 +1,27 @@
 {
   lib,
+  asdf,
   astropy,
-  astropy-extension-helpers,
   astropy-healpix,
   buildPythonPackage,
-  cloudpickle,
   cython,
   dask,
   extension-helpers,
   fetchPypi,
   fsspec,
+  gwcs,
   numpy,
+  pillow,
+  pyavm,
   pytest-astropy,
+  pytest-xdist,
   pytestCheckHook,
   pythonOlder,
   scipy,
+  setuptools,
   setuptools-scm,
+  shapely,
+  tqdm,
   zarr,
 }:
 
@@ -36,36 +42,35 @@ buildPythonPackage rec {
       --replace "cython==" "cython>="
   '';
 
-  nativeBuildInputs = [
-    astropy-extension-helpers
+  build-system = [
+    setuptools
+    setuptools-scm
     cython
+    extension-helpers
     numpy
-    setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     astropy
     astropy-healpix
-    cloudpickle
     dask
-    extension-helpers
     fsspec
     numpy
+    pillow
+    pyavm
     scipy
     zarr
   ]
   ++ dask.optional-dependencies.array;
 
   nativeCheckInputs = [
-    pytest-astropy
     pytestCheckHook
-  ];
-
-  pytestFlags = [
-    # Avoid failure due to user warning: Distutils was imported before Setuptools
-    "-pno:warnings"
-    # prevent "'filterwarnings' not found in `markers` configuration option" error
-    "-omarkers=filterwarnings"
+    pytest-astropy
+    pytest-xdist
+    asdf
+    gwcs
+    shapely
+    tqdm
   ];
 
   enabledTestPaths = [
