From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] lib/modules/pushDownDefinitions: inline primop call
Date: Tue, 10 Nov 2026 17:56:31 +0000
Message-ID: <586292.patch.f30228b3173d@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/f30228b3173d3ef58ed38f99aa5ccb4310956e64
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9b3a0720346a..bab848dabc03 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -829,9 +829,10 @@ let
 
   # Push down the properties of a definition's value. In the common case
   # of no property to push down, the definition is reused as-is.
-  pushDownDefinition =
+  pushDownDefinitions = concatMap (
     { file, value }@def:
-    if value ? _type then map (value: { inherit file value; }) (pushDownProperties value) else [ def ];
+    if value ? _type then map (value: { inherit file value; }) (pushDownProperties value) else [ def ]
+  );
 
   /**
     Merge a list of modules.  This will recurse over the option
@@ -975,10 +976,7 @@ let
                 let
                   # The definitions of 'name' with properties pushed down one level.
                   nested = mergeModules' loc decls (
-                    if rawDefinitionsByName ? ${name} then
-                      concatMap pushDownDefinition rawDefinitionsByName.${name}
-                    else
-                      [ ]
+                    if rawDefinitionsByName ? ${name} then pushDownDefinitions rawDefinitionsByName.${name} else [ ]
                   );
                 in
                 {
