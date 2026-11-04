From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] lib/modules/pushDownProperties: avoid nested calls for common case
Date: Wed, 04 Nov 2026 06:37:54 +0000
Message-ID: <583020.patch.e2b35cbb2336@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/e2b35cbb23368c621318d85a9f6b79fc577f8749
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we would always call `pushDownProperties` recursively - but
now we only do it if the second layer also needs to be pushed. Saves a
`map` and a function call on each definition.
---
 lib/modules.nix | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 40f5552c3b60..a82b864e9255 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1399,24 +1399,35 @@ let
   */
   pushDownProperties =
     let
-      mapAttrsIfAttrs =
-        f: val:
-        if isAttrs val then
-          mapAttrs f val
+      pushDownContent =
+        f: content:
+        if content ? _type then
+          map (
+            val:
+            if isAttrs val then
+              mapAttrs f val
+            else
+              # This does not actually work, since arriving here means we have e.g.
+              # (lib.mkIf cond nonAttrs), while an attrset is expected. However,
+              # avoiding the mapAttrs call here gives better errors later.
+              val
+          ) (pushDownProperties content)
+        else if isAttrs content then
+          # Equivalent to the above `map`, but prevents extra primops and
+          # function calls on the hot path.
+          [ (mapAttrs f content) ]
         else
-          # This does not actually work, since arriving here means we have e.g.
-          # (lib.mkIf cond nonAttrs), while an attrset is expected. However,
-          # avoiding the mapAttrs call here gives better errors later.
-          val;
+          # See above comment on `lib.mkIf cond nonAttrs`
+          [ content ];
     in
     cfg:
     if cfg ? _type then
       if cfg._type == "if" then
-        map (mapAttrsIfAttrs (n: mkIf cfg.condition)) (pushDownProperties cfg.content)
+        pushDownContent (_: mkIf cfg.condition) cfg.content
       else if cfg._type == "merge" then
         concatMap pushDownProperties cfg.contents
       else if cfg._type == "override" then
-        map (mapAttrsIfAttrs (n: mkOverride cfg.priority)) (pushDownProperties cfg.content)
+        pushDownContent (_: mkOverride cfg.priority) cfg.content
       # FIXME: handle mkOrder?
       else
         [ cfg ]
