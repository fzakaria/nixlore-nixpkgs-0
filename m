From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-statemachine: 3.0.0 -> 3.2.0
Date: Thu, 18 Jun 2026 21:22:15 +0000
Message-ID: <533106.patch.fa674cd87b9f@nixpkgs.nixlore.dev>
In-Reply-To: <533106@nixpkgs.nixlore.dev>
References: <533106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533106/commits/fa674cd87b9ff5d6115c9e991118c42d7765a108
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30c0dbdf579e7214a465e939acc6e3a12b4d6667)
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
