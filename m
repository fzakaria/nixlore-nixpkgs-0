From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-markdown-parser: 0.2.4 -> 0.2.4-unstable-2026-08-13
Date: Tue, 29 Sep 2026 12:52:36 +0000
Message-ID: <568248.patch.b87b56671f46@nixpkgs.nixlore.dev>
In-Reply-To: <568248@nixpkgs.nixlore.dev>
References: <568248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568248/commits/b87b56671f46e305ac244b70c61df4660f82ade7
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-markdown-parser/default.nix        | 38 +++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
index 5dea014a1c77..2033d4d78e6a 100644
--- a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
+++ b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
@@ -2,21 +2,18 @@
   lib,
   buildPythonPackage,
   commonmark,
+  docutils,
   fetchFromGitHub,
   markdown,
-  pydash,
   pytestCheckHook,
   pyyaml,
-  recommonmark,
-  setuptools,
   sphinx,
-  unify,
-  yapf,
+  uv-build,
 }:
 
 buildPythonPackage {
   pname = "sphinx-markdown-parser";
-  version = "0.2.4";
+  version = "0.2.4-unstable-2026-08-13";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -24,33 +21,34 @@ buildPythonPackage {
     repo = "sphinx-markdown-parser";
     # Upstream maintainer currently does not tag releases
     # https://github.com/clayrisser/sphinx-markdown-parser/issues/35
-    rev = "2fd54373770882d1fb544dc6524c581c82eedc9e";
-    sha256 = "0i0hhapmdmh83yx61lxi2h4bsmhnzddamz95844g2ghm132kw5mv";
+    rev = "f7229b8fe778321e192161150e8ad1db75248281";
+    hash = "sha256-clMAzCpiRQI03h01j4jWc/5B6zUVqMZaGPxtwKDTXlk=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.18,<0.10.0" "uv_build"
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [ uv-build ];
+
+  pythonRelaxDeps = [ "sphinx" ];
+
+  dependencies = [
     commonmark
+    docutils
     markdown
-    pydash
     pyyaml
-    recommonmark
-    unify
-    yapf
+    sphinx
   ];
 
-  buildInputs = [ sphinx ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "sphinx_markdown_parser" ];
 
   disabledTests = [
-    # AssertionError
-    "test_heading"
-    "test_headings"
-    "test_integration"
+    # fixture was generated with docutils 0.21, newer versions no longer escape quotes
+    "test_kitchen_sink"
   ];
 
   meta = {
