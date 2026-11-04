From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.botan-low: drop redundant version pin
Date: Wed, 04 Nov 2026 01:31:45 +0000
Message-ID: <582945.patch.9fecac1be6bc@nixpkgs.nixlore.dev>
In-Reply-To: <582945@nixpkgs.nixlore.dev>
References: <582945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582945/commits/9fecac1be6bcd2dde57b988879a8cd872cc89214
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a408497c36ab..905a4149a91d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3211,14 +3211,6 @@ with haskellLib;
   stripe-concepts = doJailbreak super.stripe-concepts;
   stripe-signature = doJailbreak super.stripe-signature;
   stripe-wreq = doJailbreak super.stripe-wreq;
-
-  # 2026-05-10: Remove again, when hackage bump is recent enough
-  botan-low = overrideCabal {
-    version = "0.2.0.1";
-    sha256 = "sha256-yC+GJDNO58TIc197Mgn/vqpt4fY3YghLhJfmGkQjsxk=";
-    revision = null;
-    editedCabalFile = null;
-  } (warnAfterVersion "0.2.0.1" super.botan-low);
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
