From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/73] haskell.packages.ghc94.haskell-language-server: Add deprecation warning
Date: Wed, 15 Oct 2025 13:11:57 +0000
Message-ID: <452254.patch.301ed41ae6e3@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/301ed41ae6e3071d7214f65ae2be9f9b579dfa43
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.4.x.nix               | 37 +++----------------
 1 file changed, 5 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 0b723af7b578..e26f612d821e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -136,38 +136,11 @@ self: super: {
 
   haddock-library = doJailbreak super.haddock-library;
   path = self.path_0_9_5;
-  inherit
-    (
-      let
-        hls_overlay = lself: lsuper: {
-          Cabal-syntax = lself.Cabal-syntax_3_10_3_0;
-          Cabal = lself.Cabal_3_10_3_0;
-          extensions = dontCheck (doJailbreak (lself.extensions_0_1_0_1));
-        };
-      in
-      lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
-        apply-refact = addBuildDepend self.data-default-class super.apply-refact;
-        floskell = doJailbreak super.floskell;
-        fourmolu = doJailbreak (dontCheck self.fourmolu_0_14_0_0); # ansi-terminal, Diff
-        haskell-language-server = addBuildDepends [
-          self.retrie
-          self.floskell
-        ] super.haskell-language-server;
-        hlint = self.hlint_3_6_1;
-        ormolu = doJailbreak self.ormolu_0_7_2_0; # ansi-terminal
-        retrie = doJailbreak (unmarkBroken super.retrie);
-        stylish-haskell = self.stylish-haskell_0_14_5_0;
-      }
-    )
-    apply-refact
-    floskell
-    fourmolu
-    haskell-language-server
-    hlint
-    ormolu
-    retrie
-    stylish-haskell
-    ;
+
+  haskell-language-server =
+    lib.throwIf config.allowAliases
+      "haskell-language-server has dropped support for ghc 9.4 in version 2.12.0.0, please use a newer ghc version or an older nixpkgs"
+      (markBroken super.haskell-language-server);
 
   # directory-ospath-streaming requires the ospath API in core packages
   # filepath, directory and unix.
