From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lib.extendDerivation: inline variables
Date: Thu, 30 Apr 2026 17:40:09 +0000
Message-ID: <515116.patch.6325e7ff1406@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/6325e7ff1406f7af435042429601dc29d74cbebe
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index ce00e364ba76..1a2815098420 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -409,12 +409,10 @@ rec {
   extendDerivation =
     condition: passthru: drv:
     let
-      outputs = drv.outputs or [ "out" ];
-
       commonAttrs =
         drv // (listToAttrs outputsList) // { all = map (x: x.value) outputsList; } // passthru;
 
-      outputToAttrListElement = outputName: {
+      outputsList = map (outputName: {
         name = outputName;
         value =
           commonAttrs
@@ -436,9 +434,7 @@ rec {
               # TODO: also add overrideAttrs when overrideAttrs is not custom, e.g. when not splicing.
               overrideAttrs = f: (passthru.overrideAttrs f).${outputName};
             };
-      };
-
-      outputsList = map outputToAttrListElement outputs;
+      }) (drv.outputs or [ "out" ]);
     in
     commonAttrs
     // {
