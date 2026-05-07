From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] lib.modules: avoid override filtering on singleton lists
Date: Thu, 07 May 2026 22:58:58 +0000
Message-ID: <517843.patch.4a63856f0225@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/4a63856f0225d86d3fdb0c60e756ff54b060e3f6
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2b3fdb3d3935..8245b0c14e2a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1440,13 +1440,20 @@ let
         def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
     in
     defs:
-    let
-      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
-    in
-    {
-      values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
-      inherit highestPrio;
-    };
+    # Optimize for the singleton case, equivalent to the `else` clause.
+    if length defs == 1 then
+      {
+        values = map strip defs;
+        highestPrio = getPrio (head defs);
+      }
+    else
+      let
+        highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
+      in
+      {
+        values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
+        inherit highestPrio;
+      };
 
   /**
     Sort a list of properties.  The sort priority of a property is
