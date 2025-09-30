From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] nixos/modules/misc/meta: refactor docFile and buildDocsInSandbox types
Date: Tue, 30 Sep 2025 17:03:00 +0000
Message-ID: <447536.patch.71032dc7cb90@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/71032dc7cb9055bd0f0b6b4937692ab22ab33b31
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/meta.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 20a2c99904d1..91e104648867 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -1,10 +1,12 @@
 { lib, ... }:
 let
-  docFile = lib.types.path // {
-    # Returns tuples of
-    #   { file = "module location"; value = <path/to/doc.xml>; }
-    merge = loc: defs: defs;
-  };
+  docFile = lib.types.path.extend (
+    final: prev: {
+      # Returns tuples of
+      #   { file = "module location"; value = <path/to/doc.xml>; }
+      merge = loc: defs: defs;
+    }
+  );
 in
 
 {
@@ -24,9 +26,11 @@ in
       };
 
       buildDocsInSandbox = lib.mkOption {
-        type = lib.types.bool // {
-          merge = loc: defs: defs;
-        };
+        type = lib.types.bool.extend (
+          final: prev: {
+            merge = loc: defs: defs;
+          }
+        );
         internal = true;
         default = true;
         description = ''
