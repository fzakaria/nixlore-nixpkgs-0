From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] lib/modules/mergeModules': move function to higher scope
Date: Tue, 10 Nov 2026 17:56:32 +0000
Message-ID: <586292.patch.2ac30a6c2207@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/2ac30a6c22073d4744d795e609ed03d593096e05
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 37 ++++++++++++++++++-------------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index bab848dabc03..039cc29c510f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -890,6 +890,24 @@ let
   mergeModules' =
     let
       catUnmatched = catAttrs "unmatchedDefns";
+      # Convert an option tree decl to a submodule option decl
+      optionTreeToOption =
+        decl:
+        if decl.options._type or null == "option" then
+          decl
+        else
+          decl
+          // {
+            options = mkOption {
+              type = types.submoduleWith {
+                modules = [ { options = decl.options; } ];
+                # `null` is not intended for use by modules. It is an internal
+                # value that means "whatever the user has declared elsewhere".
+                # This might become obsolete with https://github.com/NixOS/nixpkgs/issues/162398
+                shorthandOnlyDefinesConfig = null;
+              };
+            };
+          };
     in
     prefix: modules: configs:
     let
@@ -1026,25 +1044,6 @@ let
             )
         ) configs
       );
-
-      # Convert an option tree decl to a submodule option decl
-      optionTreeToOption =
-        decl:
-        if decl.options._type or null == "option" then
-          decl
-        else
-          decl
-          // {
-            options = mkOption {
-              type = types.submoduleWith {
-                modules = [ { options = decl.options; } ];
-                # `null` is not intended for use by modules. It is an internal
-                # value that means "whatever the user has declared elsewhere".
-                # This might become obsolete with https://github.com/NixOS/nixpkgs/issues/162398
-                shorthandOnlyDefinesConfig = null;
-              };
-            };
-          };
     in
     {
       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
