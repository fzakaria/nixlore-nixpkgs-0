From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.dom-toml: refactor
Date: Sun, 04 Jan 2026 02:30:02 +0000
Message-ID: <476764.patch.f4dcbabb741b@nixpkgs.nixlore.dev>
In-Reply-To: <476764@nixpkgs.nixlore.dev>
References: <476764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476764/commits/f4dcbabb741b2a25374c9b7e395466c0fea3d6d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add optional-dependencies
- don't run tests
---
 .../python-modules/dom-toml/default.nix       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index bf9be3167422..8b94a193f4bd 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -1,38 +1,51 @@
 {
-  buildPythonPackage,
-  fetchPypi,
   lib,
+  attrs,
+  buildPythonPackage,
+  domdf-python-tools,
+  fetchFromGitHub,
   flit-core,
+  pytestCheckHook,
   setuptools,
-  domdf-python-tools,
-  tomli,
+  tomli-w,
 }:
+
 buildPythonPackage rec {
   pname = "dom-toml";
   version = "2.2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "dom_toml";
-    hash = "sha256-CY0Btma605qj2M2Rbuocc8Qxpp5iFRHTEZwAFgTyfZ8=";
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "dom_toml";
+    tag = "v${version}";
+    hash = "sha256-2kO/6spc+y/ltHf493JkSKI0vGuJu2a29fqsW/EDFxE=";
   };
 
   build-system = [ flit-core ];
 
-  nativeBuildInputs = [ setuptools ];
+  dependencies = [ domdf-python-tools ];
+
+  optional-dependencies = {
+    all = [
+      attrs
+      tomli-w
+    ];
+    config = [
+      attrs
+      tomli-w
+    ];
+  };
 
-  dependencies = [
-    domdf-python-tools
-    tomli
-  ];
+  # Circular dependency whey -> domdf-python-tools -> coincidence
+  doCheck = false;
 
   pythonImportsCheck = [ "dom_toml" ];
 
   meta = {
     description = "Dom's tools for Tom's Obvious, Minimal Language";
     homepage = "https://github.com/domdfcoding/dom_toml";
-    changelog = "https://github.com/domdfcoding/dom_toml/releases/tag/v${version}";
+    changelog = "https://github.com/domdfcoding/dom_toml/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyberius-prime ];
   };
