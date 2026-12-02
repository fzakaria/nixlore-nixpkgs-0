From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lib/modules/filterOverrides': partially apply primop
Date: Wed, 02 Dec 2026 06:58:54 +0000
Message-ID: <596454.patch.f7da2a75cfed@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/f7da2a75cfed42d0fc1675b73ba00cb547392ce1
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 97a1189c4f66..c26960d83103 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1621,6 +1621,7 @@ let
         def: if def.value._type or "" == "override" then def.value.priority else defaultOverridePriority;
       strip =
         def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
+      getMinPrio = foldl' (prio: def: min (getPrio def) prio) 9999;
     in
     defs:
     # Optimize for the singleton case, equivalent to the `else` clause.
@@ -1631,7 +1632,7 @@ let
       }
     else
       let
-        highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
+        highestPrio = getMinPrio defs;
       in
       {
         values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
