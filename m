From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] lib/types: refactor attrTag
Date: Tue, 30 Sep 2025 17:02:33 +0000
Message-ID: <447536.patch.a0c821a85631@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/a0c821a856311ae1336fa014268df4e1d4e0d98e
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 66e6b4b455ac..c7f2ac2b29d1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -950,16 +950,13 @@ let
           nestedTypes.elemType = elemType;
         };
 
-      attrTag =
-        tags:
-        let
-          tags_ = tags;
-        in
+      attrTag = mkOptionType (
+        self: tags':
         let
           tags = mapAttrs (
             n: opt:
             builtins.addErrorContext
-              "while checking that attrTag tag ${lib.strings.escapeNixIdentifier n} is an option with a type${inAttrPosSuffix tags_ n}"
+              "while checking that attrTag tag ${lib.strings.escapeNixIdentifier n} is an option with a type${inAttrPosSuffix tags' n}"
               (
                 throwIf (opt._type or null != "option")
                   "In attrTag, each tag value must be an option, but tag ${lib.strings.escapeNixIdentifier n} ${
@@ -976,23 +973,23 @@ let
                   declarations =
                     opt.declarations or (
                       let
-                        pos = builtins.unsafeGetAttrPos n tags_;
+                        pos = builtins.unsafeGetAttrPos n tags';
                       in
                       if pos == null then [ ] else [ pos.file ]
                     );
                   declarationPositions =
                     opt.declarationPositions or (
                       let
-                        pos = builtins.unsafeGetAttrPos n tags_;
+                        pos = builtins.unsafeGetAttrPos n tags';
                       in
                       if pos == null then [ ] else [ pos ]
                     );
                 }
               )
-          ) tags_;
+          ) tags';
           choicesStr = concatMapStringsSep ", " lib.strings.escapeNixIdentifier (attrNames tags);
         in
-        mkOptionType {
+        {
           name = "attrTag";
           description = "attribute-tagged union";
           descriptionClass = "noun";
@@ -1022,8 +1019,8 @@ let
             else
               throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
           nestedTypes = tags;
-          functor = defaultFunctor "attrTag" // {
-            type = { tags, ... }: types.attrTag tags;
+          functor = defaultFunctor self // {
+            type = { tags, ... }: self.__constructor__ tags;
             payload = { inherit tags; };
             binOp =
               let
@@ -1057,7 +1054,8 @@ let
                   ) (builtins.intersectAttrs a.tags b.tags);
               };
           };
-        };
+        }
+      );
 
       # A value produced by `lib.mkLuaInline`
       luaInline = mkOptionType {
