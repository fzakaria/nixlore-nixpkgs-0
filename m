From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] haskellPackages.req: drop obsolete override
Date: Thu, 31 Jul 2025 10:48:58 +0000
Message-ID: <429810.patch.5d0598aea1c3@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/5d0598aea1c36f0111b86671ec7871ffca2ab9f7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bound may still be incorrect, but with Stackage LTS 24 we have
updated our data-default-class version as well.
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8921a7201708..16f9dfef9e68 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -919,13 +919,6 @@ with haskellLib;
   katt = dontCheck super.katt;
   language-slice = dontCheck super.language-slice;
 
-  # Bogus lower bound on data-default-class added via Hackage revision
-  # https://github.com/mrkkrp/req/pull/180#issuecomment-2628201485
-  req = overrideCabal {
-    revision = null;
-    editedCabalFile = null;
-  } super.req;
-
   # Group of libraries by same upstream maintainer for interacting with
   # Telegram messenger. Bit-rotted a bit since 2020.
   tdlib = appendPatch (fetchpatch {
