From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] haskell.packages.ghc914.hoogle: use library-only hackage-revdeps
Date: Sat, 21 Nov 2026 12:31:45 +0000
Message-ID: <591265.patch.2c37ea0b7326@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2c37ea0b7326781c10041fa752d6db1f9d6cb8d6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hackage-revdeps executables depend on cabal-install 3.18, which is
built against process 1.6.30.0, while optparse-applicative uses the
process bundled with GHC 9.14.1. hoogle only needs the library.
---
 .../haskell-modules/configuration-ghc-9.14.x.nix    | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index c69fcac848df..8dacf9628b32 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -137,6 +137,19 @@ with haskellLib;
   # https://github.com/ndmitchell/hlint/issues/1672
   hlint = markBroken super.hlint;
 
+  # hoogle only needs the hackage-revdeps library, which works with the
+  # Cabal bundled with GHC. Its executables depend on cabal-install 3.18,
+  # which uses a newer process than optparse-applicative, so drop them.
+  hoogle = super.hoogle.override {
+    hackage-revdeps = overrideCabal (drv: {
+      isExecutable = false;
+      executableHaskellDepends = [ ];
+      postPatch = drv.postPatch or "" + ''
+        sed -i '/^executable /,$d' hackage-revdeps.cabal
+      '';
+    }) super.hackage-revdeps;
+  };
+
   ormolu = doDistribute self.ormolu_0_9_0_0;
   fourmolu = doDistribute self.fourmolu_0_20_1_0;
 
