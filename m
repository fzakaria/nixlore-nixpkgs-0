From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.objgraph: 3.6.2 -> 3.7.0
Date: Fri, 13 Nov 2026 23:06:33 +0000
Message-ID: <587882.patch.abcd558d995b@nixpkgs.nixlore.dev>
In-Reply-To: <587882@nixpkgs.nixlore.dev>
References: <587882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587882/commits/abcd558d995bf72988e5459954402129490ec3cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mgedmin/objgraph/compare/3.6.2...3.7.0

Changelog: https://github.com/mgedmin/objgraph/blob/3.7.0/CHANGES.rst
---
 .../python-modules/objgraph/default.nix        | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/objgraph/default.nix b/pkgs/development/python-modules/objgraph/default.nix
index 7188d5daac6d..c07a6b000d96 100644
--- a/pkgs/development/python-modules/objgraph/default.nix
+++ b/pkgs/development/python-modules/objgraph/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   graphviz,
   graphvizPkgs,
   isPyPy,
@@ -10,16 +10,18 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "objgraph";
-  version = "3.6.2";
+  version = "3.7.0";
   pyproject = true;
 
   disabled = isPyPy;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ALny9A90IuPH9FphxNr9r4HwP/BknW6uyGbwEDDlGtg=";
+  src = fetchFromGitHub {
+    owner = "mgedmin";
+    repo = "objgraph";
+    tag = finalAttrs.version;
+    hash = "sha256-9nKt8zp+vwkdzypIbSGfK4XyuymTwxUFqjGaQZnXL6k=";
   };
 
   patches = [
@@ -47,8 +49,8 @@ buildPythonPackage rec {
   meta = {
     description = "Draws Python object reference graphs with graphviz";
     homepage = "https://mg.pov.lt/objgraph/";
-    changelog = "https://github.com/mgedmin/objgraph/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/mgedmin/objgraph/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
