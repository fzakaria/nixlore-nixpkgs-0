From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.sphinx-design: 0.6.0 -> 0.7.0
Date: Sun, 18 Jan 2026 01:18:02 +0000
Message-ID: <481193.patch.8e87086814fc@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/8e87086814fc1edd3589f81c316c13b91fc6f06f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/executablebooks/sphinx-design/releases/tag/v0.7.0
---
 .../python-modules/sphinx-design/default.nix  | 58 +++++++++++++++----
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-design/default.nix b/pkgs/development/python-modules/sphinx-design/default.nix
index dad95e81b4a3..f9131eb92294 100644
--- a/pkgs/development/python-modules/sphinx-design/default.nix
+++ b/pkgs/development/python-modules/sphinx-design/default.nix
@@ -1,34 +1,68 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
   flit-core,
+
+  # dependencies
   sphinx,
+
+  # optional-dependencies
+  furo,
+  pydata-sphinx-theme,
+  sphinx-rtd-theme,
+  sphinx-book-theme,
+
+  # tests
+  defusedxml,
+  pytest-regressions,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sphinx-design";
-  version = "0.6.1";
-
+  version = "0.7.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "sphinx_design";
-    hash = "sha256-tE7qNxk4bQTXZcGoJXysorPm+EIdezpedCwP1F+E5jI=";
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "executablebooks";
+    repo = "sphinx-design";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NlAAIw8X2gW2ejeSHcFrxj7Jl6OgnpZIXPK16yzxxRQ=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [ sphinx ];
+
+  optional-dependencies = {
+    theme-furo = [ furo ];
+    theme-pydata = [ pydata-sphinx-theme ];
+    theme-rtd = [ sphinx-rtd-theme ];
+    theme-sbt = [ sphinx-book-theme ];
+    # TODO: theme-im = [ sphinx-immaterial ];
   };
 
-  nativeBuildInputs = [ flit-core ];
+  pythonRelaxDeps = [ "sphinx" ];
 
-  propagatedBuildInputs = [ sphinx ];
+  nativeCheckInputs = [
+    defusedxml
+    pytest-regressions
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "sphinx_design" ];
 
   meta = {
     description = "Sphinx extension for designing beautiful, view size responsive web components";
     homepage = "https://github.com/executablebooks/sphinx-design";
-    changelog = "https://github.com/executablebooks/sphinx-design/releases/tag/v${version}";
+    changelog = "https://github.com/executablebooks/sphinx-design/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
