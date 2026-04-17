From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/73] haskellPackages.comonad-coactions: work around erroneous bound
Date: Fri, 17 Apr 2026 12:29:31 +0000
Message-ID: <510883.patch.77f0a59975cb@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/77f0a59975cbf70e757cd0d4fce00fef71e5bce2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite can be built with QuickCheck < 2.16 now, but requires a
newer version of template-haskell than GHC 9.10.3 provides.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 968b7c36d34c..e4f05977f8e4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -456,9 +456,9 @@ with haskellLib;
   # https://github.com/raehik/binrep/issues/14
   binrep = warnAfterVersion "1.1.0" (doJailbreak super.binrep);
 
-  # Does not support QuickCheck == 2.15.*
-  # https://codeberg.org/noiioiu/comonad-coactions/issues/1
-  comonad-coactions = dontCheck super.comonad-coactions;
+  # Test suite can't be built with GHC 9.10, incorrect lower bound on t-h
+  # https://codeberg.org/noiioiu/comonad-coactions/issues/1#issuecomment-14082215
+  comonad-coactions = dontCheck (doJailbreak super.comonad-coactions);
 
   # doctests don't evaluate properly
   # https://github.com/morphismtech/distributors/issues/23
