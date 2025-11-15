From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchline-extended: 0.4.6 -> 1.0.0
Date: Sat, 15 Nov 2025 17:20:37 +0000
Message-ID: <461982.patch.ea953ceba159@nixpkgs.nixlore.dev>
In-Reply-To: <461982@nixpkgs.nixlore.dev>
References: <461982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461982/commits/ea953ceba1590ec65c90d7f8fc7df02abff233e3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brondum/pytouchline/compare/0.4.6...1.0.0

Changelog: https://github.com/brondum/pytouchline/releases/tag/1.0.0
---
 .../python-modules/pytouchline-extended/default.nix    | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index 8a482602004b..1a944bdc877b 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -2,22 +2,23 @@
   buildPythonPackage,
   faust-cchardet,
   fetchFromGitHub,
-  httplib2,
+  httpx,
   lib,
+  pytest-asyncio,
   pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pytouchline-extended";
-  version = "0.4.6";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = version;
-    hash = "sha256-VENKzcIsh8KFvqG+JzwinkCNqQkPpSq3zusiGctGU+Y=";
+    hash = "sha256-doPPdY3za90qBClYEqlQueRYbCJLkpCRCF8rHHkYmfw=";
   };
 
   postPatch = ''
@@ -29,12 +30,13 @@ buildPythonPackage rec {
 
   dependencies = [
     faust-cchardet
-    httplib2
+    httpx
   ];
 
   pythonImportsCheck = [ "pytouchline_extended" ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
   ];
 
