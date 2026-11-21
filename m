From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] haskell.packages.ghc914.cabal-install: use process 1.6.30.0 for Cabal 3.18
Date: Sat, 21 Nov 2026 12:31:41 +0000
Message-ID: <591265.patch.a514016a871d@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/a514016a871d84f5a3a5a076ce4e102b61fbbdad
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cabal 3.18.1.0 excludes process 1.6.26.1, the version bundled with
GHC 9.14.1. Build Cabal 3.18 and the process-dependent packages in the
cabal-install closure against process 1.6.30.0, and disable test suites
that would mix both process versions via tasty.
---
 .../configuration-ghc-9.14.x.nix              | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index ba0e2bd05711..37e4431b146a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -101,6 +101,34 @@ with haskellLib;
   ghc-lib-parser = doDistribute self.ghc-lib-parser_9_14_1_20251220;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_14_2_0;
 
+  # Cabal 3.18 excludes process 1.6.26.1, which ships with GHC 9.14.1.
+  # Use a newer process for Cabal 3.18 and for everything in the
+  # cabal-install closure that depends on process directly.
+  Cabal_3_18_1_0 = super.Cabal_3_18_1_0.override {
+    process = self.process_1_6_30_0;
+  };
+  inherit
+    (
+      let
+        withNewProcess = pkg: pkg.override { process = self.process_1_6_30_0; };
+        processOverlay = cself: csuper: {
+          echo = withNewProcess csuper.echo;
+          edit-distance = withNewProcess csuper.edit-distance;
+          hooks-exe = withNewProcess csuper.hooks-exe;
+          open-browser = withNewProcess csuper.open-browser;
+          # Test suites depend on tasty, which links the GHC-bundled process
+          hackage-security = dontCheck csuper.hackage-security;
+        };
+      in
+      {
+        cabal-install = withNewProcess (super.cabal-install.overrideScope processOverlay);
+        cabal-install-solver = dontCheck (super.cabal-install-solver.overrideScope processOverlay);
+      }
+    )
+    cabal-install
+    cabal-install-solver
+    ;
+
   ormolu = doDistribute self.ormolu_0_9_0_0;
   fourmolu = doDistribute self.fourmolu_0_20_1_0;
 
