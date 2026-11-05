From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] lib/modules: inline checkModule and collectResults
Date: Thu, 05 Nov 2026 00:39:12 +0000
Message-ID: <583396.patch.41b8ab1539e1@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/41b8ab1539e181e4862a0500b73406c1d93f2152
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 25k fewer envs
- 2k fewer thunks
- 29k fewer function calls

And the code gets easier to read, too.
---
 lib/modules.nix | 49 ++++++++++++++++++++-----------------------------
 1 file changed, 20 insertions(+), 29 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 4737002fdc88..99afd59ab14f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -456,22 +456,16 @@ let
             if isFunction contents then applyModuleArgs' (toString m) contents else contents
           );
 
-      checkModule =
-        if class != null then
-          m:
-          if m._class == null || m._class == class then
-            m
-          else
-            throw ''
-              The module `${m._file or m.key}` (class: ${lib.strings.escapeNixString m._class}) cannot be imported into a module evaluation that expects class ${lib.strings.escapeNixString class}.
-
-              Help:
-              - Ensure that you are importing the correct module.
-              - Verify that the module's `_class`, ${lib.strings.escapeNixString m._class} matches the expected `class` ${lib.strings.escapeNixString class}.
-              - If you are using a custom class, make sure it is correctly defined and used consistently across your modules.
-            ''
-        else
-          m: m;
+      throwClassMismatch =
+        m:
+        throw ''
+          The module `${m._file or m.key}` (class: ${lib.strings.escapeNixString m._class}) cannot be imported into a module evaluation that expects class ${lib.strings.escapeNixString class}.
+
+          Help:
+          - Ensure that you are importing the correct module.
+          - Verify that the module's `_class`, ${lib.strings.escapeNixString m._class} matches the expected `class` ${lib.strings.escapeNixString class}.
+          - If you are using a custom class, make sure it is correctly defined and used consistently across your modules.
+        '';
 
       # isDisabled :: String -> [ { disabled, file } ] -> StructuredModule -> bool
       #
@@ -528,20 +522,13 @@ let
           }
       */
       collectStructuredModules =
-        let
-          collectResults = modules: {
-            disabled = concatLists (catAttrs "disabled" modules);
-            inherit modules;
-          };
-        in
         parentFile: parentKey: initialModules:
-        collectResults (
-          genList (
+        let
+          modules = genList (
             i:
             let
-              module = checkModule (
-                loadModule parentFile "${parentKey}:anon-${toString (i + 1)}" (elemAt initialModules i)
-              );
+              m = loadModule parentFile "${parentKey}:anon-${toString (i + 1)}" (elemAt initialModules i);
+              module = if class == null || m._class == null || m._class == class then m else throwClassMismatch m;
               collectedImports =
                 if module.imports != [ ] then
                   collectStructuredModules module._file module.key module.imports
@@ -564,8 +551,12 @@ let
                 else
                   (collectedImports.disabled or [ ]);
             }
-          ) (length initialModules)
-        );
+          ) (length initialModules);
+        in
+        {
+          disabled = concatLists (catAttrs "disabled" modules);
+          inherit modules;
+        };
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
       #
