From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] lib/types: refactor anything
Date: Tue, 30 Sep 2025 17:02:47 +0000
Message-ID: <447536.patch.4acd1c0ef333@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/4acd1c0ef3330685a4a1055520338937624be655
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 166c505d9375..4c8a8867fa7c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -379,7 +379,7 @@ let
         merge = mergeOneOption;
       };
 
-      anything = mkOptionType {
+      anything = mkOptionType (self: {
         name = "anything";
         description = "anything";
         descriptionClass = "noun";
@@ -403,12 +403,12 @@ let
             mergeFunction =
               {
                 # Recursively merge attribute sets
-                set = (attrsOf anything).merge;
+                set = (attrsOf self).merge;
                 # This is the type of packages, only accept a single definition
                 stringCoercibleSet = mergeOneOption;
                 lambda =
                   loc: defs: arg:
-                  anything.merge (loc ++ [ "<function body>" ]) (
+                  self.merge (loc ++ [ "<function body>" ]) (
                     map (def: {
                       file = def.file;
                       value = def.value arg;
@@ -419,7 +419,7 @@ let
               .${commonType} or mergeEqualOption;
           in
           mergeFunction loc defs;
-      };
+      });
 
       unspecified = mkOptionType {
         name = "unspecified";
