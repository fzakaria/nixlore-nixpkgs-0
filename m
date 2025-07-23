From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskell-cabal-plan: jailbreak for ghc-9.12.x to allow latest base library
Date: Wed, 23 Jul 2025 11:57:29 +0000
Message-ID: <427726.patch.b68c98e6aba5@nixpkgs.nixlore.dev>
In-Reply-To: <427726@nixpkgs.nixlore.dev>
References: <427726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427726/commits/b68c98e6aba5cd7734e6181b32f222515a66c8d1
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 633ac6e4f752..7d5f07f61fbe 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -115,6 +115,7 @@ with haskellLib;
     self.HUnit
   ] super.ghc-exactprint_1_12_0_0;
   timezone-series = doJailbreak super.timezone-series; # time <1.14
+  cabal-plan = doJailbreak super.cabal-plan; # base <4.21
 
   #
   # Test suite issues
