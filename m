From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] haskellPackages.Cabal_3_18_1_0: wire up with matching Cabal-syntax
Date: Sun, 17 May 2026 14:04:00 +0000
Message-ID: <521260.patch.f6a92561fcca@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/f6a92561fcca0ae43823f297e44596115bc9a23a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 pkgs/top-level/release-haskell.nix                        | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0e167252d11b..b67c6b01668b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -73,6 +73,12 @@ with haskellLib;
         )
       );
 
+  Cabal_3_18_1_0 = doDistribute (
+    super.Cabal_3_18_1_0.override {
+      Cabal-syntax = self.Cabal-syntax_3_18_1_0;
+    }
+  );
+
   # Needs matching version of Cabal
   Cabal-hooks = super.Cabal-hooks.override {
     Cabal = self.Cabal_3_16_1_0;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 51ab40e2a409..8e7b5e535a5e 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -543,6 +543,7 @@ let
         compilerNames.ghc9142
       ] released;
       Cabal_3_16_1_0 = released;
+      Cabal_3_18_1_0 = released;
       cabal2nix = released;
       cabal2nix-unstable = released;
       funcmp = released;
