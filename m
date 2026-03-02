From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.pymc: 5.28.5 -> 6.0.0
Date: Mon, 02 Mar 2026 23:48:01 +0000
Message-ID: <496016.patch.f87cee814a2e@nixpkgs.nixlore.dev>
In-Reply-To: <496016@nixpkgs.nixlore.dev>
References: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016/commits/f87cee814a2e483338b596f6b43cf8db1d6aa9d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v5.28.5...v6.0.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.0.0
---
 pkgs/development/python-modules/pymc/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index 8be9f8e322c9..3b351ccaabd7 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  writableTmpDirAsHomeHook,
 
   # build-system
   setuptools,
@@ -23,7 +22,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "5.28.5";
+  version = "6.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-neySWgFxnebW9v0Fa6+ZaxQeFQ0v6wpRvQrBj0zOHJs=";
+    hash = "sha256-djioOgEtfKxXcbxYJGjPjCQOxcXi54xXNowJJhUWjE4=";
   };
 
   build-system = [
@@ -52,13 +51,6 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
-  nativeBuildInputs = [
-    # Arviz (imported by pymc) wants to write a stamp file to the homedir at import time.
-    # Without $HOME being writable, `pythonImportsCheck` fails.
-    # https://github.com/arviz-devs/arviz/commit/4db612908f588d89bb5bfb6b83a08ada3d54fd02
-    writableTmpDirAsHomeHook
-  ];
-
   # The test suite is computationally intensive and test failures are not
   # indicative for package usability hence tests are disabled by default.
   doCheck = false;
