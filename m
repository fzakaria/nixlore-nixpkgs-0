From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] lib.modules.collectStructuredModules: only include disabled if nonempty
Date: Thu, 04 Jun 2026 15:52:02 +0000
Message-ID: <528010.patch.f998713bcc3c@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/f998713bcc3cc1ff61abaf647c277fcc4e6f3846
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index ffc235703890..cb906895be36 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -509,6 +509,8 @@ let
                 # All modules imported by the module for key1
                 modules = [
                   {
+                    # no disabled attribute, since this module doesn't disable
+                    # anything
                     key = <key1-1>;
                     module = <module for key1-1>;
                     # All modules imported by the module for key1-1
@@ -521,13 +523,13 @@ let
             ];
           }
       */
-
       collectStructuredModules =
         initialModules: args:
         let
           recurse =
             parentFile: parentKey: imports:
             let
+              disabled = catAttrs "disabled" modules;
               modules = imap1 (
                 n: x:
                 let
@@ -538,7 +540,10 @@ let
                   key = module.key;
                   module = module;
                   modules = collectedImports.modules;
-                  disabled =
+                  # only include a disabled attribute if any modules have to be
+                  # disabled. most people don't disable any modules, which lets
+                  # us skip the work of merging the lists together
+                  ${if module.disabledModules != [ ] || collectedImports ? disabled then "disabled" else null} =
                     (
                       if module.disabledModules != [ ] then
                         [
@@ -550,16 +555,21 @@ let
                       else
                         [ ]
                     )
-                    ++ collectedImports.disabled;
+                    ++ collectedImports.disabled or [ ];
                 }
               ) imports;
             in
             {
-              disabled = concatLists (catAttrs "disabled" modules);
+              ${if disabled != [ ] then "disabled" else null} = concatLists disabled;
               inherit modules;
             };
+
+          result = recurse unknownModule "" initialModules;
         in
-        recurse unknownModule "" initialModules;
+        {
+          disabled = result.disabled or [ ];
+          inherit (result) modules;
+        };
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
       #
