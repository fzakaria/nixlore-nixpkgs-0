From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python3Packages.qgrid: cleanup, fix build
Date: Fri, 19 Jun 2026 02:56:52 +0000
Message-ID: <533165.patch.5376537cffb2@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/5376537cffb240926657340c7b1f4c7c242e194e
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the missing `setuptools` build dependency, and patch `unique.sort()`:
with pandas 3, `Series.unique()` returns an ExtensionArray for string
columns, which has no in-place `sort()`. Upstream is archived.
---
 .../python-modules/qgrid/default.nix          | 50 +++++++++++++------
 1 file changed, 36 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/qgrid/default.nix b/pkgs/development/python-modules/qgrid/default.nix
index a508d6351688..52cac127bb4d 100644
--- a/pkgs/development/python-modules/qgrid/default.nix
+++ b/pkgs/development/python-modules/qgrid/default.nix
@@ -1,39 +1,60 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   ipywidgets,
   looseversion,
   notebook,
   pandas,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qgrid";
   version = "1.3.1";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # Using the Pypi archive to avoid building the node modules from source
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-/or1tQgzCE3AtqJlzRrHuDfAPA+FIRUBY1YNzneNcRw=";
   };
 
-  patches = [
-    # Fixes compatibility of qgrid with ipywidgets >= 8.0.0
-    # See https://github.com/quantopian/qgrid/pull/331
-    (fetchpatch {
-      url = "https://github.com/quantopian/qgrid/pull/331/commits/8cc50d5117d4208a9dd672418021c59898e2d1b2.patch";
-      hash = "sha256-+NLz4yBUGUXKyukPVE4PehenPzjnfljR5RAX7CEtpV4=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace qgrid/grid.py \
-      --replace-fail "from distutils.version import LooseVersion" "from looseversion import LooseVersion"
+      --replace-fail \
+        "from distutils.version import LooseVersion" \
+        "from looseversion import LooseVersion"
+  ''
+  # Fixes compatibility of qgrid with ipywidgets >= 8.0.0
+  # See https://github.com/quantopian/qgrid/pull/331
+  + ''
+    substituteInPlace qgrid/grid.py \
+      --replace-fail \
+        "@widgets.register()" \
+        "@widgets.register"
+  ''
+  # With pandas>=3, `Series.unique()` returns an ExtensionArray for string columns,
+  # which has no in-place `sort()`. Upstream is archived, so patch it here.
+  + ''
+    substituteInPlace qgrid/grid.py \
+      --replace-fail \
+        "unique.sort()" \
+        "unique = np.sort(unique)"
   '';
 
+  build-system = [
+    setuptools
+  ];
+
   dependencies = [
     ipywidgets
     looseversion
@@ -58,7 +79,8 @@ buildPythonPackage rec {
   meta = {
     description = "Interactive grid for sorting, filtering, and editing DataFrames in Jupyter notebooks";
     homepage = "https://github.com/quantopian/qgrid";
+    changelog = "https://github.com/quantopian/qgrid/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
