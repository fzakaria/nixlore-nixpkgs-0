From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.makeScopeWithSplicing: take fExplicit
Date: Wed, 22 Jul 2026 12:27:02 +0000
Message-ID: <544532.patch.255308ac8eb6@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/255308ac8eb62adcb77968d440e9df61e77f9c54
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 45fa3f0393de..e5fdf02e035d 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -738,6 +738,16 @@ rec {
       # ```
       extra ? (_spliced0: { }),
       f,
+      fExplicit ?
+        {
+          selfBuildBuild,
+          selfBuildHost,
+          selfBuildTarget,
+          selfHostHost,
+          selfHostTarget,
+          selfTargetTarget,
+        }:
+        { },
     }:
     let
       splicePackages' =
@@ -755,8 +765,9 @@ rec {
             pkgsHostTarget = self; # Not `otherSplices.selfHostTarget`;
             pkgsTargetTarget = otherSplices.selfTargetTarget // splitSelves.targetTarget;
           };
+          explicitSelves = lib.renameCrossIndexTo "self" splitSelves;
         in
-        extra spliced0 // spliced0 // keep self;
+        extra spliced0 // spliced0 // fExplicit explicitSelves // keep self;
       getSelf =
         {
           newScope,
