From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.pdoc3: 0.11.1 -> 0.11.6
Date: Sun, 10 Aug 2025 10:36:37 +0000
Message-ID: <432489.patch.76b9f9bf6a23@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/76b9f9bf6a233065f1e33ee3d799cb8181cea621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdoc3/pdoc/compare/refs/tags/0.11.1...refs/tags/0.11.6

Changelog: https://github.com/pdoc3/pdoc/blob/0.11.6/CHANGELOG
---
 pkgs/development/python-modules/pdoc3/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index 4aa77c4f2f1f..99e6a481e26e 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -2,29 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   mako,
   markdown,
-  setuptools-git,
   setuptools-scm,
   unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pdoc3";
-  version = "0.11.1";
+  version = "0.11.6";
   pyproject = true;
-  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "pdoc3";
     repo = "pdoc";
     tag = version;
-    hash = "sha256-Opj1fU1eZvqsYJGCBliVwugxFV4H1hzOOTkjs4fOEWA=";
+    hash = "sha256-I8EPsjwA9dHOLvM2Oa4dbtB0N4dVczeGfzk+BVyfBcQ=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'setuptools_git'," ""
+  '';
+
   build-system = [
-    setuptools-git
     setuptools-scm
   ];
 
@@ -38,7 +39,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ unittestCheckHook ];
 
   meta = {
-    changelog = "https://github.com/pdoc3/pdoc/blob/${src.rev}/CHANGELOG";
+    changelog = "https://github.com/pdoc3/pdoc/blob/${src.tag}/CHANGELOG";
     description = "Auto-generate API documentation for Python projects";
     homepage = "https://pdoc3.github.io/pdoc/";
     license = lib.licenses.agpl3Plus;
