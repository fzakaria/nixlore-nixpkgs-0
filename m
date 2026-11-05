From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskellPackages.botan-bindings: drop redundant overrideCabal
Date: Thu, 05 Nov 2026 08:50:04 +0000
Message-ID: <583520.patch.e86b6fd03cd7@nixpkgs.nixlore.dev>
In-Reply-To: <583520@nixpkgs.nixlore.dev>
References: <583520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583520/commits/e86b6fd03cd750547ae815aaa23820c56e08b3c0
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hackage-packages.nix already contains botan-bindings 0.3.0.0 without a
revision, so the override is a no-op (identical output path).

Assisted-by: Claude Code (claude-opus-5-5)
Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 025fbc11cbce..794b80889a33 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3004,14 +3004,6 @@ with haskellLib;
       editedCabalFile = null;
     } (warnAfterVersion "0.2.0.1" super.botan-low)
   );
-
-  # 2026-05-10: Remove again, when hackage bump is recent enough
-  botan-bindings = overrideCabal {
-    version = "0.3.0.0";
-    sha256 = "sha256-tsarIc3LcUKPgSWZ+xcGPWGO2f9OF6SWHB6nmX/vJYw=";
-    revision = null;
-    editedCabalFile = null;
-  } (warnAfterVersion "0.3.0.0" super.botan-bindings);
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
