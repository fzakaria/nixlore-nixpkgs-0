From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib.modules.collectStructuredModules: inline function call
Date: Thu, 04 Jun 2026 15:52:00 +0000
Message-ID: <528010.patch.916b2f5bfc1c@nixpkgs.nixlore.dev>
In-Reply-To: <528010@nixpkgs.nixlore.dev>
References: <528010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528010/commits/916b2f5bfc1c52bda064718b47f019d78ab0c4fa
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 2820aa921bf2..9fb637ecdd6c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -521,16 +521,11 @@ let
             ];
           }
       */
+
       collectStructuredModules =
-        let
-          collectResults = modules: {
-            disabled = concatLists (catAttrs "disabled" modules);
-            inherit modules;
-          };
-        in
         parentFile: parentKey: initialModules: args:
-        collectResults (
-          imap1 (
+        let
+          modules = imap1 (
             n: x:
             let
               module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);
@@ -554,8 +549,12 @@ let
                 )
                 ++ collectedImports.disabled;
             }
-          ) initialModules
-        );
+          ) initialModules;
+        in
+        {
+          disabled = concatLists (catAttrs "disabled" modules);
+          inherit modules;
+        };
 
       # filterModules :: String -> { disabled, modules } -> [ Module ]
       #
