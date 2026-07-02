From: "d18g" <gootvilig.davidhai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: types.attrTag declaration info
Date: Thu, 02 Jul 2026 12:45:18 +0000
Message-ID: <537791.patch.0362e1f2d1c3@nixpkgs.nixlore.dev>
In-Reply-To: <537791@nixpkgs.nixlore.dev>
References: <537791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537791/commits/0362e1f2d1c3d2c6f336b6c8463b5c5f13143ac6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #303082

(cherry picked from commit 495906d50abddbe724d52b5bb29987bab7ba7272)
---
 lib/tests/modules/types-attrTag.nix | 17 +++++++++++++++--
 lib/types.nix                       | 22 ++++++++++++++++++++++
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
index d48badae391f..167f839c027c 100644
--- a/lib/tests/modules/types-attrTag.nix
+++ b/lib/tests/modules/types-attrTag.nix
@@ -120,7 +120,17 @@ in
       assert config.merged.positive == { yay = 100; };
       assert config.merged.extensi-foo == { extensible = "foo"; };
       assert config.merged.extensi-bar == { extensible = "bar"; };
+      assert config.docs."submodules.<name>.foo.bar".declarations == [ __curPos.file ];
       assert config.docs."submodules.<name>.foo.bar".type == "signed integer";
+      assert
+        lib.length
+          (options.submodules.type.nestedTypes.elemType.nestedTypes.foo.type.getSubOptions [ ])
+          .bar.declarationPositions == 1;
+      assert
+        (lib.head
+          (options.submodules.type.nestedTypes.elemType.nestedTypes.foo.type.getSubOptions [ ])
+          .bar.declarationPositions
+        ).file == __curPos.file;
       assert config.docs."submodules.<name>.qux".type == "string";
       assert config.docs."submodules.<name>.qux".declarations == [ __curPos.file ];
       assert
@@ -133,8 +143,11 @@ in
       assert config.docs."submodules.<name>.qux".description == "A qux for when you don't want a foo";
       assert config.docs."submodules.<name>.qux".readOnly == false;
       assert config.docs."submodules.<name>.qux".visible == true;
-      # Not available (yet?)
-      # assert config.docs."submodules.<name>.qux".declarationsWithPositions == [ ... ];
+      assert
+        lib.length options.submodules.type.nestedTypes.elemType.nestedTypes.qux.declarationPositions == 1;
+      assert
+        (lib.head options.submodules.type.nestedTypes.elemType.nestedTypes.qux.declarationPositions).file
+        == __curPos.file;
       assert options.submodules.declarations == [ __curPos.file ];
       assert lib.length options.submodules.declarationPositions == 1;
       assert (lib.head options.submodules.declarationPositions).file == __curPos.file;
diff --git a/lib/types.nix b/lib/types.nix
index 5a42ada60d84..3991bcf72d37 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -27,6 +27,7 @@ let
     ;
   inherit (lib.lists)
     concatLists
+    concatMap
     elemAt
     filter
     foldl'
@@ -1004,6 +1005,27 @@ rec {
         else
           throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
       nestedTypes = tags;
+      getSubModules =
+        let
+          tagsWithSubModules = filterAttrs (_: mods: mods != null) (
+            mapAttrs (_: opt: opt.type.getSubModules) tags
+          );
+        in
+        if tagsWithSubModules == { } then null else [ tagsWithSubModules ];
+      substSubModules =
+        allWrappedModules:
+        let
+          tagsWithNewTypes = zipAttrsWith (tag: tags.${tag}.type.substSubModules) (
+            concatMap (
+              { _file, imports }: map (mapAttrs (_: imports: { inherit _file imports; })) imports
+            ) allWrappedModules
+          );
+        in
+        attrTag (
+          mapAttrs (
+            tag: opt: opt // (optionalAttrs (tagsWithNewTypes ? ${tag}) { type = tagsWithNewTypes.${tag}; })
+          ) tags
+        );
       functor = defaultFunctor "attrTag" // {
         type = { tags, ... }: lib.types.attrTag tags;
         payload = { inherit tags; };
