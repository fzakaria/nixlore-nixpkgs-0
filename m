From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.beautysh: 6.2.1 -> 6.4.1
Date: Wed, 05 Nov 2025 19:57:11 +0000
Message-ID: <458919.patch.ae3159d475e2@nixpkgs.nixlore.dev>
In-Reply-To: <458919@nixpkgs.nixlore.dev>
References: <458919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458919/commits/ae3159d475e2b2eb3a3f9d908a69a4fc145c5265
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lovesegfault/beautysh/releases/tag/v6.4.1
---
 .../python-modules/beautysh/default.nix       | 48 ++++++++-----------
 1 file changed, 19 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/beautysh/default.nix b/pkgs/development/python-modules/beautysh/default.nix
index 245615bd7ccd..199e6bab6ed5 100644
--- a/pkgs/development/python-modules/beautysh/default.nix
+++ b/pkgs/development/python-modules/beautysh/default.nix
@@ -2,58 +2,48 @@
   lib,
   buildPythonPackage,
   colorama,
+  editorconfig,
   fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
-  pytest7CheckHook,
-  setuptools,
+  hatchling,
+  hypothesis,
+  pytestCheckHook,
+  pyyaml,
   types-colorama,
-  types-setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "beautysh";
-  version = "6.2.1";
-  format = "pyproject";
+  version = "6.4.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lovesegfault";
     repo = "beautysh";
-    rev = "v${version}";
-    hash = "sha256-rPeGRcyNK45Y7OvtzaIH93IIzexBf/jM1SzYP0phQ1o=";
+    tag = "v${version}";
+    hash = "sha256-B+1qwivb9MZ+W0u7hccDt3aTjDOcbEQ89Alc8mWd2Sg=";
   };
 
-  patches = [
-    # https://github.com/lovesegfault/beautysh/pull/247
-    (fetchpatch {
-      name = "poetry-to-poetry-core.patch";
-      url = "https://github.com/lovesegfault/beautysh/commit/5f4fcac083fa68568a50f3c2bcee3ead0f3ca7c5.patch";
-      hash = "sha256-H/kIJKww5ouWu8rmRkaMOXcsq2daZWDdwxBqbc99x0s=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'types-setuptools = "^57.4.0"' 'types-setuptools = "*"'
-  '';
+  build-system = [ hatchling ];
 
-  nativeBuildInputs = [ poetry-core ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     colorama
-    setuptools
+    editorconfig
     types-colorama
-    types-setuptools
   ];
 
-  nativeCheckInputs = [ pytest7CheckHook ];
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+    pyyaml
+  ];
 
   pythonImportsCheck = [ "beautysh" ];
 
   meta = with lib; {
     description = "Tool for beautifying Bash scripts";
     homepage = "https://github.com/lovesegfault/beautysh";
-    license = with licenses; [ asl20 ];
+    changelog = "https://github.com/lovesegfault/beautysh/releases/tag/${src.tag}";
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "beautysh";
   };
