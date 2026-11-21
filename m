From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] haskell.packages.ghc914.haskell-language-server: explain why Cabal 3.16 is pinned
Date: Sat, 21 Nov 2026 12:31:49 +0000
Message-ID: <591265.patch.fb255b3ab4df@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/fb255b3ab4df6897c71c50a0c28d20797201629a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.14.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 658a6f0e2276..9376952246c3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -157,6 +157,11 @@ with haskellLib;
     (
       let
         hls_overlay = lself: lsuper: {
+          # HLS can't use Cabal 3.18 yet: Cabal 3.18 excludes process 1.6.26.1,
+          # so we build it against process 1.6.30.0, but HLS links the ghc
+          # library, which depends on the process 1.6.26.1 bundled with GHC.
+          # Mixing both process versions in one closure fails. Cabal 3.16 still
+          # accepts the bundled process.
           Cabal-syntax = lself.Cabal-syntax_3_16_1_0;
           Cabal = lself.Cabal_3_16_1_0;
           cabal-install = lself.cabal-install_3_16_1_0;
