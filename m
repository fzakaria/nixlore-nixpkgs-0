From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] haskell.packages.ghc910.haskell-language-server: fix build
Date: Sun, 17 May 2026 14:04:20 +0000
Message-ID: <521260.patch.4111be5b73c5@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/4111be5b73c5c6c9568bee9bd74ed06e334cd583
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.10.x.nix              | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 4e6a58a795f0..271fcaa10d4d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -94,13 +94,21 @@ in
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
 
   # Workaround https://github.com/haskell/haskell-language-server/issues/4674
-  haskell-language-server = haskellLib.disableCabalFlag "hlint" (
-    super.haskell-language-server.override {
-      apply-refact = null;
-      hlint = null;
-      refact = null;
-    }
-  );
+  haskell-language-server = lib.pipe super.haskell-language-server [
+    (disableCabalFlag "hlint")
+    (addBuildDepends [
+      self.stan
+      self.trial
+    ])
+    (
+      hls:
+      hls.override {
+        apply-refact = null;
+        hlint = null;
+        refact = null;
+      }
+    )
+  ];
 
   # test-suite uses MultilineStrings, which is only available in GHC 9.12+
   cabal-add = dontCheck super.cabal-add;
