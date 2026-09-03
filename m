From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.slicer: cleanup, fix
Date: Thu, 03 Sep 2026 11:24:11 +0000
Message-ID: <559496.patch.75ba9ca2622e@nixpkgs.nixlore.dev>
In-Reply-To: <559496@nixpkgs.nixlore.dev>
References: <559496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559496/commits/75ba9ca2622e2a0e5d675d71920973fccd79b02e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slicer/default.nix         | 42 ++++++++++++-------
 .../slicer/pandas-3-compat.patch              | 13 ++++++
 2 files changed, 40 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/python-modules/slicer/pandas-3-compat.patch

diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
index bda90ed83086..fd551e1cb1e6 100644
--- a/pkgs/development/python-modules/slicer/default.nix
+++ b/pkgs/development/python-modules/slicer/default.nix
@@ -1,42 +1,54 @@
 {
   lib,
   buildPythonPackage,
-  dos2unix,
-  fetchPypi,
-  pytestCheckHook,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
   pandas,
-  torch,
+  pytestCheckHook,
   scipy,
+  torch,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "slicer";
   version = "0.0.8";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LnVTr3PwwMLTVfSvzD7Pl8byFW/PRZOVXD9Wz2xNbrc=";
+  src = fetchFromGitHub {
+    owner = "interpretml";
+    repo = "slicer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kmZQUIgePX1+PQZBA0JuJzjAfXqaOUGb0LLyhbybL18=";
   };
 
-  prePatch = ''
-    dos2unix slicer/*
-  '';
+  patches = [
+    # Fix pandas 3 compatibility
+    # https://github.com/interpretml/slicer/issues/10
+    ./pandas-3-compat.patch
+  ];
+
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ dos2unix ];
+  pythonImportsCheck = [ "slicer" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     pandas
-    torch
+    pytestCheckHook
     scipy
+    torch
   ];
 
   meta = {
     description = "Wraps tensor-like objects and provides a uniform slicing interface via __getitem__";
     homepage = "https://github.com/interpretml/slicer";
+    changelog = "https://github.com/interpretml/slicer/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ evax ];
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/development/python-modules/slicer/pandas-3-compat.patch b/pkgs/development/python-modules/slicer/pandas-3-compat.patch
new file mode 100644
index 000000000000..903660105e2f
--- /dev/null
+++ b/pkgs/development/python-modules/slicer/pandas-3-compat.patch
@@ -0,0 +1,13 @@
+--- a/slicer/slicer_internal.py
++++ b/slicer/slicer_internal.py
+@@ -571,6 +571,10 @@
+         ("scipy.sparse.lil", "lil_matrix"): ArrayHandler,
+         ("pandas.core.frame", "DataFrame"): DataFrameHandler,
+         ("pandas.core.series", "Series"): SeriesHandler,
++        # pandas v3 reports the public "pandas" module for these types
++        # instead of their private location.
++        ("pandas", "DataFrame"): DataFrameHandler,
++        ("pandas", "Series"): SeriesHandler,
+     }
+ 
+     @classmethod
