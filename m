From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jmespath: 1.0.1 -> 1.1.0
Date: Wed, 29 Apr 2026 20:24:05 +0000
Message-ID: <514842.patch.b9472284a2be@nixpkgs.nixlore.dev>
In-Reply-To: <514842@nixpkgs.nixlore.dev>
References: <514842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514842/commits/b9472284a2be142032637afc789f451bc7d63c1d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmespath/jmespath.py/compare/1.0.1...1.1.0

Changelog: https://github.com/jmespath/jmespath.py/blob/1.1.0/CHANGELOG.rst
---
 .../python-modules/jmespath/default.nix       | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jmespath/default.nix b/pkgs/development/python-modules/jmespath/default.nix
index d64699d43500..520c2e38b8a9 100644
--- a/pkgs/development/python-modules/jmespath/default.nix
+++ b/pkgs/development/python-modules/jmespath/default.nix
@@ -1,31 +1,41 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hypothesis,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jmespath";
-  version = "1.0.1";
-  format = "setuptools";
+  version = "1.1.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-kCYbIG1t79WP3V6F9Hi/YzopAXmJBr4q04kVDFxg7b4=";
+  src = fetchFromGitHub {
+    owner = "jmespath";
+    repo = "jmespath.py";
+    tag = finalAttrs.version;
+    hash = "sha256-DtRMWKE1LeD+NAmMJOISfBo5w9HJW7XFeQp7A3NjkjE=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
   ];
 
+  enabledTestPaths = [
+    "tests"
+  ];
+
   meta = {
     homepage = "https://github.com/jmespath/jmespath.py";
+    changelog = "https://github.com/jmespath/jmespath.py/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "JMESPath allows you to declaratively specify how to extract elements from a JSON document";
     mainProgram = "jp.py";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
