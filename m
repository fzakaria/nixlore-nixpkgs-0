From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/48] lib/types: refactor enum
Date: Tue, 30 Sep 2025 17:02:36 +0000
Message-ID: <447536.patch.2db8cf2108d7@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/2db8cf2108d72768411f34989f5dbec7dd95c6eb
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 7df538bd4202..546e307a7109 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1422,8 +1422,8 @@ let
       );
 
       # A value from a set of allowed ones.
-      enum =
-        values:
+      enum = mkOptionType (
+        self: values:
         let
           inherit (lib.lists) unique;
           show =
@@ -1437,7 +1437,7 @@ let
             else
               ''<${builtins.typeOf v}>'';
         in
-        mkOptionType rec {
+        {
           name = "enum";
           description =
             # Length 0 or 1 enums may occur in a design pattern with type merging
@@ -1453,12 +1453,13 @@ let
           descriptionClass = if builtins.length values < 2 then "noun" else "conjunction";
           check = flip elem values;
           merge = mergeEqualOption;
-          functor = (defaultFunctor name) // {
+          functor = defaultFunctor self // {
+            type = payload: self.__constructor__ payload.values;
             payload = { inherit values; };
-            type = payload: types.enum payload.values;
             binOp = a: b: { values = unique (a.values ++ b.values); };
           };
-        };
+        }
+      );
 
       # Either value of type `t1` or `t2`.
       either =
