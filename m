From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] lib.modules.collectStructuredModules: only pass args once
Date: Thu, 04 Jun 2026 15:52:01 +0000
Message-ID: <528010.patch.5723fbd1becf@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/5723fbd1becfb22905873f9a05dda04e2bcbd9cc
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 63 ++++++++++++++++++++++++++-----------------------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 9fb637ecdd6c..ffc235703890 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -523,38 +523,43 @@ let
       */
 
       collectStructuredModules =
-        parentFile: parentKey: initialModules: args:
+        initialModules: args:
         let
-          modules = imap1 (
-            n: x:
+          recurse =
+            parentFile: parentKey: imports:
             let
-              module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-              collectedImports = collectStructuredModules module._file module.key module.imports args;
+              modules = imap1 (
+                n: x:
+                let
+                  module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
+                  collectedImports = recurse module._file module.key module.imports;
+                in
+                {
+                  key = module.key;
+                  module = module;
+                  modules = collectedImports.modules;
+                  disabled =
+                    (
+                      if module.disabledModules != [ ] then
+                        [
+                          {
+                            file = module._file;
+                            disabled = module.disabledModules;
+                          }
+                        ]
+                      else
+                        [ ]
+                    )
+                    ++ collectedImports.disabled;
+                }
+              ) imports;
             in
             {
-              key = module.key;
-              module = module;
-              modules = collectedImports.modules;
-              disabled =
-                (
-                  if module.disabledModules != [ ] then
-                    [
-                      {
-                        file = module._file;
-                        disabled = module.disabledModules;
-                      }
-                    ]
-                  else
-                    [ ]
-                )
-                ++ collectedImports.disabled;
-            }
-          ) initialModules;
+              disabled = concatLists (catAttrs "disabled" modules);
+              inherit modules;
+            };
         in
-        {
-          disabled = concatLists (catAttrs "disabled" modules);
-          inherit modules;
-        };
+        recurse unknownModule "" initialModules;
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
       #
@@ -587,11 +592,11 @@ let
         map toModuleGraph (filter (x: x.key != "lib/modules.nix") modules);
     in
     modulesPath: initialModules: args: {
-      modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
+      modules = filterModules modulesPath (collectStructuredModules initialModules args);
       # Intentionally not shared with `modules` above: this allows
       # the return value of `collectStructuredModules`
       # to be garbage collected after `filterModules` returns.
-      graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules args);
+      graph = toGraph modulesPath (collectStructuredModules initialModules args);
     };
 
   /**
