From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.geoarrow-c: 0.1.3 -> 0.3.1
Date: Mon, 29 Sep 2025 14:09:07 +0000
Message-ID: <447186.patch.d944995ddaa9@nixpkgs.nixlore.dev>
In-Reply-To: <447186@nixpkgs.nixlore.dev>
References: <447186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447186/commits/d944995ddaa922025f76e21e88d408595441ccb7
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geoarrow-c/default.nix        | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
index c6832a88715a..ae46efd013bb 100644
--- a/pkgs/development/python-modules/geoarrow-c/default.nix
+++ b/pkgs/development/python-modules/geoarrow-c/default.nix
@@ -12,7 +12,7 @@
 }:
 buildPythonPackage rec {
   pname = "geoarrow-c";
-  version = "0.1.3";
+  version = "0.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,17 +21,29 @@ buildPythonPackage rec {
     repo = "geoarrow-c";
     owner = "geoarrow";
     tag = "geoarrow-c-python-${version}";
-    hash = "sha256-kQCD3Vptl7GtRFigr4darvdtwnaHRLZWvBBpZ0xHMgM=";
+    hash = "sha256-cSvFCIMHuwDh83DT3R3V86S+RjPzhqcnTaFXqKL43Ns=";
   };
 
   sourceRoot = "${src.name}/python/geoarrow-c";
 
+  preConfigure = ''
+    export CFLAGS="-I../../src/src/geoarrow"
+  '';
+
   build-system = [
     cython
     setuptools
     setuptools-scm
   ];
 
+  # upstream needs a bootstrap.py file to copy some source around to build the project.
+  # This file is executed by setup.py, so at build time, when sources are readonly!
+  # So we execute this file at patch time instead, and remove it to prevent setup.py to execute it again.
+  postPatch = ''
+    python ./bootstrap.py
+    rm -v ./bootstrap.py
+  '';
+
   env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   nativeCheckInputs = [
