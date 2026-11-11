From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.python-statemachine: 3.2.1 -> 3.2.2
Date: Wed, 11 Nov 2026 09:15:00 +0000
Message-ID: <586630.patch.73249ec6986e@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/73249ec6986ec57164dfddf861f1778a22de8f9c
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ed8e9adb13dbff447434e1e7177d446373c4b15)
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
index 2b504c70ae6e..a558bf63f1df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16197,7 +16197,9 @@ self: super: with self; {
 
   python-sql = callPackage ../development/python-modules/python-sql { };
 
-  python-statemachine = callPackage ../development/python-modules/python-statemachine { };
+  python-statemachine = callPackage ../development/python-modules/python-statemachine {
+    inherit (pkgs) graphviz;
+  };
 
   python-status = callPackage ../development/python-modules/python-status { };
 
