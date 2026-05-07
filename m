From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.modules: use concatMap for override filtering
Date: Thu, 07 May 2026 08:57:11 +0000
Message-ID: <517603.patch.d5af00b7ec0e@nixpkgs.nixlore.dev>
In-Reply-To: <517603@nixpkgs.nixlore.dev>
References: <517603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517603/commits/d5af00b7ec0ed33307e1eaf6755fde35155fd500
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index e369d98a6426..4ecdb39c9ad1 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1432,16 +1432,18 @@ let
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
 
