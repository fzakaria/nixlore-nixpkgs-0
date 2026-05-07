From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib.options: avoid mapping over list if it's a singleton
Date: Thu, 07 May 2026 20:25:32 +0000
Message-ID: <517802.patch.310702450277@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/310702450277216b572a1315e8f4c6d2658c54e4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 59198894d2df..71ce469c3c82 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -430,25 +430,26 @@ rec {
   */
   mergeDefaultOption =
     loc: defs:
-    let
-      list = getValues defs;
-    in
-    if length list == 1 then
-      head list
-    else if all isFunction list then
-      x: mergeDefaultOption loc (map (f: f x) list)
-    else if all isList list then
-      concatLists list
-    else if all isAttrs list then
-      foldl' lib.mergeAttrs { } list
-    else if all isBool list then
-      any (x: x) list
-    else if all isString list then
-      lib.concatStrings list
-    else if all isInt list && all (x: x == head list) list then
-      head list
+    if length defs == 1 then
+      (head defs).value
     else
-      throw "Cannot merge definitions of `${showOption loc}'. Definition values:${showDefs defs}";
+      let
+        list = getValues defs;
+      in
+      if all isFunction list then
+        x: mergeDefaultOption loc (map (f: f x) list)
+      else if all isList list then
+        concatLists list
+      else if all isAttrs list then
+        foldl' lib.mergeAttrs { } list
+      else if all isBool list then
+        any (x: x) list
+      else if all isString list then
+        lib.concatStrings list
+      else if all (x: isInt x && x == head list) list then
+        head list
+      else
+        throw "Cannot merge definitions of `${showOption loc}'. Definition values:${showDefs defs}";
 
   /**
     Require a single definition.
