From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] top-level/release-haskell.nix: drop ghc9125 exclusions
Date: Tue, 23 Jun 2026 21:36:36 +0000
Message-ID: <534745.patch.a8988fede02d@nixpkgs.nixlore.dev>
In-Reply-To: <534745@nixpkgs.nixlore.dev>
References: <534745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534745/commits/a8988fede02d6664d3af5de17f74f3753d33d734
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages need to work in the default package set anyways!
---
 pkgs/top-level/release-haskell.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 7ddd9cdeed88..f2bc7367d527 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -554,9 +554,7 @@ let
       ];
       haskell-language-server = released;
       hoogle = released;
-      hlint = lib.subtractLists [
-        compilerNames.ghc9125
-      ] released;
+      hlint = released;
       hpack = released;
       hsdns = released;
       iserv-proxy = released;
@@ -567,12 +565,8 @@ let
       ghc-lib = released;
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
-      ghc-source-gen = lib.subtractLists [
-        compilerNames.ghc9125
-      ] released;
-      ghc-tags = lib.subtractLists [
-        compilerNames.ghc9125
-      ] released;
+      ghc-source-gen = released;
+      ghc-tags = released;
       hashable = released;
       primitive = released;
       scrod = [
@@ -583,9 +577,7 @@ let
         # requires unix >= 2.8.1.0 which implies GHC >= 9.6 for us.
         compilerNames.ghc967
       ];
-      weeder = lib.subtractLists [
-        compilerNames.ghc9125
-      ] released;
+      weeder = released;
 
       # MicroHs core packages
       ghc-compat = [
