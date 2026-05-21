From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.generators.toGitINI: use concatMap to avoid a flatten at the end
Date: Thu, 21 May 2026 22:33:28 +0000
Message-ID: <522818.patch.ad02f2310f12@nixpkgs.nixlore.dev>
In-Reply-To: <522818@nixpkgs.nixlore.dev>
References: <522818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522818/commits/ad02f2310f1276127956957e0898db62750a1f7c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 4106e9af6581..c9361f2092dc 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -26,6 +26,7 @@ let
     assertMsg
     attrNames
     concatLists
+    concatMap
     concatMapStringsSep
     concatStrings
     concatStringsSep
@@ -413,17 +414,21 @@ rec {
           recurse =
             path: value:
             if isAttrs value && !isDerivation value then
-              mapAttrsToList (name: value: recurse ([ name ] ++ path) value) value
+              concatMap (name: recurse ([ name ] ++ path) value.${name}) (attrNames value)
             else if length path > 1 then
-              {
-                ${concatStringsSep "." (reverseList (tail path))}.${head path} = value;
-              }
+              [
+                {
+                  ${concatStringsSep "." (reverseList (tail path))}.${head path} = value;
+                }
+              ]
             else
-              {
-                ${head path} = value;
-              };
+              [
+                {
+                  ${head path} = value;
+                }
+              ];
         in
-        attrs: foldl recursiveUpdate { } (flatten (recurse [ ] attrs));
+        attrs: foldl recursiveUpdate { } (recurse [ ] attrs);
 
       toINI_ = toINI { inherit mkKeyValue mkSectionName; };
     in
