From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pathlib-abc: 0.5.1 -> 0.5.2
Date: Sat, 11 Oct 2025 22:30:54 +0000
Message-ID: <451159.patch.c75dbddf08ce@nixpkgs.nixlore.dev>
In-Reply-To: <451159@nixpkgs.nixlore.dev>
References: <451159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451159/commits/c75dbddf08ce4b67c5d556f749c116ff36305f15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/barneygale/pathlib-abc/compare/0.5.1...0.5.2

Changelog: https://github.com/barneygale/pathlib-abc/blob/0.5.2/CHANGES.rst
---
 .../python-modules/pathlib-abc/default.nix    | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pathlib-abc/default.nix b/pkgs/development/python-modules/pathlib-abc/default.nix
index d643b0fb1f45..623617808abc 100644
--- a/pkgs/development/python-modules/pathlib-abc/default.nix
+++ b/pkgs/development/python-modules/pathlib-abc/default.nix
@@ -1,23 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pathlib-abc";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    pname = "pathlib_abc";
-    inherit version;
-    hash = "sha256-vsmplUco6iEJL4oRaLWc1vOAoMNQPkZuDCrJx8JiNWQ=";
+  src = fetchFromGitHub {
+    owner = "barneygale";
+    repo = "pathlib-abc";
+    tag = version;
+    hash = "sha256-Amr5yrdmS0jx1dnakstgE7JFs4QzNK150aG51GUrc2Y=";
   };
 
   build-system = [ hatchling ];
@@ -26,11 +24,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
+  meta = {
     description = "Python base classes for rich path objects";
     homepage = "https://github.com/barneygale/pathlib-abc";
-    changelog = "https://github.com/barneygale/pathlib-abc/blob/${version}/CHANGES.rst";
-    license = licenses.psfl;
+    changelog = "https://github.com/barneygale/pathlib-abc/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.psfl;
     maintainers = [ ];
   };
 }
