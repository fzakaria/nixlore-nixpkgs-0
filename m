From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lib.modules: use concatMap for override filtering
Date: Thu, 07 May 2026 22:58:57 +0000
Message-ID: <517843.patch.b707b446bac3@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/b707b446bac36b8150877ddd273013fcb352c8c5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 207b9f3cc6b4..2b3fdb3d3935 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1433,16 +1433,18 @@ let
   filterOverrides = defs: (filterOverrides' defs).values;
 
   filterOverrides' =
-    defs:
     let
       getPrio =
         def: if def.value._type or "" == "override" then def.value.priority else defaultOverridePriority;
-      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
       strip =
         def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
     in
+    defs:
+    let
+      highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
+    in
     {
-      values = map strip (filter (def: getPrio def == highestPrio) defs);
+      values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
       inherit highestPrio;
     };
 
