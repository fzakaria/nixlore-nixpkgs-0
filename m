From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hist: cleanup
Date: Fri, 14 Aug 2026 21:05:58 +0000
Message-ID: <552783.patch.a3f6add18880@nixpkgs.nixlore.dev>
In-Reply-To: <552783@nixpkgs.nixlore.dev>
References: <552783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552783/commits/a3f6add18880d715c70c3b620d6e5b47ff6e2caf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hist/default.nix           | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/hist/default.nix b/pkgs/development/python-modules/hist/default.nix
index ea689543c8b7..414c4e6918c7 100644
--- a/pkgs/development/python-modules/hist/default.nix
+++ b/pkgs/development/python-modules/hist/default.nix
@@ -1,12 +1,18 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
-  boost-histogram,
-  histoprint,
+  fetchFromGitHub,
+
+  # build-system
   hatchling,
   hatch-vcs,
+
+  # dependencies
+  boost-histogram,
+  histoprint,
   numpy,
+
+  # tests
   pytestCheckHook,
   pytest-mpl,
 }:
@@ -15,10 +21,13 @@ buildPythonPackage (finalAttrs: {
   pname = "hist";
   version = "2.11.0";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-kusfoMo5utYZ9/cEs7qTxEs1U7BEX22ywXxnwBuctTQ=";
+  src = fetchFromGitHub {
+    owner = "scikit-hep";
+    repo = "hist";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vAaP8oaZUUofymLu0uId94X+vt4o4XyRj5gITxs0ASs=";
   };
 
   build-system = [
@@ -32,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytestCheckHook
     pytest-mpl
   ];
@@ -43,6 +52,7 @@ buildPythonPackage (finalAttrs: {
     description = "Histogramming for analysis powered by boost-histogram";
     mainProgram = "";
     homepage = "https://hist.readthedocs.io/";
+    downloadPage = "https://github.com/scikit-hep/hist";
     changelog = "https://github.com/scikit-hep/hist/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
