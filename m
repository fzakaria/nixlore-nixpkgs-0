From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lib.makeScopeWithSplicing': take spliceOutput, splicedPackagesAttrName
Date: Wed, 22 Jul 2026 12:27:03 +0000
Message-ID: <544532.patch.91447185046f@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/91447185046f8d04110e2c8d6bfaa1fcf4247e23
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index e5fdf02e035d..5fa7a0a863ac 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -748,6 +748,8 @@ rec {
           selfTargetTarget,
         }:
         { },
+      spliceOutput ? false,
+      splicedPackagesAttrName ? null,
     }:
     let
       splicePackages' =
@@ -792,10 +794,25 @@ rec {
           overrideScope =
             g:
             (makeScopeWithSplicing' { inherit splicePackages newScope; } {
-              inherit otherSplices keep extra;
+              inherit
+                otherSplices
+                keep
+                extra
+                spliceOutput
+                splicedPackagesAttrName
+                ;
               f = extends g f;
             });
           packages = f;
+          ${splicedPackagesAttrName} =
+            splicePackages (
+              renameCrossIndexTo "pkgs" (
+                mapCrossIndex (as: removeAttrs as [ splicedPackagesAttrName ]) splitSelves
+              )
+            )
+            // {
+              ${splicedPackagesAttrName} = self.${splicedPackagesAttrName};
+            };
         };
       otherSplicesLower = renameCrossIndexFrom "self" otherSplices;
       splitSpliced = lib.mapAttrs (
@@ -859,8 +876,12 @@ rec {
           ;
         spliced = splitSpliced.hostTarget;
       };
+      splicedSelf = splicePackages (renameCrossIndexTo "pkgs" splitSelves);
+      explicitPackages = fExplicit (lib.renameCrossIndexTo "self" splitSelves);
+      keptPackages = keep self;
+      splicedOutput = splicedSelf // explicitPackages // keptPackages;
     in
-    self;
+    if spliceOutput then splicedOutput else self;
 
   /**
     Define a `mkDerivation`-like function based on another `mkDerivation`-like function.
