From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.declinate: 0.0.6 -> 0.0.7
Date: Wed, 04 Nov 2026 12:34:14 +0000
Message-ID: <583173.patch.75a1bb3148bd@nixpkgs.nixlore.dev>
In-Reply-To: <583173@nixpkgs.nixlore.dev>
References: <583173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583173/commits/75a1bb3148bd4cab77fdf908567570fbed8abe85
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/ternaris/declinate/-/compare/v0.0.6...v0.0.7

Changelog: https://gitlab.com/ternaris/declinate/-/blob/v0.0.7/CHANGES.rst
---
 .../python-modules/declinate/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/declinate/default.nix b/pkgs/development/python-modules/declinate/default.nix
index 58bd28b1d53e..4eb08120bacd 100644
--- a/pkgs/development/python-modules/declinate/default.nix
+++ b/pkgs/development/python-modules/declinate/default.nix
@@ -8,22 +8,23 @@
   setuptools-scm,
 
   # dependencies
+  ty,
   typing-extensions,
 
   # nativeCheckInputs
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "declinate";
-  version = "0.0.6";
+  version = "0.0.7";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "declinate";
-    tag = "v${version}";
-    hash = "sha256-JEO/GtbG/yQuj8vJJaWex9mGy6qpWOPHGlKrdG9vt28=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GkIg9PcH3VexwFdHLLDiM3yQfV8ryyBMprBNUSAC2L0=";
   };
 
   build-system = [
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    ty
     typing-extensions
   ];
 
@@ -46,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Command line interface generator";
     homepage = "https://gitlab.com/ternaris/declinate";
-    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
