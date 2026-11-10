From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] lib/modules: partially apply catAttrs usage
Date: Tue, 10 Nov 2026 17:56:22 +0000
Message-ID: <586292.patch.c6c9dc67391e@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/c6c9dc67391e6b7887f27b0e2fcd5ed0e048bd4b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index eff2d2917d26..8440a5d9e82d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -68,6 +68,11 @@ let
     levenshteinAtMost
     ;
 
+  catDisabled = catAttrs "disabled";
+  catModules = catAttrs "module";
+  catValues = catAttrs "value";
+  catFiles = catAttrs "file";
+
   showDeclPrefix =
     loc: decl: prefix:
     " - option(s) with prefix `${showOption (loc ++ [ prefix ])}' in module `${decl._file}'";
@@ -560,7 +565,7 @@ let
           ) (length initialModules);
         in
         {
-          disabled = concatLists (catAttrs "disabled" modules);
+          disabled = concatLists (catDisabled modules);
           inherit modules;
         };
 
@@ -575,7 +580,7 @@ let
           isDisabledModule = isDisabled modulesPath disabled;
           keyFilter = filter (attrs: !isDisabledModule attrs);
         in
-        catAttrs "module" (
+        catModules (
           genericClosure (
             if disabled == [ ] then
               {
@@ -856,6 +861,9 @@ let
     );
 
   mergeModules' =
+    let
+      catUnmatched = catAttrs "unmatchedDefns";
+    in
     prefix: modules: configs:
     let
       # an attrset 'name' => list of submodules that declare ‘name’.
@@ -1020,7 +1028,7 @@ let
             rawUnmatched = removeAttrs rawDefinitionsByName (attrNames declsByName);
           in
           if rawUnmatched == { } then
-            concatLists (catAttrs "unmatchedDefns" (attrValues resultsByName))
+            concatLists (catUnmatched (attrValues resultsByName))
           else
             # Interleave by name, to keep the order stable.
             concatLists (
@@ -1214,8 +1222,8 @@ let
           if options ? apply then options.apply res.mergedValue else res.mergedValue
         );
         highestPrio = res.defsFinal'.highestPrio;
-        definitions = catAttrs "value" res.defsFinal;
-        files = catAttrs "file" res.defsFinal;
+        definitions = catValues res.defsFinal;
+        files = catFiles res.defsFinal;
         definitionsWithLocations = res.defsFinal;
         isDefined = res.isDefined;
         valueMeta = res.checkedAndMerged.valueMeta;
@@ -1281,8 +1289,8 @@ let
         if opt ? apply then opt.apply res.mergedValue else res.mergedValue
       );
       highestPrio = res.defsFinal'.highestPrio;
-      definitions = catAttrs "value" res.defsFinal;
-      files = catAttrs "file" res.defsFinal;
+      definitions = catValues res.defsFinal;
+      files = catFiles res.defsFinal;
       definitionsWithLocations = res.defsFinal;
       isDefined = res.isDefined;
       valueMeta = res.checkedAndMerged.valueMeta;
