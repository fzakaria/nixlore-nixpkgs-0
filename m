From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] lib/modules/collectStructuredModules: don't recurse on empty imports
Date: Wed, 04 Nov 2026 06:37:59 +0000
Message-ID: <583020.patch.6d6a008e2bec@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020/commits/6d6a008e2bec629c47453c14fa0d67f005efcce5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0958fbcc65d9..3eeb35b33aaf 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -540,12 +540,16 @@ let
             n: x:
             let
               module = checkModule (loadModule parentFile "${parentKey}:anon-${toString n}" x);
-              collectedImports = collectStructuredModules module._file module.key module.imports;
+              collectedImports =
+                if module.imports != [ ] then
+                  collectStructuredModules module._file module.key module.imports
+                else
+                  { };
             in
             {
               key = module.key;
               module = module;
-              modules = collectedImports.modules;
+              modules = collectedImports.modules or [ ];
               disabled =
                 if module.disabledModules != [ ] then
                   [
@@ -554,9 +558,9 @@ let
                       disabled = module.disabledModules;
                     }
                   ]
-                  ++ collectedImports.disabled
+                  ++ (collectedImports.disabled or [ ])
                 else
-                  collectedImports.disabled;
+                  (collectedImports.disabled or [ ]);
             }
           ) initialModules
         );
