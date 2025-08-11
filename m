From: "Aidan" <aidanzcase@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-slint: init tree-sitter-slint
Date: Mon, 11 Aug 2025 02:26:07 +0000
Message-ID: <432680.patch.f8b011b0c947@nixpkgs.nixlore.dev>
In-Reply-To: <432680@nixpkgs.nixlore.dev>
References: <432680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432680/commits/f8b011b0c947ab5c51cd17fbb82425d8cbfe289a
X-GitHub-Login: powpingdone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an out of band tree-sitter implementation for the Slint
language. The repo is a copy of the directory within the Slint
monorepo, and is only used for copying the slint tree-sitter
server. Since it is outside the tree-sitter org, add it here as a
third-party implementation.

See https://github.com/slint-ui/tree-sitter-slint (and the repo folder
it mirrors from
https://github.com/slint-ui/slint/tree/master/editors/tree-sitter-slint)
for the implementation.
---
 .../tools/parsing/tree-sitter/grammars/default.nix |  1 +
 .../tree-sitter/grammars/tree-sitter-slint.json    | 14 ++++++++++++++
 .../tools/parsing/tree-sitter/update.nix           |  4 ++++
 3 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index b8ad14bda344..f7c354082bd1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -95,6 +95,7 @@
   tree-sitter-scala = lib.importJSON ./tree-sitter-scala.json;
   tree-sitter-scheme = lib.importJSON ./tree-sitter-scheme.json;
   tree-sitter-scss = lib.importJSON ./tree-sitter-scss.json;
+  tree-sitter-slint = lib.importJSON ./tree-sitter-slint.json;
   tree-sitter-smithy = lib.importJSON ./tree-sitter-smithy.json;
   tree-sitter-solidity = lib.importJSON ./tree-sitter-solidity.json;
   tree-sitter-sparql = lib.importJSON ./tree-sitter-sparql.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json
new file mode 100644
index 000000000000..1ebd0fab512f
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-slint.json
@@ -0,0 +1,14 @@
+{
+  "url": "https://github.com/slint-ui/tree-sitter-slint",
+  "rev": "96bc969d20ff347030519184ea2467f4046a524d",
+  "date": "2025-07-13T19:36:58Z",
+  "path": "/nix/store/vns80yp0k4hpjrdxyasbijnj1q2v1rlf-tree-sitter-slint",
+  "sha256": "0q55q7rjf53jvhdxxr4qbnxwi5j1vxbda6g9pw18swn11nw72dn9",
+  "hash": "sha256-yTZxuA3Bco0Cv+kZ1VbfQZbIu12Y5N4b3HIUJ/PBpWA=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "fetchTags": false,
+  "leaveDotGit": false,
+  "rootDir": ""
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index ed448c56fb86..58da6009b4f5 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -492,6 +492,10 @@ let
       orga = "crystal-lang-tools";
       repo = "tree-sitter-crystal";
     };
+    "tree-sitter-slint" = {
+      orga = "slint-ui";
+      repo = "tree-sitter-slint";
+    };
   };
 
   pinnedGrammars = [
