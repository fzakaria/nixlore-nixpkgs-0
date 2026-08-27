From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.extendMkDerivation: provide cumulation attributes
Date: Thu, 27 Aug 2026 09:36:08 +0000
Message-ID: <556984.patch.09f1110def8d@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984/commits/09f1110def8d7aa3ee9a422b7ea0f66707ea2bd3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a callable set attribute `cumulation`,
the cumulated version of the core configurations
from the bottom-most `constructDrv` to the current configuration.
---
 lib/customisation.nix | 51 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d88f28cd35af..5d02f10c53a0 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -829,7 +829,16 @@ rec {
 
     - Additional callable set attributes
 
-      `extendMkDerivation` add/pass additional attributes to the result callable set, including the core configurations.
+      `extendMkDerivation` add/pass additional attributes to the result callable set, including
+
+      - Core configurations
+
+      - `cumulation`
+
+        The cumulated version of the core configurations
+        from the bottom-most `constructDrv` to the current configuration.
+        That is, `lib.extendMkDerivation (cfg // cumulation)` is equivalent to `lib.extendMkDerivation cfg`,
+        while `cumulation.constructDrv` is usually a variation of `stdenv.mkDerivation`.
 
     # Type
 
@@ -894,7 +903,44 @@ rec {
       extendDrvArgs,
       inheritFunctionArgs ? true,
       transformDrv ? id,
-    }:
+    }@cfg:
+    let
+      cumulation =
+        if constructDrv ? cumulation then
+          {
+            inherit (constructDrv.cumulation) constructDrv;
+            excludeDrvArgNames = lib.uniqueStrings (
+              constructDrv.cumulation.excludeDrvArgNames ++ excludeDrvArgNames
+            );
+            extendDrvArgs =
+              final: previous:
+              constructDrv.cumulation.extendDrvArgs final (
+                # Absorb `excludeDrvArgNames`'s functionality.
+                (if excludeDrvArgNames == [ ] then previous else removeAttrs previous excludeDrvArgNames)
+                // extendDrvArgs final previous
+              );
+            transformDrv =
+              if cfg ? transformDrv then
+                drv: transformDrv (constructDrv.cumulation.transformDrv drv)
+              else
+                constructDrv.cumulation.transformDrv;
+          }
+        else
+          {
+            inherit
+              constructDrv
+              excludeDrvArgNames
+              transformDrv
+              ;
+            extendDrvArgs =
+              final: previous:
+              let
+                background =
+                  if excludeDrvArgNames != [ ] then removeAttrs previous excludeDrvArgNames else previous;
+              in
+              background // extendDrvArgs final previous;
+          };
+    in
     {
       # Adds the fixed-point style support
       __functor =
@@ -920,6 +966,7 @@ rec {
       inherit
         # Expose to the result build helper.
         constructDrv
+        cumulation
         excludeDrvArgNames
         extendDrvArgs
         transformDrv
