From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/76] python3Packages.aioairctrl: 0.2.6 -> 0.3.1
Date: Mon, 30 Mar 2026 05:27:27 +0000
Message-ID: <504899.patch.53bf1a551d10@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/53bf1a551d109b88d02945b2c08fd4ac4a2309b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kongo09/aioairctrl/compare/v0.2.6...v0.3.1

Changelog: https://github.com/kongo09/aioairctrl/releases/tag/v0.3.1
---
 .../python-modules/aioairctrl/default.nix     | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aioairctrl/default.nix b/pkgs/development/python-modules/aioairctrl/default.nix
index 133027b1b527..6c1a6abbcc3f 100644
--- a/pkgs/development/python-modules/aioairctrl/default.nix
+++ b/pkgs/development/python-modules/aioairctrl/default.nix
@@ -1,26 +1,29 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
-  wheel,
+  setuptools-scm,
   aiocoap,
   pycryptodomex,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aioairctrl";
-  version = "0.2.6";
+  version = "0.3.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-mQNgkgQ83GOSc0g0ATctlr4ZeB7g8iGd4qTZfyoO8DM=";
+  src = fetchFromGitHub {
+    owner = "kongo09";
+    repo = "aioairctrl";
+    tag = "v${version}";
+    hash = "sha256-Ea5OMbpwDubhnpY5K0CVXZneEGtNWkqkQQ7JwVa/JNU=";
   };
 
   build-system = [
     setuptools
-    wheel
+    setuptools-scm
   ];
 
   dependencies = [
@@ -30,9 +33,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aioairctrl" ];
 
-  doCheck = false; # no tests
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   meta = {
+    changelog = "https://github.com/kongo09/aioairctrl/releases/tag/${src.tag}";
     description = "Library for controlling Philips air purifiers (using encrypted CoAP)";
     homepage = "https://github.com/kongo09/aioairctrl";
     license = lib.licenses.mit;
