From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ghc-typelits-extra: enable tests
Date: Sun, 06 Dec 2026 18:44:08 +0000
Message-ID: <598411.patch.a18ad79f6622@nixpkgs.nixlore.dev>
In-Reply-To: <598411@nixpkgs.nixlore.dev>
References: <598411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598411/commits/a18ad79f66220e766e02b01524fa377987ac7ef2
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-nix.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 9aebac738e9d..9f93859afab6 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1029,11 +1029,6 @@ builtins.intersectAttrs super {
   # https://github.com/plow-technologies/servant-streaming/issues/12
   servant-streaming-server = dontCheck super.servant-streaming-server;
 
-  # testsuite (namely Tasty tests) uses built package as a GHC plugin
-  # which does not work on Nix
-  # since the path hasn't been established yet
-  ghc-typelits-extra = dontCheck super.ghc-typelits-extra;
-
   reanimate = overrideCabal (drv: {
     buildTools = (drv.buildTools or [ ]) ++ [
       # needed for testsuite
@@ -1708,6 +1703,13 @@ builtins.intersectAttrs super {
     '';
   }) super.checked-literals;
 
+  # Same as ghc-typelits-natnormalise
+  ghc-typelits-extra = overrideCabal (drv: {
+    preCheck = (drv.preCheck or "") + ''
+      export NIX_GHC_PACKAGE_PATH_FOR_TEST=$PWD/dist/package.conf.inplace/:$packageConfDir:
+    '';
+  }) super.ghc-typelits-extra;
+
   # based on https://github.com/gibiansky/IHaskell/blob/aafeabef786154d81ab7d9d1882bbcd06fc8c6c4/release.nix
   ihaskell = overrideCabal (drv: {
     # ihaskell's cabal file forces building a shared executable, which we need
