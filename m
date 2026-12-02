From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] lib/modules/filterOverrides': inline `min` call
Date: Wed, 02 Dec 2026 06:58:55 +0000
Message-ID: <596454.patch.866c867aab87@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/866c867aab874ea4df9c29bea681e35095ecdcec
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves two function calls for every def (when there's multiple defs).
---
 lib/modules.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index c26960d83103..a6a66698ffa1 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -32,7 +32,6 @@ let
     length
     mapAttrs
     mapAttrsToList
-    min
     optional
     optionalAttrs
     optionalString
@@ -1621,7 +1620,13 @@ let
         def: if def.value._type or "" == "override" then def.value.priority else defaultOverridePriority;
       strip =
         def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
-      getMinPrio = foldl' (prio: def: min (getPrio def) prio) 9999;
+      getMinPrio = foldl' (
+        prev: def:
+        let
+          prio = getPrio def;
+        in
+        if prio < prev then prio else prev
+      ) 9999;
     in
     defs:
     # Optimize for the singleton case, equivalent to the `else` clause.
