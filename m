From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tiptapy: 0.20.0-unstable-2024-06-14 -> 0.21.0
Date: Fri, 13 Nov 2026 14:28:39 +0000
Message-ID: <587704.patch.4b0a4abd8398@nixpkgs.nixlore.dev>
In-Reply-To: <587704@nixpkgs.nixlore.dev>
References: <587704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587704/commits/4b0a4abd83989b397229b1eff817f3e7873e02f0
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not tag releases on GitHub and only publishes versions on
PyPI, which broke nix-update. Switch the source to fetchPypi so automatic
updates work again.

The PyPI sdist does not ship tests/data, so tests/test_transform.py is
disabled; a small postCheck smoke test covers the JSON to HTML conversion
instead.

Changelog: https://github.com/stckme/tiptapy/blob/master/CHANGELOG.rst
Assisted-by: omp (claude-opus-5-5)
---
 .../python-modules/tiptapy/default.nix        | 49 ++++++++++++++-----
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
index fadb4b44b03a..7fd13889efce 100644
--- a/pkgs/development/python-modules/tiptapy/default.nix
+++ b/pkgs/development/python-modules/tiptapy/default.nix
@@ -1,24 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  python,
+  fetchPypi,
   setuptools,
   jinja2,
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "tiptapy";
-  # github repository does not have version tags
-  version = "0.20.0-unstable-2024-06-14";
-
+  # upstream only publishes versions on PyPI, the github repository has no tags
+  version = "0.21.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "stckme";
-    repo = "tiptapy";
-    rev = "f34ed358b1b3448721b791150f4f104347a416bf";
-    hash = "sha256-y43/901tznZ9N9A4wH3z8FW0mHzNrA8pC+0d1CxdqJM=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-G5lVXVZe8ULsBRJLrmUt8qA2dK+yUS7pi7JyaTyTq/Y=";
   };
 
   build-system = [
@@ -26,10 +24,39 @@ buildPythonPackage {
   ];
 
   dependencies = [ jinja2 ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
+  # test data (tests/data) is not included in the PyPI sdist
+  disabledTestPaths = [ "tests/test_transform.py" ];
+
+  # smoke test for the json to html conversion covered by the disabled tests
+  postCheck = ''
+    ${python.interpreter} -c '
+    import tiptapy
+
+    class config:
+        DOMAIN = "example.com"
+
+    doc = {
+      "type": "doc",
+      "content": [{
+          "type": "paragraph",
+          "content": [
+            {"type": "text", "text": "Hello "},
+            {"type": "text", "marks": [{"type": "bold"}], "text": "<world>"},
+          ]
+      }]
+    }
+
+    html = tiptapy.BaseDoc(config).render(doc)
+
+    assert html == "<p>Hello <strong>&lt;world&gt;</strong></p>", html
+    '
+  '';
+
   pythonImportsCheck = [ "tiptapy" ];
 
   meta = {
@@ -42,4 +69,4 @@ buildPythonPackage {
       friedow
     ];
   };
-}
+})
