From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.hnix: run test suite
Date: Sat, 13 Sep 2025 14:11:18 +0000
Message-ID: <442633.patch.1311fa28b3b5@nixpkgs.nixlore.dev>
In-Reply-To: <442633@nixpkgs.nixlore.dev>
References: <442633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442633/commits/1311fa28b3b599936331fb4b4162b11840b513ed
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs nix-instantiate(1) to compare evaluation against upstream Nix, though some
tests are not possible to run without a Nix daemon and will fail while trying to connect
to the daemon socket.
---
 .../haskell-modules/configuration-common.nix       |  2 +-
 .../haskell-modules/configuration-nix.nix          | 14 +++++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c1a239bb3b..a933eadf2c4d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -901,7 +901,7 @@ with haskellLib;
 
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   # 2024-01-15: too strict bound on free < 5.2
-  hnix = doJailbreak (dontCheck super.hnix);
+  hnix = doJailbreak super.hnix;
   # 2025-09-13: too strict bound on algebraic-graphs
   hnix-store-core = warnAfterVersion "0.6.1.0" (doJailbreak super.hnix-store-core);
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8234aa829256..16573cbe5051 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -272,7 +272,19 @@ builtins.intersectAttrs super {
   ormolu = self.generateOptparseApplicativeCompletions [ "ormolu" ] (
     enableSeparateBinOutput super.ormolu
   );
-  hnix = self.generateOptparseApplicativeCompletions [ "hnix" ] super.hnix;
+
+  hnix = lib.pipe super.hnix [
+    (self.generateOptparseApplicativeCompletions [ "hnix" ])
+    # For nix-instantiate(1)
+    (addTestToolDepends [ pkgs.nix ])
+    (overrideCabal (drv: {
+      testFlags = drv.testFlags or [ ] ++ [
+        "-p"
+        # Need to connect to the Nix daemon (?)
+        "!(/eval-okay-context-introspection/ || /eval-okay-context/ || /eval-okay-eq-derivations/ || /eval-okay-path/)"
+      ];
+    }))
+  ];
 
   # Provides a library and an executable (pretty-derivation)
   nix-derivation = enableSeparateBinOutput super.nix-derivation;
