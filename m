From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyyaml-include: 1.3.1 -> 2.2
Date: Mon, 04 Aug 2025 20:28:02 +0000
Message-ID: <431015.patch.bf4ddc3afc02@nixpkgs.nixlore.dev>
In-Reply-To: <431015@nixpkgs.nixlore.dev>
References: <431015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431015/commits/bf4ddc3afc0274ed870bf2d2b158c615d3902e73
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tanbro/pyyaml-include/compare/refs/tags/v1.3.1...refs/tags/v2.2
---
 .../python-modules/pyyaml-include/default.nix | 41 +++++++++++++------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml-include/default.nix b/pkgs/development/python-modules/pyyaml-include/default.nix
index 80b81f6dc9c2..2a4909c3c28e 100644
--- a/pkgs/development/python-modules/pyyaml-include/default.nix
+++ b/pkgs/development/python-modules/pyyaml-include/default.nix
@@ -2,41 +2,56 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
-  pyyaml,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  wheel,
+
+  # dependencies
+  fsspec,
+  pyyaml,
+
+  # tests
+  aiohttp,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pyyaml-include";
-  version = "1.3.1";
-  format = "pyproject";
+  version = "2.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tanbro";
     repo = "pyyaml-include";
     tag = "v${version}";
-    hash = "sha256-xsNMIEBYqMVQp+H8R7XpFCwROXA8I6bFvAuHrRvC+DI=";
+    hash = "sha256-nswSYRTZ6LTLSGh78DnrXl3q06Ap1J1IMKOESv1lJoY=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
-  propagatedBuildInputs = [ pyyaml ];
+  dependencies = [
+    fsspec
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    aiohttp
+    pytestCheckHook
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "yaml_include" ];
 
-  pythonImportsCheck = [ "yamlinclude" ];
+  __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Extending PyYAML with a custom constructor for including YAML files within YAML files";
     homepage = "https://github.com/tanbro/pyyaml-include";
-    license = licenses.gpl3Plus;
+    changelog = "https://github.com/tanbro/pyyaml-include/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
