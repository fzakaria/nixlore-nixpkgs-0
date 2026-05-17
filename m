From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] top-level/release-haskell.nix: test more packages on GHC 9.14.1
Date: Sun, 17 May 2026 14:02:55 +0000
Message-ID: <521260.patch.e58f85ec8d52@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/e58f85ec8d521b83d1520566d5d92d6b44f06547
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 33 ++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 9e57f003d332..d930e5c6e7cd 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -68,6 +68,7 @@ let
     ghc984
     ghc9103
     ghc9125
+    ghc9141
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
@@ -525,11 +526,18 @@ let
         compilerNames.ghc948
       ] released;
       Cabal_3_10_3_0 = lib.subtractLists [
-        # time < 1.13 conflicts with time == 1.14.*
+        # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
         compilerNames.ghc9125
+        compilerNames.ghc9141
+      ] released;
+      Cabal_3_12_1_0 = lib.subtractLists [
+        # time < 1.15 conflicts with time == 1.15.*
+        compilerNames.ghc9141
+      ] released;
+      Cabal_3_14_2_0 = lib.subtractLists [
+        # time < 1.15 conflicts with time == 1.15.*
+        compilerNames.ghc9141
       ] released;
-      Cabal_3_12_1_0 = released;
-      Cabal_3_14_2_0 = released;
       Cabal_3_16_1_0 = released;
       cabal2nix = released;
       cabal2nix-unstable = released;
@@ -547,11 +555,16 @@ let
         compilerNames.ghc910
       ];
       haskell-debugger = [
+        compilerNames.ghc9141
         compilerNames.ghc9142
       ];
       haskell-language-server = released;
       hoogle = released;
-      hlint = released;
+      hlint = lib.subtractLists [
+        # https://github.com/ndmitchell/hlint/issues/1672
+        # https://github.com/ndmitchell/hlint/pull/1673
+        compilerNames.ghc9141
+      ] released;
       hpack = released;
       hsdns = released;
       iserv-proxy = released;
@@ -564,10 +577,14 @@ let
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
       ghc-source-gen = released;
-      ghc-tags = released;
+      ghc-tags = lib.subtractLists [
+        # https://github.com/arybczak/ghc-tags/pull/31
+        compilerNames.ghc9141
+      ] released;
       hashable = released;
       primitive = released;
       scrod = [
+        compilerNames.ghc9141
         compilerNames.ghc9142
       ];
       semaphore-compat = [
@@ -575,7 +592,11 @@ let
         # requires unix >= 2.8.1.0 which implies GHC >= 9.6 for us.
         compilerNames.ghc967
       ];
-      weeder = released;
+      weeder = lib.subtractLists [
+        # Currently (2026-08-13) blocked on
+        # https://github.com/kcsongor/generic-lens/issues/174
+        compilerNames.ghc9141
+      ] released;
 
       # MicroHs core packages
       ghc-compat = [
