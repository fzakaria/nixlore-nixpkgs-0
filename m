From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] haskellPackages.Cabal_3_16_0_0: ignore unix >= 2.8.6.0 bound
Date: Thu, 31 Jul 2025 10:48:17 +0000
Message-ID: <429810.patch.5d4b546d4ecf@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/5d4b546d4ecf30a09b6c11c095fdd8793bf7e5b2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/nixos/nixpkgs/commit/43ff75c408b7b for
background.
---
 .../haskell-modules/configuration-common.nix  | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ba9260a0bee8..2525abc503dc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -82,12 +82,22 @@ with haskellLib;
           }
         )
       );
-  # TODO(@sternenseemann): apply unix bound workaround
-  Cabal_3_16_0_0 = doDistribute (
-    super.Cabal_3_16_0_0.override {
-      Cabal-syntax = self.Cabal-syntax_3_16_0_0;
-    }
-  );
+  Cabal_3_16_0_0 =
+    overrideCabal
+      (drv: {
+        # Revert increased lower bound on unix since we have backported
+        # the required patch to all GHC bundled versions of unix.
+        postPatch = drv.postPatch or "" + ''
+          substituteInPlace Cabal.cabal --replace-fail "unix  >= 2.8.6.0" "unix >= 2.6.0.0"
+        '';
+      })
+      (
+        doDistribute (
+          super.Cabal_3_16_0_0.override {
+            Cabal-syntax = self.Cabal-syntax_3_16_0_0;
+          }
+        )
+      );
 
   # Needs matching version of Cabal
   Cabal-hooks = super.Cabal-hooks.override {
