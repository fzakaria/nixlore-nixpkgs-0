From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib/generators/toLua: cache recursive calls
Date: Fri, 09 Oct 2026 20:21:53 +0000
Message-ID: <572234.patch.48218d0db761@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/48218d0db7618435679c81c36d74e3c9f6126723
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 1f3f56a48a6c..94ed848e95cd 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -844,6 +844,7 @@ rec {
     }@args:
     v:
     let
+      recurse = toLua innerArgs;
       innerIndent = "${indent}  ";
       introSpace = if multiline then "\n${innerIndent}" else " ";
       outroSpace = if multiline then "\n${indent}" else " ";
@@ -861,7 +862,7 @@ rec {
 
       generatedBindings =
         assert badVarNames == [ ] || throw "Bad Lua var names: ${toPretty { } badVarNames}";
-        concatStrings (mapAttrsToList (key: value: "${indent}${key} = ${toLua innerArgs value}\n") v);
+        concatStrings (mapAttrsToList (key: value: "${indent}${key} = ${recurse value}\n") v);
 
       # https://en.wikibooks.org/wiki/Lua_Programming/variable#Variable_names
       matchVarName = match "[[:alpha:]_][[:alnum:]_]*(\\.[[:alpha:]_][[:alnum:]_]*)*";
@@ -876,12 +877,7 @@ rec {
     else if isPath v || isDerivation v then
       toJSON "${v}"
     else if isList v then
-      (
-        if v == [ ] then
-          "{}"
-        else
-          "{${introSpace}${concatItems (map (value: "${toLua innerArgs value}") v)}${outroSpace}}"
-      )
+      (if v == [ ] then "{}" else "{${introSpace}${concatItems (map recurse v)}${outroSpace}}")
     else if isAttrs v then
       (
         if isLuaInline v then
@@ -890,7 +886,7 @@ rec {
           "{}"
         else
           "{${introSpace}${
-            concatItems (mapAttrsToList (key: value: "[${toJSON key}] = ${toLua innerArgs value}") v)
+            concatItems (mapAttrsToList (key: value: "[${toJSON key}] = ${recurse value}") v)
           }${outroSpace}}"
       )
     else
