From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Revert "python3Packages.tree-sitter: 0.24.0 -> 0.24.0-unstable-2025-06-02"
Date: Fri, 25 Jul 2025 18:38:27 +0000
Message-ID: <428417.patch.726e1f55024b@nixpkgs.nixlore.dev>
In-Reply-To: <428417@nixpkgs.nixlore.dev>
References: <428417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428417/commits/726e1f55024b63d7ba673a5f49d94f7139f471ee
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2e433f173c7bfe7ff02b01ad355c7eedb8621eda.
---
 .../python-modules/tree-sitter/default.nix    | 30 +++++++------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 19f839ffcb61..1ca0885a73ac 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter";
-  version = "0.24.0-unstable-2025-06-02";
+  version = "0.24.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,8 +23,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "py-tree-sitter";
-    rev = "9c78f3b8d10f81b97fbb2181c9333323d6375480";
-    hash = "sha256-jPqTraGrYFXBlci4Zaleyp/NTQhvuI39tYWRckjnV2E=";
+    tag = "v${version}";
+    hash = "sha256-ZDt/8suteaAjGdk71l8eej7jDkkVpVDBIZS63SA8tsU=";
     fetchSubmodules = true;
   };
 
@@ -56,21 +56,11 @@ buildPythonPackage rec {
     "test_dot_graphs"
   ];
 
-  meta =
-    let
-      # for an -unstable version, we grab the release notes for the last tagged
-      # version it is based upon
-      lastTag = lib.pipe version [
-        lib.splitVersion
-        (lib.take 3)
-        (lib.concatStringsSep ".")
-      ];
-    in
-    {
-      description = "Python bindings to the Tree-sitter parsing library";
-      homepage = "https://github.com/tree-sitter/py-tree-sitter";
-      changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/v${lastTag}";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ fab ];
-    };
+  meta = {
+    description = "Python bindings to the Tree-sitter parsing library";
+    homepage = "https://github.com/tree-sitter/py-tree-sitter";
+    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
 }
