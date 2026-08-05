From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.debuglater: modernize
Date: Wed, 05 Aug 2026 21:31:25 +0000
Message-ID: <549677.patch.7a7b26d7e3b4@nixpkgs.nixlore.dev>
In-Reply-To: <549677@nixpkgs.nixlore.dev>
References: <549677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549677/commits/7a7b26d7e3b4e56c8e190a2a8f376eedf13f5097
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debuglater/default.nix       | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/debuglater/default.nix b/pkgs/development/python-modules/debuglater/default.nix
index 5cd90f5e2cca..df29b0dc683f 100644
--- a/pkgs/development/python-modules/debuglater/default.nix
+++ b/pkgs/development/python-modules/debuglater/default.nix
@@ -7,21 +7,24 @@
   numpy,
   pandas,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "debuglater";
   version = "1.4.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ploomber";
     repo = "debuglater";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-o9IAk3EN8ghEft7Y7Xx+sEjWMNgoyiZ0eiBqnCyXkm8=";
   };
 
-  propagatedBuildInputs = [ colorama ];
+  build-system = [ setuptools ];
+
+  dependencies = [ colorama ];
 
   optional-dependencies = {
     all = [ dill ];
@@ -32,7 +35,7 @@ buildPythonPackage rec {
     pandas
     pytestCheckHook
   ]
-  ++ optional-dependencies.all;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "debuglater" ];
 
@@ -44,8 +47,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for post-mortem debugging of Python programs";
     homepage = "https://github.com/ploomber/debuglater";
-    changelog = "https://github.com/ploomber/debuglater/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/ploomber/debuglater/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
