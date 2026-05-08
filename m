From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1
Date: Fri, 08 May 2026 17:50:10 +0000
Message-ID: <518140.patch.e3512cc0ea10@nixpkgs.nixlore.dev>
In-Reply-To: <518140@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140/commits/e3512cc0ea108565ae61f365f752a2dbc2e8edea
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e8d9286f0706..53b00d5220ba 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3351,6 +3351,14 @@ with haskellLib;
   stripe-concepts = doJailbreak super.stripe-concepts;
   stripe-signature = doJailbreak super.stripe-signature;
   stripe-wreq = doJailbreak super.stripe-wreq;
+
+  # 2026-05-10: Remove again, when hackage bump is recent enough
+  botan-low = overrideCabal {
+    version = "0.2.0.1";
+    sha256 = "sha256-yC+GJDNO58TIc197Mgn/vqpt4fY3YghLhJfmGkQjsxk=";
+    revision = null;
+    editedCabalFile = null;
+  } (warnAfterVersion "0.2.0.1" super.botan-low);
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
