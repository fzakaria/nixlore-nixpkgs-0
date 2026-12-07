From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "haskellPackages.crypton-x509-validation: Disable tests on ppc64"
Date: Mon, 07 Dec 2026 00:48:26 +0000
Message-ID: <598526.patch.01d6de5aa724@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526/commits/01d6de5aa724c42167d8379756fde8785ff1fef3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4e9dfea541ff1890f5b37d4892694c0ec4b6cd2e.

Linked crypton issues have been fixed.
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f0596a1e212c..1005c30f0884 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2327,14 +2327,6 @@ with haskellLib;
     pkgs.stdenv.hostPlatform.isPower64 && pkgs.stdenv.hostPlatform.isBigEndian
   ) super.crypton;
 
-  # Test failures on at least ppc64
-  # https://github.com/kazu-yamamoto/crypton-certificate/issues/25
-  # Likely related to the issues in crypton
-  # https://github.com/kazu-yamamoto/crypton/issues/49
-  crypton-x509-validation = dontCheckIf (
-    pkgs.stdenv.hostPlatform.isPower64 && pkgs.stdenv.hostPlatform.isBigEndian
-  ) super.crypton-x509-validation;
-
   crypton-x509-system = overrideCabal (drv: {
     # Case sensitive when doing cross-compilation to windows
     postPatch = drv.postPatch or "" + ''
