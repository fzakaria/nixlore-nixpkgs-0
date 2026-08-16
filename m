From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lib.extendMkDerivation: provide cumulation attributes and re-implement
Date: Sun, 16 Aug 2026 08:06:48 +0000
Message-ID: <553251.patch.ee97a94186ef@nixpkgs.nixlore.dev>
In-Reply-To: <553251@nixpkgs.nixlore.dev>
References: <553251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553251/commits/ee97a94186ef69b4dfcd9cd4f9571921edcc1801
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a callable set attribute `cumulation`,
the cumulated version of the core configurations
from the bottom-most `constructDrv` to the current configuration.

Re-implement `lib.extendMkDerivation` with `cumulation`,
slightly improving the performance of build helpers constructed with
multiple layers of `lib.extendMkDerivation`.
---
 lib/customisation.nix | 61 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 54 insertions(+), 7 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cbe4db24a514..354651621102 100644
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
 
@@ -894,20 +903,57 @@ rec {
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
+              let
+                # Absorb `excludeDrvArgNames`'s functionality.
+                background =
+                  if excludeDrvArgNames == [ ] then previous else removeAttrs previous excludeDrvArgNames;
+                updated = background // extendDrvArgs final previous;
+              in
+              constructDrv.cumulation.extendDrvArgs final updated;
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
         self: fpargs:
-        transformDrv (
-          constructDrv (
+        cumulation.transformDrv (
+          cumulation.constructDrv (
             final:
             let
               previous = if isFunction fpargs then fpargs final else fpargs;
-              background =
-                if excludeDrvArgNames == [ ] then previous else removeAttrs previous excludeDrvArgNames;
             in
-            background // extendDrvArgs final previous
+            cumulation.extendDrvArgs final previous
           )
         );
 
@@ -921,6 +967,7 @@ rec {
       inherit
         # Expose to the result build helper.
         constructDrv
+        cumulation
         excludeDrvArgNames
         extendDrvArgs
         transformDrv
