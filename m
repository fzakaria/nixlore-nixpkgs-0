From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc865Binary.exceptions: fix the eval
Date: Thu, 31 Jul 2025 07:27:28 +0000
Message-ID: <429767.patch.8da9f3e10b1e@nixpkgs.nixlore.dev>
In-Reply-To: <429767@nixpkgs.nixlore.dev>
References: <429767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429767/commits/8da9f3e10b1ea9cb3c1607aca383c6f4d7f381c5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

  $ nix build --no-link -f. haskell.packages.ghc865Binary.exceptions
  error: attribute 'exceptions_0_10_9' missing
       at pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix:94:16:
           93|   # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
           94|   exceptions = self.exceptions_0_10_9;
             |                ^
           95|
       Did you mean exceptions_0_10_10?
---
 pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix | 2 +-
 pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index d4bd67400d81..3258dd341465 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -91,7 +91,7 @@ self: super: {
   some = addBuildDepend self.base-orphans super.some;
 
   # This became a core library in ghc 8.10., so we don’t have an "exception" attribute anymore.
-  exceptions = self.exceptions_0_10_9;
+  exceptions = self.exceptions_0_10_10;
 
   mime-string = disableOptimization super.mime-string;
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
index 7b23cb9f4b07..56776f094cb9 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
@@ -40,7 +40,7 @@ self: super:
   # GHCJS does not ship with the same core packages as GHC.
   # https://github.com/ghcjs/ghcjs/issues/676
   stm = doJailbreak self.stm_2_5_3_1;
-  exceptions = dontCheck self.exceptions_0_10_9;
+  exceptions = dontCheck self.exceptions_0_10_10;
 
   ## OTHER PACKAGES
 
