From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] haskellPackages.lager: disable nonterminating test suite
Date: Mon, 04 May 2026 09:24:22 +0000
Message-ID: <516396.patch.c461129fd554@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/c461129fd5545b855aadd04f9233496a60896542
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f88ad83dd957..038feab79e72 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -185,6 +185,10 @@ builtins.intersectAttrs super {
     }) super.threadscope
   );
 
+  # Test suite loops forever by design (?!)
+  # https://hackage-content.haskell.org/package/lager-1.0.0.0/src/test/Main.hs
+  lager = dontCheck super.lager;
+
   # Binary may be used separately for e.g. editor integrations
   cabal-cargs = enableSeparateBinOutput super.cabal-cargs;
 
