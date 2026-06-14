From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.extendDerivation: Add fast path for common outputs case
Date: Sun, 14 Jun 2026 15:04:15 +0000
Message-ID: <531682.patch.22fd36e3dc1e@nixpkgs.nixlore.dev>
In-Reply-To: <531682@nixpkgs.nixlore.dev>
References: <531682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531682/commits/22fd36e3dc1e8ca7702aeb1d8d441fa2825ac985
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vast majority of derivations has an outputs outputs list with a single "out" output.
Use this observation to only run listToAttrs/map in the case of different or multiple outputs.
---
 lib/customisation.nix | 50 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..d5cc181f7a64 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -397,19 +397,16 @@ rec {
     ```
   */
   extendDerivation =
+    let
+      singleOutOutput = [ "out" ];
+    in
     condition: passthru: drv:
     let
+      outputs = drv.outputs or singleOutOutput;
+
       commonAttrs =
         drv
-        // listToAttrs (
-          outputsList
-          ++ [
-            {
-              name = "all";
-              value = map (x: x.value) outputsList;
-            }
-          ]
-        )
+        // outputAttrs
         // passthru
         // {
           drvPath =
@@ -420,9 +417,10 @@ rec {
             drv.outPath;
         };
 
-      outputsList = map (outputName: {
-        name = outputName;
-        value = commonAttrs // {
+      mkOutput =
+        outputName:
+        commonAttrs
+        // {
           inherit (drv.${outputName}) type outputName;
           outputSpecified = true;
           drvPath =
@@ -438,7 +436,33 @@ rec {
           ${if passthru ? overrideAttrs then "overrideAttrs" else null} =
             f: (passthru.overrideAttrs f).${outputName};
         };
-      }) (drv.outputs or [ "out" ]);
+
+      outputAttrs =
+        # extendDerivation is a hot path which is called by stdenv.mkDerivation.
+        #
+        # The vast majority of derivations has an outputs outputs list with a single "out" output.
+        # Use this observation to avoid the dynamic listToAttrs & mapping below.
+        if outputs == singleOutOutput then
+          rec {
+            out = mkOutput "out";
+            all = [ out ];
+          }
+        else
+          let
+            outputsList = map (name: {
+              inherit name;
+              value = mkOutput name;
+            }) outputs;
+          in
+          listToAttrs (
+            outputsList
+            ++ [
+              {
+                name = "all";
+                value = map (x: x.value) outputsList;
+              }
+            ]
+          );
     in
     commonAttrs;
 
