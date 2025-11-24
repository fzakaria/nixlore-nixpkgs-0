From: "cybermanu84" <cybermanu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ccxt: init at 4.5.20
Date: Mon, 24 Nov 2025 21:47:56 +0000
Message-ID: <464708.patch.1ad0d1ca32a8@nixpkgs.nixlore.dev>
In-Reply-To: <464708@nixpkgs.nixlore.dev>
References: <464708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464708/commits/1ad0d1ca32a88cd947ea71db73cb548af36cbe13
X-GitHub-Login: cybermanu84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 14 ++++++---
 .../python-modules/ccxt/default.nix           | 29 ++++++++++---------
 pkgs/top-level/python-packages.nix            | 20 ++++++-------
 3 files changed, 34 insertions(+), 29 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a602732ce4eb..e9e66c76c24a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3,12 +3,12 @@
    ```nix
    handle = {
      # Required
-     name = "Your name";
-     github = "GithubUsername";
-     githubId = your-github-id;
+     name = "";
+     github = "";
+     githubId = ;
 
      # Optional
-     email = "address@example.org";
+     email = "";
      matrix = "@user:example.org";
      keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
@@ -5524,6 +5524,12 @@
     github = "cybardev";
     githubId = 50134239;
   };
+  cybermanu84 = {
+    email = "cybermanu@gmail.com";
+    name = "Emmanuel Le Calonnec";
+    github = "cybermanu84";
+    githubId = 14197102;
+  };
   cybershadow = {
     name = "Vladimir Panteleev";
     email = "nixpkgs@cy.md";
diff --git a/pkgs/development/python-modules/ccxt/default.nix b/pkgs/development/python-modules/ccxt/default.nix
index dd81c720c41a..0cb896fcc1e7 100644
--- a/pkgs/development/python-modules/ccxt/default.nix
+++ b/pkgs/development/python-modules/ccxt/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, setuptools
-, requests
-, certifi
-, aiohttp
-, cryptography
-, aiodns
-, yarl
-, typing-extensions
-, coincurve
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  requests,
+  certifi,
+  aiohttp,
+  cryptography,
+  aiodns,
+  yarl,
+  typing-extensions,
+  coincurve,
 }:
 
 buildPythonPackage rec {
@@ -51,6 +52,6 @@ buildPythonPackage rec {
     description = "Cryptocurrency trading library";
     homepage = "https://github.com/ccxt/ccxt";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ cybermanu84 ]; 
+    maintainers = with lib.maintainers; [ cybermanu84 ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dec534cb4645..ebe8571ec654 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18975,20 +18975,18 @@ self: super: with self; {
     lib.mapAttrs
       (
         name: grammarDrv:
-          callPackage ../development/python-modules/tree-sitter-grammars { inherit name grammarDrv; }
+        callPackage ../development/python-modules/tree-sitter-grammars { inherit name grammarDrv; }
       )
       (
         # Filtering grammars not compatible with current py-tree-sitter version
-        lib.filterAttrs
-          (
-            name: value:
-              !(builtins.elem name [
-                "tree-sitter-go-template"
-                "tree-sitter-sql"
-                "tree-sitter-templ"
-              ])
-          )
-          pkgs.tree-sitter.builtGrammars
+        lib.filterAttrs (
+          name: value:
+          !(builtins.elem name [
+            "tree-sitter-go-template"
+            "tree-sitter-sql"
+            "tree-sitter-templ"
+          ])
+        ) pkgs.tree-sitter.builtGrammars
       )
   );
 
