From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-statemachine: 3.0.0 -> 3.2.0
Date: Thu, 18 Jun 2026 09:43:06 +0000
Message-ID: <532940.patch.30c0dbdf579e@nixpkgs.nixlore.dev>
In-Reply-To: <532940@nixpkgs.nixlore.dev>
References: <532940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532940/commits/30c0dbdf579e7214a465e939acc6e3a12b4d6667
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-statemachine/default.nix  | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
index 83e62d0be083..f9158c1ee067 100644
--- a/pkgs/development/python-modules/python-statemachine/default.nix
+++ b/pkgs/development/python-modules/python-statemachine/default.nix
@@ -11,11 +11,14 @@
   pytest-timeout,
   pytest-django,
   pydot,
+  docutils,
+  pyyaml,
+  jsonschema,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-statemachine";
-  version = "3.0.0";
+  version = "3.2.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,7 +26,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "python_statemachine";
     inherit (finalAttrs) version;
-    hash = "sha256-kVI/nq1zwdb+zJddXG4L/jY/v1N8XwvzCbzQ+U+UQbI=";
+    hash = "sha256-RLmMubsQgYke9u+pB8gh0FyuUxSiuZcT5W1Wqcli3gg=";
   };
 
   build-system = [ hatchling ];
@@ -36,6 +39,9 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
     pytest-django
     pydot
+    docutils
+    pyyaml
+    jsonschema
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
@@ -44,6 +50,9 @@ buildPythonPackage (finalAttrs: {
     # quite slow
     "tests/test_weighted_transitions.py"
     "tests/scxml/"
+
+    # requires sphinx, which is not worth pulling in for this relatively low-signal test
+    "statemachine/contrib/diagram/sphinx_ext.py"
   ];
 
   disabledTests = [
