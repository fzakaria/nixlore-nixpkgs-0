From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib.options: avoid folding if the `all` check passes
Date: Thu, 07 May 2026 20:25:34 +0000
Message-ID: <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
In-Reply-To: <517802@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802/commits/e037573b25d0bb1bca462bd4753b8e905514956d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 3e9b678679a9..20d7a0bfe60d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -516,18 +516,25 @@ rec {
     else if defs == [ ] then
       abort "This case should never happen."
     else
-      (foldl' (
-        first: def:
-        if def.value != first.value then
-          throw "The option `${showOption loc}' has conflicting definition values:${
-            showDefs [
-              first
-              def
-            ]
-          }\n${prioritySuggestion}"
-        else
-          first
-      ) (head defs) (tail defs)).value;
+      let
+        first = (head defs).value;
+      in
+      # Only fold to find the error if any of the values aren't equal
+      if all (def: def.value == first) (tail defs) then
+        first
+      else
+        (foldl' (
+          first: def:
+          if def.value != first.value then
+            throw "The option `${showOption loc}' has conflicting definition values:${
+              showDefs [
+                first
+                def
+              ]
+            }\n${prioritySuggestion}"
+          else
+            first
+        ) (head defs) (tail defs)).value;
 
   /**
     Extracts values of all `value` keys of the given list.
