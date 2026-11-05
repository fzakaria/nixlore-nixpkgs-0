From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] lib/modules: save thunks by avoiding inherit statements
Date: Thu, 05 Nov 2026 08:14:04 +0000
Message-ID: <583510.patch.40440ef72d40@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/40440ef72d405d5beb86f380adbaee483ddeebaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 1b44928f10f6..9d1e41b60f9b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -401,7 +401,7 @@ let
         options = checked options;
         config = checked (removeAttrs config [ "_module" ]);
         _module = checked (config._module);
-        inherit (doCollect { }) graph;
+        graph = (doCollect { }).graph;
         inherit extendModules type class;
       };
     in
@@ -597,7 +597,7 @@ let
 
           toModuleGraph = structuredModule: {
             disabled = isDisabledModule structuredModule;
-            inherit (structuredModule) key;
+            key = structuredModule.key;
             file = structuredModule.module._file;
             imports = map toModuleGraph structuredModule.modules;
           };
@@ -830,7 +830,7 @@ let
             ''
           else
             mapAttrs (n: option: {
-              inherit (module) _file;
+              _file = module._file;
               pos = unsafeGetAttrPos n subtree;
               options = option;
             }) subtree
@@ -844,7 +844,7 @@ let
           mapAttrs (
             n: value:
             map (config: {
-              inherit (module) file;
+              file = module.file;
               config =
                 if isAttrs config then
                   config
@@ -865,7 +865,7 @@ let
         map (
           module:
           mapAttrs (n: value: {
-            inherit (module) file;
+            file = module.file;
             inherit value;
           }) module.config
         ) configs
@@ -1211,12 +1211,12 @@ let
         # yield a value computed from the definitions
         if opt ? apply then opt.apply res.mergedValue else res.mergedValue
       );
-      inherit (res.defsFinal') highestPrio;
+      highestPrio = res.defsFinal'.highestPrio;
       definitions = catAttrs "value" res.defsFinal;
       files = catAttrs "file" res.defsFinal;
       definitionsWithLocations = res.defsFinal;
-      inherit (res) isDefined;
-      inherit (res.checkedAndMerged) valueMeta;
+      isDefined = res.isDefined;
+      valueMeta = res.checkedAndMerged.valueMeta;
       # This allows options to be correctly displayed using `${options.path.to.it}`
       __toString = _: showOption loc;
     };
@@ -1277,7 +1277,7 @@ let
                 value
               else
                 {
-                  inherit (m) file;
+                  file = m.file;
                   inherit value;
                 }
             ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
@@ -1296,7 +1296,7 @@ let
         in
         {
           values = defsSorted;
-          inherit (defsFiltered) highestPrio;
+          highestPrio = defsFiltered.highestPrio;
         };
     defsFinal = defsFinal'.values;
 
@@ -1532,7 +1532,7 @@ let
           def
           // {
             value = def.value.content;
-            inherit (def.value) priority;
+            priority = def.value.priority;
           }
         else
           def;
@@ -1597,7 +1597,7 @@ let
       in
       {
         value = merging.mergedValue;
-        inherit (merging.defsFinal') highestPrio;
+        highestPrio = merging.defsFinal'.highestPrio;
       }
     ) defsByAttr;
 
