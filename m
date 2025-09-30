From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/48] lib/types: use __constructor__ in defaultFunctor
Date: Tue, 30 Sep 2025 17:02:28 +0000
Message-ID: <447536.patch.48b30f2c1d1f@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/48b30f2c1d1f443f1ab9c8252c6b6c467ed88c5b
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3be0f8a5da97..9ab4d2b563a6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -161,13 +161,27 @@ let
         f.type;
 
     # Default type functor
-    defaultFunctor = name: {
-      inherit name;
-      type = types.${name} or null;
-      wrapped = null;
-      payload = null;
-      binOp = a: b: null;
-    };
+    defaultFunctor =
+      self:
+      lib.warnIfNot (isAttrs self)
+        ''
+          Passing name to `types.defaultFunctor` is deprecated.
+          You should pass `self` of the function instead:
+          ```nix
+            lib.types.mkOptionType (self: {
+              name = "${lib.escape [ "\"" ] self}";
+              functor = lib.types.defaultFunctor self;
+              # ...
+            })
+          ```
+        ''
+        {
+          name = if isAttrs self then self.name else self;
+          type = if isAttrs self then self.__constructor__ else types.${self} or null;
+          wrapped = null;
+          payload = null;
+          binOp = a: b: null;
+        };
 
     isOptionType = isType "option-type";
     mkOptionType =
