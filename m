From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baselines: cleanup
Date: Sun, 06 Sep 2026 12:27:51 +0000
Message-ID: <560522.patch.497c9ea35a22@nixpkgs.nixlore.dev>
In-Reply-To: <560522@nixpkgs.nixlore.dev>
References: <560522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560522/commits/497c9ea35a22dbc49737014a8674512732c1ee07
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/baselines/default.nix      | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/baselines/default.nix b/pkgs/development/python-modules/baselines/default.nix
index 38eb1e4b66cd..c339762dc162 100644
--- a/pkgs/development/python-modules/baselines/default.nix
+++ b/pkgs/development/python-modules/baselines/default.nix
@@ -2,26 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
-  pytest,
+
+  # dependencies
+  click,
+  cloudpickle,
+  dill,
   gym,
-  scipy,
-  tqdm,
   joblib,
-  dill,
+  mpi4py,
   progressbar2,
-  cloudpickle,
-  click,
   pyzmq,
+  scipy,
   tensorflow,
-  mpi4py,
+  tqdm,
 }:
 
 buildPythonPackage {
   pname = "baselines";
   version = "0.1.6"; # remember to manually adjust the rev
   pyproject = true;
-
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -35,17 +37,17 @@ buildPythonPackage {
   build-system = [ setuptools ];
 
   dependencies = [
+    click
+    cloudpickle
+    dill
     gym
-    scipy
-    tqdm
     joblib
-    pyzmq
-    dill
-    progressbar2
     mpi4py
-    cloudpickle
+    progressbar2
+    pyzmq
+    scipy
     tensorflow
-    click
+    tqdm
   ];
 
   postPatch = ''
@@ -58,8 +60,6 @@ buildPythonPackage {
   # fails to create a daemon, probably because of sandboxing
   doCheck = false;
 
-  nativeCheckInputs = [ pytest ];
-
   pythonImportsCheck = [ "baselines" ];
 
   meta = {
