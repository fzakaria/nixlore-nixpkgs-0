From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] haskell.packages.ghc910.haskell-language-server: run treefmt
Date: Sun, 17 May 2026 14:04:14 +0000
Message-ID: <521260.patch.2d1fe98d85a4@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/2d1fe98d85a456f1b510fe59d569c929254079eb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.10.x.nix     | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 942d4275e8e3..1cf01e82fc25 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -94,9 +94,11 @@ in
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
 
   # Workaround https://github.com/haskell/haskell-language-server/issues/4674
-  haskell-language-server = haskellLib.disableCabalFlag "hlint" (super.haskell-language-server.override {
-    apply-refact = null;
-    hlint = null;
-    refact = null;
-  });
+  haskell-language-server = haskellLib.disableCabalFlag "hlint" (
+    super.haskell-language-server.override {
+      apply-refact = null;
+      hlint = null;
+      refact = null;
+    }
+  );
 }
