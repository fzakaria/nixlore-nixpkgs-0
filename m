From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docstrfmt: switch to `python3Packages`
Date: Mon, 17 Aug 2026 08:52:44 +0000
Message-ID: <553574.patch.963db4ae44a4@nixpkgs.nixlore.dev>
In-Reply-To: <553574@nixpkgs.nixlore.dev>
References: <553574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553574/commits/963db4ae44a48211ba1b6864536618328c1d42c2
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes cross compilation a bit more accurate, see:
https://github.com/NixOS/nixpkgs/issues/211340
---
 pkgs/by-name/do/docstrfmt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/docstrfmt/package.nix b/pkgs/by-name/do/docstrfmt/package.nix
index 2aeb29fae8fb..abc41b8c0ab9 100644
--- a/pkgs/by-name/do/docstrfmt/package.nix
+++ b/pkgs/by-name/do/docstrfmt/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "docstrfmt";
   version = "2.0.2";
   pyproject = true;
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   build-system = [
-    python3.pkgs.flit-core
+    python3Packages.flit-core
   ];
 
   pythonRelaxDeps = [
@@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "types-docutils"
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     black
     click
     coverage
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     types-docutils
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-aiohttp
   ];
