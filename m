From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] lib/modules: push down definitions without a lambda per definition
Date: Thu, 05 Nov 2026 00:39:10 +0000
Message-ID: <583396.patch.7bf82709af0b@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/7bf82709af0bbcd3f25f772e51b538465c4454a1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most definitions carry no property to push down, so check for `_type`
first and only map over pushDownProperties when there is one.

Modules (`_file`, `config`) and definitions (`file`, `value`) spell
their attributes differently, so each call site destructures its own.

Wins vs. parent:

- 59k fewer envs
- 122k fewer thunks
- 59k fewer function calls
- 29k fewer primops
---
 lib/modules.nix | 35 +++++++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d9fc9da63ab5..6bd0cb11be31 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -796,11 +796,20 @@ let
     prefix: modules:
     mergeModules' prefix modules (
       concatMap (
-        m:
-        map (config: {
-          file = m._file;
-          inherit config;
-        }) (pushDownProperties m.config)
+        { _file, config, ... }:
+        # Fast path for the common case of no property to push down.
+        if config ? _type then
+          map (c: {
+            file = _file;
+            config = c;
+          }) (pushDownProperties config)
+        else
+          [
+            {
+              file = _file;
+              inherit config;
+            }
+          ]
       ) modules
     );
 
@@ -943,11 +952,17 @@ let
             nested = mergeModules' loc decls (
               if rawDefinitionsByName ? ${name} then
                 concatMap (
-                  def:
-                  map (config: {
-                    file = def.file;
-                    inherit config;
-                  }) (pushDownProperties def.value)
+                  { file, value }:
+                  # Fast path for the common case of no property to push down.
+                  if value ? _type then
+                    map (config: { inherit file config; }) (pushDownProperties value)
+                  else
+                    [
+                      {
+                        inherit file;
+                        config = value;
+                      }
+                    ]
                 ) defns'
               else
                 [ ]
