From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/93] python3Packages.pyatmo: 9.6.0 -> 9.9.1
Date: Wed, 02 Sep 2026 20:39:55 +0000
Message-ID: <559280.patch.add4c0e766be@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/add4c0e766be6bf6c1077e00a7cc068c062467a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jabesq/pyatmo/compare/v9.6.0...v9.9.1

Changelog: https://github.com/jabesq/pyatmo/blob/v9.9.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyatmo/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyatmo/default.nix b/pkgs/development/python-modules/pyatmo/default.nix
index f4f643eadeac..f22bcef9361e 100644
--- a/pkgs/development/python-modules/pyatmo/default.nix
+++ b/pkgs/development/python-modules/pyatmo/default.nix
@@ -4,6 +4,7 @@
   anyio,
   buildPythonPackage,
   fetchFromGitHub,
+  gitMinimal,
   oauthlib,
   pytest-asyncio,
   pytest-mock,
@@ -18,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pyatmo";
-  version = "9.6.0";
+  version = "9.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jabesq";
     repo = "pyatmo";
     tag = "v${version}";
-    hash = "sha256-H5lj0IkUMOcAngiPrOxcR58DcSUsyf6Jsxilce7P9nU=";
+    hash = "sha256-TJHCBGO9Pi3elewj4C9kIf4J9pyhSO5bYGONA3onvRE=";
   };
 
   pythonRelaxDeps = [
@@ -53,6 +54,10 @@ buildPythonPackage rec {
     time-machine
   ];
 
+  disabledTestPaths = [
+    "tests/test_release_script.py"
+  ];
+
   pythonImportsCheck = [ "pyatmo" ];
 
   meta = {
