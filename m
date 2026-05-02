From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.python-statemachine: 3.2.1 -> 3.2.2
Date: Sat, 02 May 2026 12:14:48 +0000
Message-ID: <515858.patch.7ed8e9adb13d@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/7ed8e9adb13dbff447434e1e7177d446373c4b15
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-statemachine/default.nix  | 13 ++++++++-----
 pkgs/top-level/python-packages.nix                  |  4 +++-
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
index ff83985c6761..5dcb05125313 100644
--- a/pkgs/development/python-modules/python-statemachine/default.nix
+++ b/pkgs/development/python-modules/python-statemachine/default.nix
@@ -11,14 +11,17 @@
   pytest-timeout,
   pytest-django,
   pydot,
+  graphviz,
   docutils,
   pyyaml,
   jsonschema,
+  sphinx,
+  sphinxcontrib-mermaid,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-statemachine";
-  version = "3.2.1";
+  version = "3.2.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -26,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "python_statemachine";
     inherit (finalAttrs) version;
-    hash = "sha256-3/NmgsqwC6f3l+AevdkMTbssLgD+fPzJ+Sb2PFAmZQc=";
+    hash = "sha256-WWjF4HpTf3UxuLHQoNUGejRSyIlB+grGwkSHDUj3gyU=";
   };
 
   build-system = [ hatchling ];
@@ -39,9 +42,12 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
     pytest-django
     pydot
+    graphviz
     docutils
     pyyaml
     jsonschema
+    sphinx
+    sphinxcontrib-mermaid
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
@@ -50,9 +56,6 @@ buildPythonPackage (finalAttrs: {
     # quite slow
     "tests/test_weighted_transitions.py"
     "tests/scxml/"
-
-    # requires sphinx, which is not worth pulling in for this relatively low-signal test
-    "statemachine/contrib/diagram/sphinx_ext.py"
   ];
 
   disabledTests = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aa03991a627b..3eb2e6c0c9d8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17397,7 +17397,9 @@ self: super: with self; {
 
   python-sql = callPackage ../development/python-modules/python-sql { };
 
-  python-statemachine = callPackage ../development/python-modules/python-statemachine { };
+  python-statemachine = callPackage ../development/python-modules/python-statemachine {
+    inherit (pkgs) graphviz;
+  };
 
   python-status = callPackage ../development/python-modules/python-status { };
 
