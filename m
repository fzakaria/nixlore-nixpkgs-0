From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.tree-sitter: fetch from PyPi
Date: Fri, 25 Jul 2025 18:38:32 +0000
Message-ID: <428417.patch.21c5e94d2907@nixpkgs.nixlore.dev>
In-Reply-To: <428417@nixpkgs.nixlore.dev>
References: <428417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428417/commits/21c5e94d2907537c5e16e3b493f15e6703b1dc11
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to be updated according to the release cadence of the
entire ecosystem, not as github tags are pushed.

See: https://github.com/NixOS/nixpkgs/pull/425177
---
 .../python-modules/tree-sitter/default.nix        | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 1ca0885a73ac..4c176538beb0 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
+  fetchPypi,
   pythonOlder,
   setuptools,
   tree-sitter-python,
@@ -20,12 +19,9 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.10";
 
-  src = fetchFromGitHub {
-    owner = "tree-sitter";
-    repo = "py-tree-sitter";
-    tag = "v${version}";
-    hash = "sha256-ZDt/8suteaAjGdk71l8eej7jDkkVpVDBIZS63SA8tsU=";
-    fetchSubmodules = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
   };
 
   # see https://github.com/tree-sitter/py-tree-sitter/issues/330#issuecomment-2629403946
@@ -36,7 +32,6 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     tree-sitter-python
     tree-sitter-rust
     tree-sitter-html
@@ -59,7 +54,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings to the Tree-sitter parsing library";
     homepage = "https://github.com/tree-sitter/py-tree-sitter";
-    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${src.tag}";
+    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
