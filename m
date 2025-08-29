From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: Remove all null values from meta.identifiers
Date: Fri, 29 Aug 2025 20:55:09 +0000
Message-ID: <438385.patch.ff4098464346@nixpkgs.nixlore.dev>
In-Reply-To: <438385@nixpkgs.nixlore.dev>
References: <438385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438385/commits/ff409846434699aa27cc385d1b72798e554a3d1e
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env writes a warning for each derivation that has null in its meta
values, so fields without known values are removed from the result.

Fixes issue raised by @K900 in https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3238995897

(cherry picked from commit a178fd8c436915d233a1de37a2b211489aad5340)
---
 pkgs/stdenv/generic/check-meta.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a5875be6ec2b..617686b9af49 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -565,7 +565,12 @@ let
       validYes;
 
   # Helper functions and declarations to handle identifiers, extracted to reduce allocations
-  hasAllCPEParts = cpeParts: !any isNull (attrValues cpeParts);
+  hasAllCPEParts =
+    cpeParts:
+    let
+      values = attrValues cpeParts;
+    in
+    (length values == 11) && !any isNull values;
   makeCPE =
     cpeParts:
     "cpe:2.3:${cpeParts.part}:${cpeParts.vendor}:${cpeParts.product}:${cpeParts.version}:${cpeParts.update}:${cpeParts.edition}:${cpeParts.sw_edition}:${cpeParts.target_sw}:${cpeParts.target_hw}:${cpeParts.language}:${cpeParts.other}";
@@ -643,12 +648,14 @@ let
 
       identifiers =
         let
+          # nix-env writes a warning for each derivation that has null in its meta values, so
+          # fields without known values are removed from the result
           defaultCPEParts = {
             part = "a";
-            vendor = null;
-            product = attrs.pname or null;
-            version = null;
-            update = null;
+            #vendor = null;
+            ${if attrs ? pname then "product" else null} = attrs.pname;
+            #version = null;
+            #update = null;
             edition = "*";
             sw_edition = "*";
             target_sw = "*";
@@ -679,7 +686,10 @@ let
                   cpe = (makeCPE guessedParts);
                 }
               ) possibleCPEPartsFuns;
-          v1 = { inherit cpeParts cpe possibleCPEs; };
+          v1 = {
+            inherit cpeParts possibleCPEs;
+            ${if cpe != null then "cpe" else null} = cpe;
+          };
         in
         v1
         // {
