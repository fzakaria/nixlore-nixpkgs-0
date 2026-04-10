From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fast-array-utils: 1.3.1 -> 1.4.1
Date: Fri, 10 Apr 2026 16:20:29 +0000
Message-ID: <508669.patch.6da079cbc059@nixpkgs.nixlore.dev>
In-Reply-To: <508669@nixpkgs.nixlore.dev>
References: <508669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508669/commits/6da079cbc0593eef597869e219102c62d190ca07
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/fast-array-utils/compare/v1.3.1...v1.4.1

Changelog: https://github.com/scverse/fast-array-utils/releases/tag/v1.4.1
---
 .../python-modules/fast-array-utils/default.nix  | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fast-array-utils/default.nix b/pkgs/development/python-modules/fast-array-utils/default.nix
index cbdbf12883c5..d3505e34895e 100644
--- a/pkgs/development/python-modules/fast-array-utils/default.nix
+++ b/pkgs/development/python-modules/fast-array-utils/default.nix
@@ -6,7 +6,6 @@
   # build-system
   hatch-docstring-description,
   hatch-fancy-pypi-readme,
-  hatch-min-requirements,
   hatch-vcs,
   hatchling,
 
@@ -22,13 +21,12 @@
   furo,
   pytest,
   sphinx,
-  sphinx-autodoc-typehints,
   # full
   h5py,
   zarr,
   # test
   anndata,
-  numcodecs,
+  scikit-learn,
   # test-min
   coverage,
   pytest-codspeed,
@@ -44,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fast-array-utils";
-  version = "1.3.1";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "fast-array-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FUzCdDFDqP+izlSWruWzslfPayzRN7MFx1LOikyMDss=";
+    hash = "sha256-9tB8cV3i9WPbdLeS5/FmQzLu8rk/jRVtUZ35X/XSCx8=";
   };
 
   # hatch-min-requirements tries to talk to PyPI by default. See https://github.com/tlambert03/hatch-min-requirements?tab=readme-ov-file#environment-variables.
@@ -60,7 +58,6 @@ buildPythonPackage (finalAttrs: {
   build-system = [
     hatch-docstring-description
     hatch-fancy-pypi-readme
-    hatch-min-requirements
     hatch-vcs
     hatchling
   ];
@@ -79,9 +76,7 @@ buildPythonPackage (finalAttrs: {
     doc = [
       furo
       pytest
-      # scanpydoc
       sphinx
-      sphinx-autodoc-typehints
       # sphinx-autofixture
     ];
     full = [
@@ -96,11 +91,10 @@ buildPythonPackage (finalAttrs: {
     ];
     test = [
       anndata
-      numcodecs
+      scikit-learn
       zarr
     ]
-    ++ self.accel
-    ++ self.test-min;
+    ++ self.accel;
     test-min = [
       coverage
       pytest
