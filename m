From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] lib/modules/collectStructuredModules: destructure parent module directly
Date: Tue, 10 Nov 2026 17:56:24 +0000
Message-ID: <586292.patch.9327e47ec4ff@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/9327e47ec4ffd0632003ec9f4c0a1fdad6f46343
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 98b9c4c39d83..6c2d73f9be43 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -533,14 +533,19 @@ let
           }
       */
       collectStructuredModules =
-        parentFile: parentKey: initialModules:
+        {
+          _file,
+          key,
+          imports,
+          ...
+        }:
         let
           modules = genList (
             i:
             let
-              m = loadModule (elemAt initialModules i) "${parentKey}:anon-${toString (i + 1)}" parentFile;
+              m = loadModule (elemAt imports i) "${key}:anon-${toString (i + 1)}" _file;
               module = if class == null || m._class == null || m._class == class then m else throwClassMismatch m;
-              collectedImports = collectStructuredModules module._file module.key module.imports;
+              collectedImports = collectStructuredModules module;
             in
             if module.imports == [ ] then
               # can't recurse deeper
@@ -572,7 +577,7 @@ let
                   else
                     collectedImports.disabled;
               }
-          ) (length initialModules);
+          ) (length imports);
         in
         {
           disabled = concatLists (catDisabled modules);
@@ -621,11 +626,19 @@ let
         map toModuleGraph (filter (x: x.key != "lib/modules.nix") modules);
     in
     {
-      modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules);
+      modules = filterModules modulesPath (collectStructuredModules {
+        _file = unknownModule;
+        key = "";
+        imports = initialModules;
+      });
       # Intentionally not shared with `modules` above: this allows
       # the return value of `collectStructuredModules`
       # to be garbage collected after `filterModules` returns.
-      graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules);
+      graph = toGraph modulesPath (collectStructuredModules {
+        _file = unknownModule;
+        key = "";
+        imports = initialModules;
+      });
     };
 
   /**
