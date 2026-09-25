From: "Felix Becker" <felix+git@becker.koeln>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: run paperless-manage through systemd-run
Date: Fri, 25 Sep 2026 13:07:04 +0000
Message-ID: <566842.patch.a769b8c47358@nixpkgs.nixlore.dev>
In-Reply-To: <566842@nixpkgs.nixlore.dev>
References: <566842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566842/commits/a769b8c47358890c43a74e937ee5c220195bf2d3
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.paperless.environmentFile is a systemd EnvironmentFile and the
services load it as one, but the paperless-manage wrapper sourced it
with bash. The parsers disagree on quoting: an unquoted JSON value like
PAPERLESS_SOCIALACCOUNT_PROVIDERS={"openid_connect": ...} is valid for
systemd, while bash strips its quotes (or, with whitespace, does not
export it at all), so management commands failed with a JSONDecodeError
or silently ran with a different configuration than the services.

Run manage.py through systemd-run with the same EnvironmentFile= list
and static environment as the services instead, like other modules do.
The exporter runs as the paperless user and cannot start transient
units, so it now gets its environment from systemd directly and calls
paperless without the wrapper.

Extend the NixOS test with an unquoted JSON value in environmentFile
that paperless-manage has to see.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/paperless.nix | 52 ++++++++++++++---------
 nixos/tests/paperless.nix                 | 18 +++++++-
 2 files changed, 49 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index db2406603c39..566714ef435d 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -57,25 +57,33 @@ let
       toString s
   ) cfg.settings);
 
+  # Run manage.py through systemd, so that `environmentFile` is parsed by
+  # systemd's EnvironmentFile= parser, exactly as for the services. Sourcing it
+  # from bash instead diverges on quoting, e.g. unquoted JSON values such as
+  # PAPERLESS_SOCIALACCOUNT_PROVIDERS={"openid_connect": ...} lose their quotes.
   manage = pkgs.writeShellScriptBin "paperless-manage" ''
-    set -o allexport # Export the following env vars
-    ${lib.toShellVars env}
-    ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
-    if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && -e '${secretKeyFile}' ]]; then
-      source '${secretKeyFile}'
-    fi
-
-    cd '${cfg.dataDir}'
-    sudo=exec
-    if [[ "$USER" != ${cfg.user} ]]; then
+    exec ${lib.getExe' config.systemd.package "systemd-run"} \
+      --quiet --collect --wait --pipe --pty \
+      --service-type=exec \
+      --slice=system-paperless.slice \
+      --working-directory=${lib.escapeShellArg cfg.dataDir} \
+      -p User=${lib.escapeShellArg cfg.user} \
+      -p EnvironmentFile=-${lib.escapeShellArg secretKeyFile} \
       ${
-        if config.security.sudo.enable then
-          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
-        else
-          ">&2 echo 'Aborting, paperless-manage must be run as user `${cfg.user}`!'; exit 2"
-      }
-    fi
-    $sudo ${lib.getExe cfg.package} "$@"
+        lib.optionalString (
+          cfg.environmentFile != null
+        ) "-p EnvironmentFile=${lib.escapeShellArg cfg.environmentFile}"
+      } \
+      ${
+        # Same merge as for NixOS services (systemd-lib: globalEnvironment // environment),
+        # so the CLI also gets e.g. LOCALE_ARCHIVE and TZDIR.
+        lib.concatStringsSep " " (
+          lib.mapAttrsToList (name: value: "-E ${lib.escapeShellArg "${name}=${value}"}") (
+            lib.filterAttrs (_: v: v != null) (config.systemd.globalEnvironment // env)
+          )
+        )
+      } \
+      ${lib.getExe cfg.package} "$@"
   '';
 
   defaultServiceConfig = {
@@ -724,7 +732,14 @@ in
           serviceConfig = {
             User = cfg.user;
             WorkingDirectory = cfg.dataDir;
+            # Like the other services, and unlike paperless-manage (which needs
+            # root to start a transient unit), the exporter gets its
+            # environment from systemd directly.
+            EnvironmentFile = defaultServiceConfig.EnvironmentFile;
           };
+          environment = env;
+          requires = [ "paperless-secret-key.service" ];
+          after = [ "paperless-secret-key.service" ];
           unitConfig =
             let
               services = [
@@ -743,9 +758,8 @@ in
               OnSuccess = services;
             };
           enableStrictShellChecks = true;
-          path = [ manage ];
           script = ''
-            paperless-manage document_exporter ${cfg.exporter.directory} ${
+            ${lib.getExe cfg.package} document_exporter ${cfg.exporter.directory} ${
               lib.cli.toCommandLineShellGNU { } cfg.exporter.settings
             }
           '';
diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index d9691fd2cb43..0aa19d514a23 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -24,6 +24,11 @@
                 configureNginx = true;
                 domain = "localhost";
                 passwordFile = builtins.toFile "password" "admin";
+                # Unquoted JSON is valid systemd EnvironmentFile syntax, but not
+                # valid shell: paperless-manage must parse it like the services.
+                environmentFile = builtins.toFile "paperless-env" ''
+                  PAPERLESS_SOCIALACCOUNT_PROVIDERS={"openid_connect": {"APPS": []}}
+                '';
 
                 exporter = {
                   enable = true;
@@ -71,6 +76,15 @@
       with subtest("Task-queue gets ready"):
         node.wait_for_unit("paperless-task-queue.service")
 
+      with subtest("paperless-manage sees the same environment as the services"):
+        node.succeed("paperless-manage check")
+        node.succeed(
+          "echo 'from django.conf import settings; "
+          "assert settings.SOCIALACCOUNT_PROVIDERS == {\"openid_connect\": {\"APPS\": []}}' "
+          "| paperless-manage shell"
+        )
+        node.fail("paperless-manage shell -c 'raise SystemExit(3)'")
+
       with subtest("Add a png document via the web interface"):
         node.succeed(
           "convert -size 400x40 xc:white -font 'DejaVu-Sans' -pointsize 20 -fill black "
@@ -119,9 +133,9 @@
           assert "1 timers listed." in timers, "incorrect number of timers"
 
           # Double check that our attrset option override works as expected
-          cmdline = node.succeed("grep 'paperless-manage' $(systemctl cat paperless-exporter | grep ExecStart | cut -f 2 -d=)")
+          cmdline = node.succeed("grep 'document_exporter' $(systemctl cat paperless-exporter | grep ExecStart | cut -f 2 -d=)")
           print(f"Exporter command line {cmdline!r}")
-          assert cmdline.strip() == "paperless-manage document_exporter /var/lib/paperless/export --compare-checksums --delete --no-progress-bar --no-thumbnail", "Unexpected exporter command line"
+          assert cmdline.strip().endswith("/bin/paperless-ngx document_exporter /var/lib/paperless/export --compare-checksums --delete --no-progress-bar --no-thumbnail"), "Unexpected exporter command line"
 
     test_paperless(simple)
     simple.send_monitor_command("quit")
