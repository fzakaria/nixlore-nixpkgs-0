From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] tree-sitter-grammars: allow grammar sources to reference each other
Date: Fri, 20 Nov 2026 18:46:41 +0000
Message-ID: <590959.patch.14d8ceeaac4c@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/14d8ceeaac4c04f8a7c9b2c36d1d8a99fd20e90a
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/README.md | 13 +++++++++++++
 .../tr/tree-sitter/grammars/default.nix        | 18 ++++++++++--------
 .../tree-sitter/grammars/grammar-sources.nix   |  2 +-
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/README.md b/pkgs/by-name/tr/tree-sitter/grammars/README.md
index 623c581c63ec..640a5b11f7be 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/README.md
+++ b/pkgs/by-name/tr/tree-sitter/grammars/README.md
@@ -87,6 +87,19 @@ To use [other fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fet
 }
 ```
 
+## Grammars Sharing a Source
+
+Some repositories provide more than one grammar (e.g. `ocaml` and `ocaml_interface`).
+Rather than duplicating fields, derive the extra grammar from the primary entry through `self`:
+
+```nix
+{
+  ocaml-interface = self.ocaml // {
+    language = "ocaml_interface";
+  };
+}
+```
+
 ## Modifying Build Behaviour
 
 Additional attributes in the grammar definition are forwarded to `buildGrammar`, and then to `mkDerivation`.
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/default.nix b/pkgs/by-name/tr/tree-sitter/grammars/default.nix
index a9a3dffcc78f..8d7c20a174c8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/default.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/default.nix
@@ -13,14 +13,16 @@ let
   /**
     Set of grammar sources. See ./grammar-sources.nix to define a new grammar.
   */
-  grammar-sources = import ./grammar-sources.nix {
-    inherit
-      lib
-      fetchpatch
-      fetchFromGitLab
-      stdenv
-      ;
-  };
+  grammar-sources = lib.fix (
+    import ./grammar-sources.nix {
+      inherit
+        lib
+        fetchpatch
+        fetchFromGitLab
+        stdenv
+        ;
+    }
+  );
 
   /**
     Parse a flakeref style string to { type, owner, repo, ref }
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 190bc35aa113..6b7da3190db8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -5,7 +5,7 @@
   stdenv,
 }:
 
-{
+self: {
 
   ada = {
     version = "0.9.0";
