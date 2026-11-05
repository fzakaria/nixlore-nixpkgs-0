From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] lib/modules: recurse with genList in collectStructuredModules
Date: Thu, 05 Nov 2026 00:39:11 +0000
Message-ID: <583396.patch.f6dc1cff0eed@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/f6dc1cff0eedd0918578e0eb5c2439cb408bf5f5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since imap1 is itself implemented with genList, calling genList directly
saves a function call per module.

Wins vs. parent:

- 59k fewer envs
- 12k fewer thunks
- 59k fewer function calls

And no regressions. A win.
---
 lib/modules.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6bd0cb11be31..4737002fdc88 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -13,14 +13,15 @@ let
     concatMap
     concatStringsSep
     elem
+    elemAt
     filter
     foldl'
     functionArgs
     getAttrFromPath
     genericClosure
+    genList
     head
     id
-    imap1
     init
     isAttrs
     isBool
@@ -535,10 +536,12 @@ let
         in
         parentFile: parentKey: initialModules:
         collectResults (
-          imap1 (
-            n: x:
+          genList (
+            i:
             let
-              module = checkModule (loadModule parentFile "${parentKey}:anon-${toString n}" x);
+              module = checkModule (
+                loadModule parentFile "${parentKey}:anon-${toString (i + 1)}" (elemAt initialModules i)
+              );
               collectedImports =
                 if module.imports != [ ] then
                   collectStructuredModules module._file module.key module.imports
@@ -561,7 +564,7 @@ let
                 else
                   (collectedImports.disabled or [ ]);
             }
-          ) initialModules
+          ) (length initialModules)
         );
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
