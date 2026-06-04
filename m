From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lib.modules.unifyModuleSyntax: don't default to empty `imports`
Date: Thu, 04 Jun 2026 15:52:04 +0000
Message-ID: <528010.patch.60b816da80d5@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/60b816da80d50048f06a9364e763e18f63c4bfa7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 64f73b6452e9..f868893979aa 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -524,6 +524,11 @@ let
           }
       */
       collectStructuredModules =
+        let
+          defaultCollectedImports = {
+            modules = [ ];
+          };
+        in
         initialModules: args:
         let
           recurse =
@@ -534,7 +539,11 @@ let
                 n: x:
                 let
                   module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
-                  collectedImports = recurse module._file module.key module.imports;
+                  collectedImports =
+                    if module ? imports then
+                      recurse module._file module.key module.imports
+                    else
+                      defaultCollectedImports;
                 in
                 {
                   key = module.key;
@@ -689,7 +698,7 @@ let
           _class = m._class or null;
           key = toString m.key or key;
           ${if m ? disabledModules then "disabledModules" else null} = m.disabledModules;
-          imports = m.imports or [ ];
+          ${if m ? imports then "imports" else null} = m.imports;
           options = m.options or { };
           config = addFreeformType (addMeta (m.config or { }));
         }
@@ -700,7 +709,7 @@ let
         _class = m._class or null;
         key = toString m.key or key;
         ${if m ? disabledModules then "disabledModules" else null} = m.disabledModules;
-        imports = m.require or [ ] ++ m.imports or [ ];
+        ${if m ? imports || m ? require then "imports" else null} = m.require or [ ] ++ m.imports or [ ];
         options = { };
         config = addFreeformType (
           removeAttrs m [
