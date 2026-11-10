From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] lib/modules/collectStructuredModules: avoid logic if we don't recurse
Date: Tue, 10 Nov 2026 17:56:23 +0000
Message-ID: <586292.patch.d55f65071a8d@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/d55f65071a8df873dc2fd06b9e0768d650ee0a3a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than setting `collectedImports` to {}, we simply split into two
attrset cases for whether we actually needed to recurse.
---
 lib/modules.nix | 52 +++++++++++++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 8440a5d9e82d..98b9c4c39d83 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -540,28 +540,38 @@ let
             let
               m = loadModule (elemAt initialModules i) "${parentKey}:anon-${toString (i + 1)}" parentFile;
               module = if class == null || m._class == null || m._class == class then m else throwClassMismatch m;
-              collectedImports =
-                if module.imports != [ ] then
-                  collectStructuredModules module._file module.key module.imports
-                else
-                  { };
+              collectedImports = collectStructuredModules module._file module.key module.imports;
             in
-            {
-              key = module.key;
-              module = module;
-              modules = collectedImports.modules or [ ];
-              disabled =
-                if module.disabledModules != [ ] then
-                  [
-                    {
-                      file = module._file;
-                      disabled = module.disabledModules;
-                    }
-                  ]
-                  ++ (collectedImports.disabled or [ ])
-                else
-                  (collectedImports.disabled or [ ]);
-            }
+            if module.imports == [ ] then
+              # can't recurse deeper
+              {
+                key = module.key;
+                module = module;
+                modules = [ ];
+                ${if module.disabledModules != [ ] then "disabled" else null} = [
+                  {
+                    file = module._file;
+                    disabled = module.disabledModules;
+                  }
+                ];
+              }
+            else
+              {
+                key = module.key;
+                module = module;
+                modules = collectedImports.modules;
+                disabled =
+                  if module.disabledModules != [ ] then
+                    [
+                      {
+                        file = module._file;
+                        disabled = module.disabledModules;
+                      }
+                    ]
+                    ++ collectedImports.disabled
+                  else
+                    collectedImports.disabled;
+              }
           ) (length initialModules);
         in
         {
