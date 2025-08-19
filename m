From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tree-sitter: add powershell grammar
Date: Tue, 19 Aug 2025 22:26:16 +0000
Message-ID: <435115.patch.112dd32f4e5b@nixpkgs.nixlore.dev>
In-Reply-To: <435115@nixpkgs.nixlore.dev>
References: <435115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435115/commits/112dd32f4e5b599c85a751643dc808e272e6b8e8
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix |  1 +
 .../grammars/tree-sitter-powershell.json           | 14 ++++++++++++++
 .../tools/parsing/tree-sitter/update.nix           |  4 ++++
 3 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-powershell.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 4769ff0013db..ae94eb4fc42e 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -78,6 +78,7 @@
   tree-sitter-pgn = lib.importJSON ./tree-sitter-pgn.json;
   tree-sitter-php = lib.importJSON ./tree-sitter-php.json;
   tree-sitter-pioasm = lib.importJSON ./tree-sitter-pioasm.json;
+  tree-sitter-powershell = lib.importJSON ./tree-sitter-powershell.json;
   tree-sitter-prisma = lib.importJSON ./tree-sitter-prisma.json;
   tree-sitter-proto = lib.importJSON ./tree-sitter-proto.json;
   tree-sitter-pug = lib.importJSON ./tree-sitter-pug.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-powershell.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-powershell.json
new file mode 100644
index 000000000000..5ed41f6637ac
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-powershell.json
@@ -0,0 +1,14 @@
+{
+  "url": "https://github.com/airbus-cert/tree-sitter-powershell",
+  "rev": "96ab1da05cfb55b52ee7000b4be8a4b6fad232f5",
+  "date": "2025-08-01T09:33:53+02:00",
+  "path": "/nix/store/bl9rp6h6jzxnvfh03bppcpngi45vd5zz-tree-sitter-powershell",
+  "sha256": "1nhy412x7l9p06kxihlnjvi6wca3xqb7m1zjkl6vrgn62k91wjwb",
+  "hash": "sha256-i0se0hTGvrwNnfKHehbuQzFu4paWwtinATfR00UgHto=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "fetchTags": false,
+  "leaveDotGit": false,
+  "rootDir": ""
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index e2d3192611cb..b900572f1d33 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -496,6 +496,10 @@ let
       orga = "crystal-lang-tools";
       repo = "tree-sitter-crystal";
     };
+    "tree-sitter-powershell" = {
+      orga = "airbus-cert";
+      repo = "tree-sitter-powershell";
+    };
   };
 
   pinnedGrammars = [
