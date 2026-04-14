From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.xarray: collect more tests with optional-dependencies
Date: Tue, 14 Apr 2026 09:05:02 +0000
Message-ID: <509866.patch.1fb2a0732be7@nixpkgs.nixlore.dev>
In-Reply-To: <509866@nixpkgs.nixlore.dev>
References: <509866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509866/commits/1fb2a0732be7153306226663e57a31b812983377
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test session log said before this commit:

    collected 16599 items / 16 skipped

And it had many `sss` letters. Now we have less `s` letters and:

    collected 21087 items / 10 skipped
---
 .../python-modules/xarray/default.nix         | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 94bf18a5de9f..6bc6e731ce2b 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -33,12 +33,15 @@
   # tests
   pytest-asyncio,
   pytestCheckHook,
+  h5py,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "xarray";
   version = "2026.04.0";
   pyproject = true;
+  # Needed mainly for pytestFlags with spaces
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pydata";
@@ -98,7 +101,22 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-    scipy
+  ]
+  # Besides scipy, these are not strictly needed for the tests, but adding all
+  # of these optional-dependencies extends the amount of tests from ~17k to
+  # ~21k.
+  ++ finalAttrs.finalPackage.optional-dependencies.io
+  ++ finalAttrs.finalPackage.optional-dependencies.accel
+  ++ finalAttrs.finalPackage.optional-dependencies.etc
+  ++ finalAttrs.finalPackage.optional-dependencies.parallel
+  # Not adding optional-dependencies.viz because adding cartopy causes infinite
+  # recursion, and doesn't cause more tests to be collected.
+  ;
+  pytestFlags = lib.optionals (!h5py.hdf5.szipSupport) [
+    "-k"
+    # Our h5py is built with hdf5 that is built without szip support, so we
+    # skip these tests
+    "not szip"
   ];
 
   pythonImportsCheck = [ "xarray" ];
