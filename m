From: "Artem Pelenitsyn" <a.pelenitsyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.{smtlib-backends-tests, liquidhaskell-boot, liquidhaskell, rest-rewrite}: no jailbreak needed anymore
Date: Mon, 25 Aug 2025 13:05:29 +0000
Message-ID: <436771.patch.67dba26a99fc@nixpkgs.nixlore.dev>
In-Reply-To: <436771@nixpkgs.nixlore.dev>
References: <436771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436771/commits/67dba26a99fc67a33ac51feb9850cefdbb04e112
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1b1825f619a4..fc968246afc5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3232,23 +3232,10 @@ with haskellLib;
       + "/libssh2";
   } super.libssh2;
 
-  # 2025-8-13: Too strict bound on tasty <1.15; relaxed on Hackage as of today
-  smtlib-backends-tests = doJailbreak super.smtlib-backends-tests;
-
   # 2025-8-19: dontCheck because of: https://github.com/ucsd-progsys/liquid-fixpoint/issues/760
   # i.e. tests assume existence of .git and also fail for some versions of CVC5,
   # including the current one in nixpkgs.
   liquid-fixpoint = dontCheck super.liquid-fixpoint;
-
-  # 2025-8-18: Too strict bound on Diff <0.6; relaxed on Hackage as of today
-  liquidhaskell-boot = doJailbreak super.liquidhaskell-boot;
-
-  # 2025-8-19: jailbreak because of the restrictive bytestring ==0.12.1.0,
-  # but we have 0.12.2.0. This was relaxed on Hackage to allow 0.12.2.0 on 2025-08-17.
-  liquidhaskell = doJailbreak super.liquidhaskell;
-
-  # 2025-8-13: Too strict bound on QuickCheck <2.15; relaxed on Hackage as of today
-  rest-rewrite = doJailbreak super.rest-rewrite;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
