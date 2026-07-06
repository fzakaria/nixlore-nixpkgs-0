From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: support scoped grammar aliases
Date: Mon, 06 Jul 2026 14:32:48 +0000
Message-ID: <538976.patch.d5c41034b14d@nixpkgs.nixlore.dev>
In-Reply-To: <538976@nixpkgs.nixlore.dev>
References: <538976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538976/commits/d5c41034b14db2ea05113103cf563fd25d6c25c1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gate a grammar-alias overlay behind config.allowAliases, matching the
pattern used by beam-packages/java-packages, so renamed or removed
grammars can keep resolving under their old attribute names without a
top-level alias.
---
 pkgs/by-name/tr/tree-sitter/grammars/README.md   |  3 +++
 pkgs/by-name/tr/tree-sitter/grammars/aliases.nix | 16 ++++++++++++++++
 pkgs/by-name/tr/tree-sitter/package.nix          |  4 ++++
 3 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/tr/tree-sitter/grammars/aliases.nix

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/README.md b/pkgs/by-name/tr/tree-sitter/grammars/README.md
index 7357fd18fcad..623c581c63ec 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/README.md
+++ b/pkgs/by-name/tr/tree-sitter/grammars/README.md
@@ -149,6 +149,9 @@ grammars.withPlugins (p: [
 
 The scoped `withPlugins` helper receives derivations from the same overridden scope, so added or replaced grammars are visible.
 
+Deprecated or renamed grammar aliases live in [aliases.nix](aliases.nix) and are exposed only when `config.allowAliases = true`.
+An alias resolves to the same derivation as its canonical name, so `derivations`, `allGrammars`, and `withPlugins` all see it once enabled.
+
 The set also carries package-set helpers (`callPackage`, `newScope`, `overrideScope`, …) alongside the grammars, so do not iterate it directly.
 Use one of its grammar-only views instead; each reflects any `overrideScope`:
 
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/aliases.nix b/pkgs/by-name/tr/tree-sitter/grammars/aliases.nix
new file mode 100644
index 000000000000..d0719f3a63f1
--- /dev/null
+++ b/pkgs/by-name/tr/tree-sitter/grammars/aliases.nix
@@ -0,0 +1,16 @@
+{ lib }:
+_final: prev:
+let
+  checkInGrammars =
+    name: alias:
+    if builtins.hasAttr name prev then
+      throw "Alias ${name} is still in tree-sitter-grammars"
+    else
+      alias;
+
+  mapAliases = lib.mapAttrs checkInGrammars;
+in
+mapAliases {
+  # keep-sorted start block=yes
+  # keep-sorted end
+}
diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 93bdd88927ae..1968cf15d603 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   newScope,
   fetchFromGitHub,
   fetchFromGitLab,
@@ -76,6 +77,8 @@ let
   builtGrammars = lib.mapAttrs (_: lib.makeOverridable buildGrammar) grammars;
 
   hasTreeSitterPrefix = lib.hasPrefix "tree-sitter-";
+  grammarAliases = import ./grammars/aliases.nix { inherit lib; };
+
   grammarDerivationsFrom = lib.filterAttrs (
     name: value: hasTreeSitterPrefix name && lib.isDerivation value
   );
@@ -117,6 +120,7 @@ let
   grammarsScope = lib.makeScope newScope (
     self:
     builtGrammars
+    // lib.optionalAttrs config.allowAliases (grammarAliases self builtGrammars)
     // {
       derivations = grammarDerivationsFrom self;
       allGrammars = lib.filter (p: !(p.meta.broken or false)) (
