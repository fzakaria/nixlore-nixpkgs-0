From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] doc: update outdated package references
Date: Mon, 20 Jul 2026 03:13:12 +0000
Message-ID: <543687.patch.ca26b4e072b8@nixpkgs.nixlore.dev>
In-Reply-To: <543687@nixpkgs.nixlore.dev>
References: <543687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543687/commits/ca26b4e072b8dffe14212f50b11bc3cd2b23a5d2
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 9af8fe72b0e5..a90ffd7f03a5 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -22,7 +22,7 @@ are also exposed at the top level, and there is nothing Haskell specific to
 installing and using them.
 
 All of these packages are originally defined in the `haskellPackages` package set.
-The same packages are re-exposed with a reduced dependency closure for convenience (see `justStaticExecutables` or `separateBinOutput` below).
+The same packages are re-exposed with a reduced dependency closure for convenience (see `justStaticExecutables` or `enableSeparateBinOutput` below).
 
 :::{.note}
 See [](#chap-language-support) for techniques to explore package sets.
@@ -525,7 +525,7 @@ let
   inherit (haskell.lib.compose) overrideCabal;
 
   # Incremental builds work with GHC >=9.4.
-  turtle = haskell.packages.ghc944.turtle;
+  turtle = haskell.packages.ghc948.turtle;
 
   # This will do a full build of `turtle`, while writing the intermediate build products
   # (compiled modules, etc.) to the `intermediates` output.
@@ -791,7 +791,7 @@ need to build `nix-tree` with a more recent version of `brick` than the default
 one provided by `haskellPackages`:
 
 ```nix
-haskellPackages.nix-tree.override { brick = haskellPackages.brick_0_67; }
+haskellPackages.nix-tree.override { brick = haskellPackages.brick_2_12; }
 ```
 
 <!-- TODO(@sternenseemann): This belongs in the next section
@@ -1130,7 +1130,7 @@ benchmark component.
 Some library functions depend on packages from the Haskell package sets. Thus they are
 exposed from those instead of from `haskell.lib.compose` which can only access what is
 passed directly to it. When using the functions below, make sure that you are obtaining them
-from the same package set (`haskellPackages`, `haskell.packages.ghc944` etc.) as the packages
+from the same package set (`haskellPackages`, `haskell.packages.ghc948` etc.) as the packages
 you are working with or – even better – from the `self`/`final` fix point of your overlay to
 `haskellPackages`.
 
