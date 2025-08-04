From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: make withPlugins support replacements
Date: Mon, 04 Aug 2025 14:08:23 +0000
Message-ID: <430941.patch.fc19ef859691@nixpkgs.nixlore.dev>
In-Reply-To: <430941@nixpkgs.nixlore.dev>
References: <430941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430941/commits/fc19ef859691f93e87589383a6420f638833e22f
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcaddy support a syntax like --with path1=path2@ver. withPlugins prevously almost supported it. It only failed during checking. This fix makes it pass the check.

Shell variable quoting also has been simplified.
---
 pkgs/by-name/ca/caddy/plugins.nix | 33 +++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index e46a98167eae..f8414f79c289 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -87,16 +87,33 @@ caddy.overrideAttrs (
     installCheckPhase = ''
       runHook preInstallCheck
 
-      ${toShellVar "notfound" pluginsSorted}
+      ${toShellVar "notfound" (
+        map (
+          plugin:
+          let
+            result = lib.match "([^=]*)(=[^@]*)?@(.*)" plugin;
+            replacement = lib.elemAt result 1;
+          in
+          "${
+            if replacement == null then lib.head result else lib.substring 1 (-1) replacement
+          }@${lib.last result}"
+        ) pluginsSorted
+      )}
 
       while read kind module version; do
-        [[ "$kind" = "dep" ]] || continue
-        module="''${module}@''${version}"
-        for i in "''${!notfound[@]}"; do
-          if [[ ''${notfound[i]} = ''${module} ]]; then
-            unset 'notfound[i]'
-          fi
-        done
+        case $kind in
+        dep | '=>')
+          module=$module@$version
+          for i in "''${!notfound[@]}"; do
+            if [[ ''${notfound[i]} = "$module" ]]; then
+              unset 'notfound[i]'
+            fi
+          done
+          ;;
+        *)
+          continue
+          ;;
+        esac
       done < <($out/bin/caddy build-info)
 
       if (( ''${#notfound[@]} )); then
