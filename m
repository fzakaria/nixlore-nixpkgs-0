From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.extendDerivation: store defaultOutputs in variable
Date: Fri, 15 May 2026 23:22:53 +0000
Message-ID: <520652.patch.0281773681f1@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652/commits/0281773681f17fe0c10e0bc34f53ad4dd6112d7c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 66 +++++++++++++++++++++++++++----------------
 1 file changed, 42 insertions(+), 24 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..700a2abe45bc 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -397,32 +397,15 @@ rec {
     ```
   */
   extendDerivation =
+    let
+      defaultOutputs = [ "out" ];
+    in
     condition: passthru: drv:
     let
-      commonAttrs =
-        drv
-        // listToAttrs (
-          outputsList
-          ++ [
-            {
-              name = "all";
-              value = map (x: x.value) outputsList;
-            }
-          ]
-        )
-        // passthru
+      mkOutput =
+        outputName:
+        commonAttrs
         // {
-          drvPath =
-            assert condition;
-            drv.drvPath;
-          outPath =
-            assert condition;
-            drv.outPath;
-        };
-
-      outputsList = map (outputName: {
-        name = outputName;
-        value = commonAttrs // {
           inherit (drv.${outputName}) type outputName;
           outputSpecified = true;
           drvPath =
@@ -438,7 +421,42 @@ rec {
           ${if passthru ? overrideAttrs then "overrideAttrs" else null} =
             f: (passthru.overrideAttrs f).${outputName};
         };
-      }) (drv.outputs or [ "out" ]);
+      commonAttrs =
+        if !drv ? outputs || drv.outputs == defaultOutputs then
+          let
+            out = mkOutput "out";
+          in
+          drv
+          // {
+            inherit out;
+            all = [ out ];
+            drvPath =
+              assert condition;
+              drv.drvPath;
+            outPath =
+              assert condition;
+              drv.outPath;
+          }
+          // passthru
+        else
+          let
+            outputsData = map (outputName: {
+              name = outputName;
+              value = mkOutput outputName;
+            }) drv.outputs;
+          in
+          drv
+          // (listToAttrs outputsData)
+          // {
+            all = map (x: x.value) outputsData;
+            drvPath =
+              assert condition;
+              drv.drvPath;
+            outPath =
+              assert condition;
+              drv.outPath;
+          }
+          // passthru;
     in
     commonAttrs;
 
