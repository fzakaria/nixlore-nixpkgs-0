From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "haskellPackages.tls: Disable tests on ppc64"
Date: Mon, 07 Dec 2026 00:48:25 +0000
Message-ID: <598526.patch.b586e1786d48@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526/commits/b586e1786d485a8a39644b3c91814a4ccfeebe7d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f9bee9de666c46eeb62a1bd584cb73c5faee84d0.

> Likely fallout from the crypton issues

crypton issues have been fixed.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 39b30d6d82ea..f0596a1e212c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2342,12 +2342,6 @@ with haskellLib;
     '';
   }) super.crypton-x509-system;
 
-  # Likely fallout from the crypton issues
-  # exception: HandshakeFailed (Error_Protocol "bad PubKeyALG_Ed448 signature for ecdhparams" DecryptError)
-  tls = dontCheckIf (
-    pkgs.stdenv.hostPlatform.isPower64 && pkgs.stdenv.hostPlatform.isBigEndian
-  ) super.tls;
-
   # Too strict bounds on text and tls
   # https://github.com/barrucadu/irc-conduit/issues/54
   # Use crypton-connection instead of connection
