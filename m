From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] haskellPackages.dunai: drop obsolete workaround
Date: Mon, 22 Sep 2025 12:32:41 +0000
Message-ID: <445213.patch.5a2cfde34176@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/5a2cfde3417666ef74bff4bae8d24095a90bc1df
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue has been resolved upstream as reported by krank.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6da545b0bc18..da352cd09449 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -52,9 +52,6 @@ with haskellLib;
     }))
   ];
 
-  # https://github.com/ivanperez-keera/dunai/issues/427
-  dunai = addBuildDepend self.list-transformer (enableCabalFlag "list-transformer" super.dunai);
-
   # Make sure that Cabal_* can be built as-is
   Cabal_3_10_3_0 = doDistribute (
     super.Cabal_3_10_3_0.override {
