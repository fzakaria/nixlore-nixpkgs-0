From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: keep other attributes of f in setFunctionArgs
Date: Fri, 24 Oct 2025 19:23:06 +0000
Message-ID: <455340.patch.709b14e76375@nixpkgs.nixlore.dev>
In-Reply-To: <455340@nixpkgs.nixlore.dev>
References: <455340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455340/commits/709b14e76375b2cbebc45107dc49f98f3bb7d434
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the provided argument `f` is an attrset, it is incorrect to discard its other attributes by creating a new attrset.
The purpose of this function is only to set `__functionArgs`, not to create a new function that ignores all attributes except `__functor`.
---
 lib/trivial.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 9c4deafb402c..b1b93c9bd902 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1004,11 +1004,18 @@ in
 
     : 2\. Function argument
   */
-  setFunctionArgs = f: args: {
-    # TODO: Should we add call-time "type" checking like built in?
-    __functor = self: f;
-    __functionArgs = args;
-  };
+  setFunctionArgs =
+    f: args:
+    if lib.isAttrs f then
+      f
+      // {
+        __functionArgs = args;
+      }
+    else
+      {
+        __functor = self: f;
+        __functionArgs = args;
+      };
 
   /**
     Extract the expected function arguments from a function.
