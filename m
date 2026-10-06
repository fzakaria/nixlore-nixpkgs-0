From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/paperless: use runuser for the paperless-manage script
Date: Tue, 06 Oct 2026 00:27:11 +0000
Message-ID: <570679.patch.40abf336ba85@nixpkgs.nixlore.dev>
In-Reply-To: <570679@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679/commits/40abf336ba85483230e184370425ea30da4702c0
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runuser is a bring your own root alternative to `sudo` which allows easily setting supplemental groups, and removes the automatic dependency on an SUID binary. This implementation was largely copied from the `netbox-manage` script.
---
 doc/release-notes/rl-2611.section.md      |  2 ++
 nixos/modules/services/misc/paperless.nix | 43 +++++++++++++++--------
 2 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 910f5ced0e78..82e29d662211 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -52,6 +52,8 @@
 
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
+- `paperless-manage` now uses `runuser` instead of automatically calling `sudo` to set user/group before running. Invoke the script with `sudo paperless-manage` or an equivalent elevation tool of your choice
+
 - `hyperfine` has been updated from 1.21.0 to 2.0.0, which contains several breaking changes:
   - Benchmarked commands are now executed directly instead of through an intermediate shell. Pass `-S`/`--shell=default` to restore the previous behavior.
   - The `--export-json` format has changed (schema version 2); tools consuming the exported JSON must be updated.
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 3d1b4b228a01..bc5c77ec284b 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -58,26 +58,39 @@ let
       toString s
   ) cfg.settings);
 
-  manage = pkgs.writeShellScriptBin "paperless-manage" ''
+  loadEnv = pkgs.writeShellScriptBin "paperless-manage-load-env" ''
     set -o allexport # Export the following env vars
     ${lib.toShellVars env}
     ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
     if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && -e '${secretKeyFile}' ]]; then
       source '${secretKeyFile}'
     fi
-
+    set +o allexport
     cd '${cfg.dataDir}'
-    sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
-      ${
-        if config.security.sudo.enable then
-          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
-        else
-          ">&2 echo 'Aborting, paperless-manage must be run as user `${cfg.user}`!'; exit 2"
-      }
-    fi
-    $sudo ${lib.getExe cfg.package} "$@"
+    ${lib.getExe cfg.package} "$@"
   '';
+  paperlessManageScript = (
+    pkgs.writeShellScriptBin "paperless-manage" ''
+      # Switch user and run script
+      case "$(whoami)" in
+        "root")
+          ${lib.getExe' pkgs.util-linux "runuser"} ${
+            lib.cli.toCommandLineShellGNU { } {
+              preserve-environment = true;
+              user = cfg.user;
+              group = cfg.group;
+              supp-group = if enableRedis then redisServer.group else null;
+            }
+          } -- ${lib.getExe loadEnv} "$@";;
+        "${cfg.user}")
+          ${lib.getExe loadEnv} "$@"  ;;
+        *)
+          echo "Aborting, paperless-manage must be run as 'root' or user '${cfg.user}'!" >&2
+          echo "You may wish to rerun this with 'sudo'  " >&2
+          exit 2
+      esac
+    ''
+  );
 
   defaultServiceConfig = {
     Slice = "system-paperless.slice";
@@ -450,8 +463,8 @@ in
           }
         ];
 
-        services.paperless.manage = manage;
-        environment.systemPackages = [ manage ];
+        services.paperless.manage = paperlessManageScript;
+        environment.systemPackages = [ paperlessManageScript ];
 
         services.nginx = lib.mkIf cfg.configureNginx {
           enable = true;
@@ -765,7 +778,7 @@ in
               OnSuccess = services;
             };
           enableStrictShellChecks = true;
-          path = [ manage ];
+          path = [ paperlessManageScript ];
           script = ''
             paperless-manage document_exporter ${cfg.exporter.directory} ${
               lib.cli.toCommandLineShellGNU { } cfg.exporter.settings
