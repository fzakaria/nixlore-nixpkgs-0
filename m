From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Mon, 31 Aug 2026 23:11:43 +0000
Message-ID: <558615.patch.a4390c31f5f3@nixpkgs.nixlore.dev>
In-Reply-To: <558615@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615/commits/a4390c31f5f349775fd68e18871f3f948a173d08
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.14.x.nix              | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 87f893cfef7e..81304a3c74cc 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -96,6 +96,25 @@ with haskellLib;
   primitive = doJailbreak (dontCheck super.primitive); # base <4.22 and a lot of dependencies on packages not yet working.
   splitmix = doJailbreak super.splitmix; # base <4.22
 
+  Cabal_3_14_2_0 =
+    overrideCabal
+      (drv: {
+        # avoid the GHC profiling compiler panic: GHC.StgToCmm.Env: variable not found
+        enableLibraryProfiling = false;
+        # https://github.com/haskell/cabal/pull/10814
+        # https://github.com/haskell/cabal/pull/11127
+        postPatch = (drv.postPatch or "") + ''
+          substituteInPlace Cabal.cabal \
+            --replace-fail "containers >= 0.5.8.0  && < 0.8" "containers >= 0.5.8.0  && < 0.9" \
+            --replace-fail "time       >= 1.4.0.1  && < 1.15" "time       >= 1.4.0.1  && < 1.16"
+        '';
+      })
+      (
+        super.Cabal_3_14_2_0.override {
+          # containers <0.8 and time <1.15
+          Cabal-syntax = doJailbreak super.Cabal-syntax_3_14_2_0;
+        }
+      );
   # https://github.com/phadej/boring/issues/48
   boring = doJailbreak super.boring;
   # https://github.com/haskellari/indexed-traversable/issues/49
