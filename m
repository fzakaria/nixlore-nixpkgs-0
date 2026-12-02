From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] lib/modules/filterOverrides': destructure and avoid merge
Date: Wed, 02 Dec 2026 06:59:03 +0000
Message-ID: <596454.patch.c5c9a23ef60b@nixpkgs.nixlore.dev>
In-Reply-To: <596454@nixpkgs.nixlore.dev>
References: <596454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596454/commits/c5c9a23ef60b34110f2800d4942061e3f6bfc798
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index b2433c64ae7e..11590daa8732 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1608,9 +1608,19 @@ let
   filterOverrides' =
     let
       getPrio =
-        def: if def.value._type or "" == "override" then def.value.priority else defaultOverridePriority;
+        { value, ... }:
+        if value._type or null == "override" then value.priority else defaultOverridePriority;
+
       strip =
-        def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
+        { value, file, ... }@def:
+        if value._type or null == "override" then
+          {
+            inherit file;
+            value = value.content;
+          }
+        else
+          def;
+
       getMinPrio = foldl' (
         prev: def:
         let
