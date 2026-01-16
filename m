From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.formulae: 0.5.4 -> 0.6.1
Date: Fri, 16 Jan 2026 15:24:45 +0000
Message-ID: <480728.patch.821696437d82@nixpkgs.nixlore.dev>
In-Reply-To: <480728@nixpkgs.nixlore.dev>
References: <480728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480728/commits/821696437d8235bc9457d1751fb81c16b188e206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bambinos/formulae/compare/0.5.4...0.6.1

Changelog: https://github.com/bambinos/formulae/releases/tag/0.6.1
---
 .../python-modules/formulae/default.nix       | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/formulae/default.nix b/pkgs/development/python-modules/formulae/default.nix
index b216d05bc19a..bcadd72de408 100644
--- a/pkgs/development/python-modules/formulae/default.nix
+++ b/pkgs/development/python-modules/formulae/default.nix
@@ -2,24 +2,31 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  pytestCheckHook,
+
+  # dependencies
   numpy,
+  packaging,
   pandas,
   scipy,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "formulae";
-  version = "0.5.4";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bambinos";
     repo = "formulae";
-    tag = version;
-    hash = "sha256-SSyQa7soIp+wSXX5wek9LG95q7J7K34mztzx01lPiWo=";
+    tag = finalAttrs.version;
+    hash = "sha256-RrG0jkQAGq04cQ1MY5W0j76++tu7NerLC/HHpVVa5xQ=";
   };
 
   build-system = [
@@ -29,6 +36,7 @@ buildPythonPackage rec {
 
   dependencies = [
     numpy
+    packaging
     pandas
     scipy
   ];
@@ -51,8 +59,8 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://bambinos.github.io/formulae";
     description = "Formulas for mixed-effects models in Python";
-    changelog = "https://github.com/bambinos/formulae/releases/tag/${src.tag}";
+    changelog = "https://github.com/bambinos/formulae/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
