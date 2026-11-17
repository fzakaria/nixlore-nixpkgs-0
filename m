From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.wheezy-template: 3.2.2 -> 3.2.5
Date: Tue, 17 Nov 2026 09:42:11 +0000
Message-ID: <589427.patch.3944787e6f25@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/3944787e6f25a59521f9b8e38fc8aedf45799167
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/akornatskyy/wheezy.template/releases/tag/3.2.5
---
 .../wheezy-template/default.nix               | 31 ++++++++++++++-----
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wheezy-template/default.nix b/pkgs/development/python-modules/wheezy-template/default.nix
index 37b12633eebe..5cfd561eb175 100644
--- a/pkgs/development/python-modules/wheezy-template/default.nix
+++ b/pkgs/development/python-modules/wheezy-template/default.nix
@@ -1,26 +1,41 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  pyprojectVersionPatchHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wheezy.template";
-  version = "3.2.2";
-  format = "setuptools";
+  version = "3.2.5";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hknPXHGPPNjRAr0TYVosPaTntsjwQjOKZBCU+qFlIHw=";
+  src = fetchFromGitHub {
+    owner = "akornatskyy";
+    repo = "wheezy.template";
+    tag = finalAttrs.version;
+    hash = "sha256-idSF+FosxuiE8KUTS0YIh2Pzer3ra7H6JV3bX5qQwM8=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  optional-dependencies.cython = [
+    cython
+    setuptools
+  ];
+
   pythonImportsCheck = [ "wheezy.template" ];
 
   meta = {
     homepage = "https://wheezytemplate.readthedocs.io/en/latest/";
+    changelog = "https://github.com/akornatskyy/wheezy.template/releases/tag/${finalAttrs.src.tag}";
     description = "Lightweight template library";
     mainProgram = "wheezy.template";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
