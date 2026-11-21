From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] haskell.packages.ghc914.haskell-language-server: fix build with GHC 9.14.2
Date: Sat, 21 Nov 2026 12:32:45 +0000
Message-ID: <591265.patch.45431800b411@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/45431800b4118025a70a8a0f8959720b0acc740b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ghcide: apply https://github.com/haskell/haskell-language-server/pull/5045
  to adapt to the GHC 9.14.2 API (e.g. the new mkIfaceTc argument).
- haskell-language-server: apply the upstream fourmolu 0.21 bound bump
  from https://github.com/haskell/haskell-language-server/pull/5103.
- Use the Cabal 3.16.1.0 bundled with GHC 9.14.2 for HLS instead of the
  Cabal 3.16 from Hackage. ormolu and fourmolu require Cabal-syntax 3.16
  and use the bundled one, so the HLS closure must use it as well.
- cabal-install 3.16 rejects the semaphore-compat 2.0.1 bundled with
  GHC 9.14.2, and cabal-install 3.18 needs Cabal 3.18. HLS only needs the
  cabal-add library, so build cabal-add without its executable and test
  suites, the only parts that depend on cabal-install.
---
 .../configuration-ghc-9.14.x.nix              | 51 +++++++++++++++----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index b84c5939bae9..282d5bdfa8ce 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -138,14 +138,24 @@ with haskellLib;
     (
       let
         hls_overlay = lself: lsuper: {
-          # HLS can't use Cabal 3.18 yet: Cabal 3.18 excludes process 1.6.26.1,
-          # so we build it against process 1.6.30.0, but HLS links the ghc
-          # library, which depends on the process 1.6.26.1 bundled with GHC.
-          # Mixing both process versions in one closure fails. Cabal 3.16 still
-          # accepts the bundled process.
-          Cabal-syntax = lself.Cabal-syntax_3_16_1_0;
-          Cabal = lself.Cabal_3_16_1_0;
-          cabal-install = lself.cabal-install_3_16_1_0;
+          # Override the Cabal 3.14 pins from configuration-common.nix, which
+          # don't support GHC 9.14. Use the bundled Cabal 3.16, which ormolu
+          # and fourmolu require.
+          Cabal-syntax = null;
+          Cabal = null;
+          # No cabal-install for GHC 9.14.2 builds with Cabal 3.16 (3.16 rejects
+          # the bundled semaphore-compat 2.0.1, 3.18 needs Cabal 3.18). HLS only
+          # needs the cabal-add library, so drop the executable and its tests,
+          # which are the only parts that depend on cabal-install.
+          cabal-install = null;
+          cabal-add = overrideCabal (drv: {
+            isExecutable = false;
+            executableHaskellDepends = [ ];
+            doCheck = false;
+            postPatch = drv.postPatch or "" + ''
+              sed -i '/^executable /,$d' cabal-add.cabal
+            '';
+          }) lsuper.cabal-add;
           # hlint does not support GHC 9.14, yet:
           # https://github.com/ndmitchell/hlint/issues/1672
           apply-refact = null;
@@ -157,10 +167,33 @@ with haskellLib;
         };
       in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
-        ghcide = super.ghcide;
+        ghcide = appendPatches [
+          # Support GHC 9.14.2
+          # https://github.com/haskell/haskell-language-server/pull/5045
+          (pkgs.fetchpatch {
+            name = "ghcide-ghc-9.14.2-1.patch";
+            url = "https://github.com/haskell/haskell-language-server/commit/2e2e62ec6540c6502e3978454bc58fab78c7be0b.patch";
+            relative = "ghcide";
+            hash = "sha256-IVkJZFPem/Ert5c1L9ssD2Zx9NS5EkjTCdGE4V3QnP8=";
+          })
+          (pkgs.fetchpatch {
+            name = "ghcide-ghc-9.14.2-2.patch";
+            url = "https://github.com/haskell/haskell-language-server/commit/35622ace961823626e7433abf1bb58b1c966f823.patch";
+            relative = "ghcide";
+            hash = "sha256-HY5aokYB5/dimC5CyrHR51xwyocONeO1RAqeS0fe7ps=";
+          })
+        ] super.ghcide;
         haskell-language-server = lib.pipe super.haskell-language-server [
           (disableCabalFlag "hlint")
           (disableCabalFlag "stylishHaskell")
+          (appendPatch (
+            pkgs.fetchpatch {
+              # https://github.com/haskell/haskell-language-server/pull/5103
+              name = "hls-support-fourmolu-0.21.patch";
+              url = "https://github.com/haskell/haskell-language-server/commit/bf23e472f2290d4eb136b44930f303c9159fc907.patch";
+              hash = "sha256-6JLQ/P+fBsgZFYUlvAfru+Urv+g+iuWrPqm8d/0a7gg=";
+            }
+          ))
         ];
         hls-plugin-api = super.hls-plugin-api;
       }
