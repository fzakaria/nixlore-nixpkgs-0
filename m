From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] lib/modules/mergeDefinitions: inline variable
Date: Tue, 10 Nov 2026 17:56:36 +0000
Message-ID: <586292.patch.f722f478dc4e@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/f722f478dc4ebe51cfa8381791e122047f403db7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index df4059921b34..d6d03b2a53c9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1410,17 +1410,14 @@ let
 
           # Process mkOverride properties.
           defsFiltered = filterOverrides' defsNormalized;
-
-          # Sort mkOrder properties.
-          defsSorted =
-            # Avoid sorting if we don't have to.
+        in
+        {
+          values =
+            # Sort mkOrder properties.
             if any (def: def.value._type or "" == "order") defsFiltered.values then
               sortProperties defsFiltered.values
             else
               defsFiltered.values;
-        in
-        {
-          values = defsSorted;
           highestPrio = defsFiltered.highestPrio;
         };
     defsFinal = defsFinal'.values;
