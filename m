From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.cabal2nix-unstable: use latest Cabal
Date: Thu, 12 Feb 2026 04:17:54 +0000
Message-ID: <489663.patch.c87bcf8c8557@nixpkgs.nixlore.dev>
In-Reply-To: <489663@nixpkgs.nixlore.dev>
References: <489663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489663/commits/c87bcf8c8557b5450a16e956849a0e113cb657d2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in 25eb3594716b6f1c344ca632d82aeb228084e27b, but some
packages on hackage need at least 3.14 now.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ddfdbfb2bfaf..d436c8199564 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -144,6 +144,8 @@ with haskellLib;
         cabal-install-solver = super.cabal-install-solver.overrideScope cabalInstallOverlay;
 
         cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
+        distribution-nixpkgs-unstable = super.distribution-nixpkgs-unstable.overrideScope cabalInstallOverlay;
+        hackage-db-unstable = super.hackage-db-unstable.overrideScope cabalInstallOverlay;
 
         # Needs cabal-install >= 3.8 /as well as/ matching Cabal
         guardian = lib.pipe (super.guardian.overrideScope cabalInstallOverlay) [
@@ -156,6 +158,9 @@ with haskellLib;
     )
     cabal-install
     cabal-install-solver
+    cabal2nix-unstable
+    distribution-nixpkgs-unstable
+    hackage-db-unstable
     guardian
     ;
 
