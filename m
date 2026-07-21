From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.setFunctionArgs: preserve callable set attributes
Date: Tue, 21 Jul 2026 23:37:47 +0000
Message-ID: <544370.patch.91c9d9fb957a@nixpkgs.nixlore.dev>
In-Reply-To: <544370@nixpkgs.nixlore.dev>
References: <544370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544370/commits/91c9d9fb957aefcbd09b67bdacd1b3a41f405c92
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index f333440ee384..9a67bf03b1c1 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -15,6 +15,7 @@ let
   inherit (lib)
     foldr
     fromJSON
+    isAttrs
     isString
     readFile
     ;
@@ -1078,11 +1079,17 @@ in
     setFunctionArgs : (a -> b) -> { [String] :: Bool } -> (a -> b)
     ```
   */
-  setFunctionArgs = f: args: {
-    # TODO: Should we add call-time "type" checking like built in?
-    __functor = self: f;
-    __functionArgs = args;
-  };
+  setFunctionArgs =
+    f:
+    if isAttrs f then
+      # Preserve additional attributes f may carry.
+      args: f // { __functionArgs = args; }
+    else
+      args: {
+        # TODO: Should we add call-time "type" checking like built in?
+        __functor = self: f;
+        __functionArgs = args;
+      };
 
   /**
     Extract the expected function arguments from a function.
