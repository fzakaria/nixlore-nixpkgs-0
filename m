From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lib/modules/dischargeProperties: remove duplicate happy path check
Date: Wed, 02 Dec 2026 06:58:59 +0000
Message-ID: <596454.patch.7c65e2dbde40@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/7c65e2dbde401773d215a61f871519fea7667ec3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a private funciton, and all internal uses already check `if def
? _type` locally (as they should, to save the function call).
---
 lib/modules.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 768f4c5117af..1610fa3b0c7d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1533,6 +1533,11 @@ let
 
     yields ‘[ 1 2 ]’.
 
+    This function only works if the def needs discharging. Callers should check
+    first:
+
+      if def ? _type then dischargeProperties def else [ def ]
+
     # Inputs
 
     `def`
@@ -1541,18 +1546,15 @@ let
   */
   dischargeProperties =
     def:
-    if def ? _type then
-      if def._type == "if" then
-        if def.condition == true then
-          dischargeProperties def.content
-        else if def.condition == false then
-          [ ]
-        else
-          throw "‘mkIf’ called with a non-Boolean condition"
-      else if def._type == "merge" then
-        concatMap dischargeProperties def.contents
+    if def._type == "if" then
+      if def.condition == true then
+        if def.content ? _type then dischargeProperties def.content else [ def.content ]
+      else if def.condition == false then
+        [ ]
       else
-        [ def ]
+        throw "‘mkIf’ called with a non-Boolean condition"
+    else if def._type == "merge" then
+      concatMap (def: if def ? _type then dischargeProperties def else [ def ]) def.contents
     else
       [ def ];
 
