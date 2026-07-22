From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.makeScopeWithSplicing': splice output upon spliced newScope
Date: Wed, 22 Jul 2026 12:27:07 +0000
Message-ID: <544532.patch.847558f690a5@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/847558f690a5ad925c4cbdb588eb238f83967b1d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 3f9f94776263..c68691cbd299 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -755,7 +755,7 @@ rec {
           selfTargetTarget,
         }:
         { },
-      spliceOutput ? false,
+      spliceOutput ? isNewScopeSpliced,
       splicedPackagesAttrName ? null,
     }:
     let
