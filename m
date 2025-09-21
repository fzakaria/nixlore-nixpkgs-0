From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.opencv: fix eval with allowBroken
Date: Sun, 21 Sep 2025 08:41:36 +0000
Message-ID: <444904.patch.95368a2cfd33@nixpkgs.nixlore.dev>
In-Reply-To: <444904@nixpkgs.nixlore.dev>
References: <444904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444904/commits/95368a2cfd335bc721b064cd765e7440dbed9b09
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of an odd case, but it seems to break local evaluation for
nixpkgs-review, so fix it temporarily.

(cherry picked from commit d08f7ca690de74eb187267dc40f695af7ba91b53)
---
 pkgs/development/haskell-modules/configuration-nix.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 36f57b8228dd..9a469ba4692a 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -752,6 +752,15 @@ builtins.intersectAttrs super {
   colour = dontCheck super.colour;
   spatial-rotations = dontCheck super.spatial-rotations;
 
+  # This package is marked broken, but it causes some evail failures for nixpkgs-review.
+  # cabal2nix still adds opencv3, which has been removed. It makes no sense to add opencv4,
+  # because the haskell package is only targeting opencv 3.x specifically.
+  # TODO: Remove this package entirely from hackage-packages.nix. It's broken and has been last
+  # updated in 2018.
+  opencv = overrideCabal (drv: {
+    libraryPkgconfigDepends = [ ];
+  }) super.opencv;
+
   LDAP = dontCheck (
     overrideCabal (drv: {
       librarySystemDepends = drv.librarySystemDepends or [ ] ++ [ pkgs.cyrus_sasl.dev ];
