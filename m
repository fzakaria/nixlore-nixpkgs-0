From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] haskell.packages.ghc912: drop obsolete overrides
Date: Thu, 31 Jul 2025 10:47:57 +0000
Message-ID: <429810.patch.380a1f7b76bc@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/380a1f7b76bcff449d426fd8d434575a1e331c86
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All these packages are the default from Stackage now, curiously even the
ghc-* packages that have >= 9.12 versions.
---
 .../haskell-modules/configuration-ghc-9.12.x.nix   | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 50cd0186f25e..14b04a92bfe6 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -73,29 +73,15 @@ with haskellLib;
   # Hand pick versions that are compatible with ghc 9.12 and base 4.21
   #
 
-  extra = doDistribute self.extra_1_8;
   htree = doDistribute self.htree_0_2_0_0;
-  tagged = doDistribute self.tagged_0_8_9;
-  time-compat = doDistribute self.time-compat_1_9_8;
   extensions = doDistribute self.extensions_0_1_0_3;
-  ghc-syntax-highlighter = doDistribute self.ghc-syntax-highlighter_0_0_13_0;
-  ghc-lib = doDistribute self.ghc-lib_9_12_2_20250421;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_12_2_20250421;
-  ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_12_0_0;
-  hlint = doDistribute self.hlint_3_10;
-  # fourmolu checks require Diff > 1.0, which is not yet supported by various other deps of hls.
-  fourmolu = doDistribute (dontCheck self.fourmolu_0_18_0_0);
-  ormolu = doDistribute self.ormolu_0_8_0_0;
-  stylish-haskell = doDistribute self.stylish-haskell_0_15_1_0;
-  apply-refact = doDistribute self.apply-refact_0_15_0_0;
 
   #
   # Jailbreaks
   #
 
   large-generics = doJailbreak super.large-generics; # base <4.20
-  time-compat_1_9_8 = doJailbreak super.time-compat_1_9_8; # too strict lower bound on QuickCheck
   cpphs = overrideCabal (drv: {
     # jail break manually the conditional dependencies
     postPatch = ''
