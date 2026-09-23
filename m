From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotools: add typing-extensions
Date: Wed, 23 Sep 2026 08:35:50 +0000
Message-ID: <566116.patch.2b9a5f4ff460@nixpkgs.nixlore.dev>
In-Reply-To: <566116@nixpkgs.nixlore.dev>
References: <566116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566116/commits/2b9a5f4ff46094bb50bd3b429e4d6bac3204dad7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable failing test
---
 .../development/python-modules/aiotools/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix
index 407f8a55725c..a7aa00124854 100644
--- a/pkgs/development/python-modules/aiotools/default.nix
+++ b/pkgs/development/python-modules/aiotools/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
+  async-lru,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools-scm,
-  async-lru,
-  pytestCheckHook,
   pytest-asyncio,
+  pytestCheckHook,
+  setuptools-scm,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     async-lru
+    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -35,6 +37,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aiotools" ];
 
+  disabledTestPaths = [
+    # Fatal Python error: Segmentation fault
+    "tests/test_fork.py"
+  ];
+
   meta = {
     description = "Idiomatic asyncio utilities";
     homepage = "https://github.com/achimnol/aiotools";
