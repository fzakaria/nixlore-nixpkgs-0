From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] haskell.packages.ghc914.hlint: mark broken
Date: Sat, 21 Nov 2026 12:31:43 +0000
Message-ID: <591265.patch.1835134c9c55@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1835134c9c55116007476ed3567796dad2db8ea2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 7f016607c084..ba022954fd2d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -133,6 +133,10 @@ with haskellLib;
     cabal-install-solver
     ;
 
+  # hlint does not support GHC 9.14 yet, it requires ghc-lib-parser 9.12
+  # https://github.com/ndmitchell/hlint/issues/1672
+  hlint = markBroken super.hlint;
+
   ormolu = doDistribute self.ormolu_0_9_0_0;
   fourmolu = doDistribute self.fourmolu_0_20_1_0;
 
