From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.commitizen: 4.7.1 -> 4.9.1
Date: Sun, 14 Sep 2025 15:32:22 +0000
Message-ID: <442926.patch.c4f340a5d4c7@nixpkgs.nixlore.dev>
In-Reply-To: <442926@nixpkgs.nixlore.dev>
References: <442926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442926/commits/c4f340a5d4c77cfcd28b69dace30d7190f1dca65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/commitizen-tools/commitizen/compare/v4.7.1...v4.9.1

Changelog: https://github.com/commitizen-tools/commitizen/blob/v4.9.1/CHANGELOG.md
---
 pkgs/development/python-modules/commitizen/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index af0c9fee6d10..beaee6a64a22 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   buildPythonPackage,
   gitMinimal,
-  pythonOlder,
   stdenv,
   installShellFiles,
   poetry-core,
@@ -31,16 +30,14 @@
 
 buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.7.1";
+  version = "4.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-SSj9K1ujwi/KNzugB0mIo0VMOz3WbCQ6X07ztB0JJsU=";
+    hash = "sha256-vHA+TvKs9TOu/0/FpxLHHbDgshQFhP9Dwe6ZMnUOBKc=";
   };
 
   pythonRelaxDeps = [
@@ -58,6 +55,7 @@ buildPythonPackage rec {
     charset-normalizer
     colorama
     decli
+    deprecated
     importlib-metadata
     jinja2
     packaging
@@ -69,7 +67,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     argcomplete
-    deprecated
     gitMinimal
     py
     pytest-freezer
