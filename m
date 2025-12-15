From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.beets: make it easier to override builtin plugins
Date: Mon, 15 Dec 2025 22:06:39 +0000
Message-ID: <471166.patch.fb900e526ede@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166/commits/fb900e526ede395cd0ee326f45f95b608ff0878a
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, it required a `let in`:

https://github.com/NixOS/nixpkgs/pull/467091
---
 .../python-modules/beets/default.nix          | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index a390d64fe7f6..6c7f30134fbc 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -270,7 +270,7 @@ buildPythonPackage {
 
   passthru = {
     plugins = {
-      builtins = {
+      builtins = lib.recursiveUpdate {
         absubmit = {
           deprecated = true;
           testPaths = [ ];
@@ -441,7 +441,7 @@ buildPythonPackage {
         _utils = {
           testPaths = [ ];
         };
-      };
+      } (lib.filterAttrs (_: p: p.builtin or false) pluginOverrides);
       base = lib.mapAttrs (_: a: { builtin = true; } // a) beets.passthru.plugins.builtins;
       overrides = lib.mapAttrs (
         plugName:
@@ -485,6 +485,25 @@ buildPythonPackage {
 
             ${beets}/bin/beet -c $out/config.yaml > /dev/null
           '';
+
+      beets-with-new-builtin-plugin =
+        let
+          beets-with-new-builtin-plugin =
+            (beets.override {
+              beets = beets-with-new-builtin-plugin;
+
+              pluginOverrides = {
+                my_special_plugin.builtin = true;
+              };
+            }).overridePythonAttrs
+              (prev: {
+                postPatch = (prev.postPatch or "") + ''
+                  mkdir -p beetsplug/my_special_plugin
+                  touch beetsplug/my_special_plugin/__init__.py
+                '';
+              });
+        in
+        beets-with-new-builtin-plugin;
     };
   };
 
