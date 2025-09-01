From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv: Remove all null values from meta.identifiers
Date: Mon, 01 Sep 2025 06:01:26 +0000
Message-ID: <439074.patch.a178fd8c4369@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074/commits/a178fd8c436915d233a1de37a2b211489aad5340
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env writes a warning for each derivation that has null in its meta
values, so fields without known values are removed from the result.

Fixes issue raised by @K900 in https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3238995897
---
 pkgs/stdenv/generic/check-meta.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 78f06e4e8126..b3c04f85fdf8 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -577,7 +577,12 @@ let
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
@@ -655,12 +660,14 @@ let
 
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
@@ -691,7 +698,10 @@ let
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
