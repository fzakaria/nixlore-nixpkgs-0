From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] haskell-timezone-series: jailbreak for ghc-9.12.x to allow latest time library
Date: Wed, 23 Jul 2025 11:57:28 +0000
Message-ID: <427726.patch.2e1877bc90f9@nixpkgs.nixlore.dev>
In-Reply-To: <427726@nixpkgs.nixlore.dev>
References: <427726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427726/commits/2e1877bc90f9baf9a53119da0bbac4cce0cce3ee
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 705b4261058f..633ac6e4f752 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -114,6 +114,7 @@ with haskellLib;
     self.syb
     self.HUnit
   ] super.ghc-exactprint_1_12_0_0;
+  timezone-series = doJailbreak super.timezone-series; # time <1.14
 
   #
   # Test suite issues
