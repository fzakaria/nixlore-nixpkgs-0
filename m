From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] haskell.packages.ghc914.cabal-install: drop process/semaphore-compat overrides
Date: Sat, 21 Nov 2026 12:32:43 +0000
Message-ID: <591265.patch.284a09a6323a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/284a09a6323ae7f97b65b43129c444ba00d10f58
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.14.2 bundles process 1.6.30.0 and semaphore-compat 2.0.1, which
satisfy the bounds of Cabal 3.18 and cabal-install 3.18, so the
overrides (and the dontCheck workarounds for mixed process versions)
are no longer needed.
---
 .../configuration-ghc-9.14.x.nix              | 32 -------------------
 1 file changed, 32 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 68e40f7456aa..c55a2caba085 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -101,38 +101,6 @@ with haskellLib;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
 
-  # Cabal 3.18 excludes process 1.6.26.1, which ships with GHC 9.14.1.
-  # Use a newer process for Cabal 3.18 and for everything in the
-  # cabal-install closure that depends on process directly.
-  Cabal_3_18_2_0 = super.Cabal_3_18_2_0.override {
-    process = self.process_1_6_30_0;
-  };
-  inherit
-    (
-      let
-        withNewProcess = pkg: pkg.override { process = self.process_1_6_30_0; };
-        processOverlay = cself: csuper: {
-          echo = withNewProcess csuper.echo;
-          edit-distance = withNewProcess csuper.edit-distance;
-          hooks-exe = withNewProcess csuper.hooks-exe;
-          open-browser = withNewProcess csuper.open-browser;
-          # Test suites depend on tasty, which links the GHC-bundled process
-          hackage-security = dontCheck csuper.hackage-security;
-        };
-      in
-      {
-        cabal-install = (super.cabal-install.overrideScope processOverlay).override {
-          process = self.process_1_6_30_0;
-          # GHC 9.14 ships semaphore-compat 1.0.0, cabal-install 3.18 needs >= 2.0.1
-          semaphore-compat = self.semaphore-compat_2_0_1;
-        };
-        cabal-install-solver = dontCheck (super.cabal-install-solver.overrideScope processOverlay);
-      }
-    )
-    cabal-install
-    cabal-install-solver
-    ;
-
   # hlint does not support GHC 9.14 yet, it requires ghc-lib-parser 9.12
   # https://github.com/ndmitchell/hlint/issues/1672
   hlint = markBroken super.hlint;
