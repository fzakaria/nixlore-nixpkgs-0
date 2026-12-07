From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.crypton: Adjust comment for dontCheckIf powerpc64-linux
Date: Mon, 07 Dec 2026 00:48:27 +0000
Message-ID: <598526.patch.f8459ab53856@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526/commits/f8459ab538565b23d373b75ebaf5d33bdf3cb912
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most ChaCha* tests fail on 1.0.6. Needs testing on a more current version.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1005c30f0884..c41de5ba8beb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2321,8 +2321,7 @@ with haskellLib;
     ))
   ];
 
-  # Test failures on various archs
-  # https://github.com/kazu-yamamoto/crypton/issues/49
+  # stream-cipher -> ChaCha* tests fail on 1.0.6. Needs attempts on a more up-to-date release.
   crypton = dontCheckIf (
     pkgs.stdenv.hostPlatform.isPower64 && pkgs.stdenv.hostPlatform.isBigEndian
   ) super.crypton;
