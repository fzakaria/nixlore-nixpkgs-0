From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lib.modules.unifyModuleSyntax: don't default to empty `disabledModules`
Date: Thu, 04 Jun 2026 15:52:03 +0000
Message-ID: <528010.patch.7205056c124f@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/7205056c124f2c849d7b8266c324c80e9e1814c5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index cb906895be36..64f73b6452e9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -543,9 +543,9 @@ let
                   # only include a disabled attribute if any modules have to be
                   # disabled. most people don't disable any modules, which lets
                   # us skip the work of merging the lists together
-                  ${if module.disabledModules != [ ] || collectedImports ? disabled then "disabled" else null} =
+                  ${if module ? disabledModules || collectedImports ? disabled then "disabled" else null} =
                     (
-                      if module.disabledModules != [ ] then
+                      if module ? disabledModules then
                         [
                           {
                             file = module._file;
@@ -688,7 +688,7 @@ let
           _file = toString m._file or file;
           _class = m._class or null;
           key = toString m.key or key;
-          disabledModules = m.disabledModules or [ ];
+          ${if m ? disabledModules then "disabledModules" else null} = m.disabledModules;
           imports = m.imports or [ ];
           options = m.options or { };
           config = addFreeformType (addMeta (m.config or { }));
@@ -699,7 +699,7 @@ let
         _file = toString m._file or file;
         _class = m._class or null;
         key = toString m.key or key;
-        disabledModules = m.disabledModules or [ ];
+        ${if m ? disabledModules then "disabledModules" else null} = m.disabledModules;
         imports = m.require or [ ] ++ m.imports or [ ];
         options = { };
         config = addFreeformType (
