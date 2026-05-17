From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] haskell.packages.ghc910.haskell-language-server: fix eval
Date: Sun, 17 May 2026 14:04:13 +0000
Message-ID: <521260.patch.41d990226ac0@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/41d990226ac000b198c2cc4fb684dd154cdc16c1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apply-refact is marked broken for GHC 9.10. Previously, we did not add
the respective dependencies for this version. Now hackage-packages is
created with GHC 9.12 in mind, so they are added by default - and we
need to remove them for the bad version instead.
---
 .../haskell-modules/configuration-common.nix       | 14 +-------------
 .../haskell-modules/configuration-ghc-9.10.x.nix   |  7 +++++--
 2 files changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7e86b8da5b4a..d37dfe4d2cbf 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -239,19 +239,7 @@ with haskellLib;
             })
           ] super.fourmolu;
 
-          haskell-language-server = lib.pipe super.haskell-language-server [
-            dontCheck
-            (
-              if versionOlder self.ghc.version "9.10" || versionOlder "9.11" self.ghc.version then
-                addBuildDepends [
-                  self.apply-refact
-                  self.hlint
-                  self.refact
-                ]
-              else
-                lib.id
-            )
-          ];
+          haskell-language-server = dontCheck super.haskell-language-server;
         }
       )
     )
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 98800be59996..942d4275e8e3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -94,6 +94,9 @@ in
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
 
   # Workaround https://github.com/haskell/haskell-language-server/issues/4674
-  haskell-language-server = haskellLib.disableCabalFlag "hlint" super.haskell-language-server;
-
+  haskell-language-server = haskellLib.disableCabalFlag "hlint" (super.haskell-language-server.override {
+    apply-refact = null;
+    hlint = null;
+    refact = null;
+  });
 }
