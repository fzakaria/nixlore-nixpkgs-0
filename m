From: =?utf-8?q?Cl=C3=A9ment_Songis?= <5clemans585@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/jellyfin: add plugins option
Date: Wed, 12 Aug 2026 16:41:44 +0000
Message-ID: <551938.patch.8c6ae23ff51d@nixpkgs.nixlore.dev>
In-Reply-To: <551938@nixpkgs.nixlore.dev>
References: <551938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551938/commits/8c6ae23ff51dc267657fc71cbe4c1af8bcaab7da
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin has had no declarative plugin story: the module offered nothing,
and the dashboard's catalogue writes into the data directory, so an install
survives only as mutable state.

Plugin directories are reproduced under dataDir/plugins before the service
starts. The assemblies are symlinked to the store, but meta.json is copied
writable: Jellyfin rewrites it while instantiating a plugin, and on a
read-only path the exception aborts startup instead of merely skipping the
plugin.

Directories created here are tagged, so one dropped from the configuration
is removed on the next start while a plugin installed from the catalogue is
left alone.

The test loads every packaged plugin and asserts on the server log, since
Jellyfin skips a plugin it cannot use without failing to start.
---
 nixos/modules/services/misc/jellyfin.nix | 130 ++++++++++++++++-------
 nixos/tests/jellyfin.nix                 |  76 +++++++++++++
 2 files changed, 169 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7a6c5dae8536..af1576b2e6d9 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -7,6 +7,7 @@
 
 let
   inherit (lib)
+    mkMerge
     mkIf
     mkDefault
     getExe
@@ -26,7 +27,9 @@ let
     bool
     enum
     ints
+    listOf
     nullOr
+    package
     path
     str
     submodule
@@ -95,6 +98,30 @@ in
 
       package = mkPackageOption pkgs "jellyfin" { };
 
+      plugins = mkOption {
+        type = listOf package;
+        default = [ ];
+        example = literalExpression "[ pkgs.jellyfin-plugin-dlna ]";
+        description = ''
+          Plugins to make available to Jellyfin.
+
+          Each package provides one or more plugin directories under
+          `lib/jellyfin/plugins/`, which are reproduced under
+          {option}`services.jellyfin.dataDir`/plugins before the service starts.
+
+          Plugins installed from Jellyfin's own catalogue live in the same
+          directory and are left untouched, but a plugin listed here takes over
+          its directory name: install a given plugin one way or the other, not
+          both.
+
+          ::: {.note}
+          Updating or removing such a plugin from the dashboard does not work,
+          since its assemblies are read-only store paths. Bump the package
+          instead.
+          :::
+        '';
+      };
+
       user = mkOption {
         type = str;
         default = "jellyfin";
@@ -389,46 +416,75 @@ in
         wants = [ "network-online.target" ];
         wantedBy = [ "multi-user.target" ];
 
-        preStart = mkIf cfg.hardwareAcceleration.enable (
-          ''
-            configDir=${escapeShellArg cfg.configDir}
-            encodingXml="$configDir/encoding.xml"
-          ''
-          + (
-            if cfg.forceEncodingConfig then
-              ''
-                if [[ -e $encodingXml ]]; then
-                  # this intentionally removes trailing newlines
-                  currentText="$(<"$encodingXml")"
-                  configuredText="$(<${encodingXmlFile})"
-                  if [[ $currentText == "$configuredText" ]]; then
-                    # don't need to do anything
-                    exit 0
-                  else
-                    encodingXmlBackup="$configDir/encoding.xml.backup-$(date -u +"%FT%H_%M_%SZ")"
-                    mv --update=none-fail -T "$encodingXml" "$encodingXmlBackup"
-                  fi
-                fi
-                cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
-                chmod u+w "$encodingXml"
-              ''
-            else
-              ''
-                if [[ -e $encodingXml ]]; then
-                  # this intentionally removes trailing newlines
-                  currentText="$(<"$encodingXml")"
-                  configuredText="$(<${encodingXmlFile})"
-                  if [[ $currentText != "$configuredText" ]]; then
-                    echo "WARN: $encodingXml already exists and is different from the configured settings. transcoding options NOT applied." >&2
-                    echo "WARN: Set config.services.jellyfin.forceEncodingConfig = true to override." >&2
+        preStart = mkMerge [
+          (mkIf (cfg.plugins != [ ]) ''
+            pluginsDir=${escapeShellArg "${cfg.dataDir}/plugins"}
+            mkdir -p "$pluginsDir"
+
+            # The marker distinguishes our directories from the ones the
+            # dashboard's own installer creates, which must survive.
+            find "$pluginsDir" -mindepth 2 -maxdepth 2 -name .nix-jellyfin-plugin \
+              -printf '%h\0' | xargs -0 -r rm -rf
+
+            for source in ${
+              lib.escapeShellArgs (map (plugin: "${plugin}/lib/jellyfin/plugins") cfg.plugins)
+            }; do
+              for plugin in "$source"/*; do
+                target="$pluginsDir/$(basename "$plugin")"
+                mkdir -p "$target"
+                touch "$target/.nix-jellyfin-plugin"
+
+                find "$plugin" -maxdepth 1 -name '*.dll' \
+                  -exec ln -sf -t "$target" {} +
+
+                # Not a symlink: Jellyfin rewrites meta.json while
+                # instantiating the plugin, and a read-only one aborts startup.
+                install -m 0644 "$plugin/meta.json" "$target/meta.json"
+              done
+            done
+          '')
+
+          (mkIf cfg.hardwareAcceleration.enable (
+            ''
+              configDir=${escapeShellArg cfg.configDir}
+              encodingXml="$configDir/encoding.xml"
+            ''
+            + (
+              if cfg.forceEncodingConfig then
+                ''
+                  if [[ -e $encodingXml ]]; then
+                    # this intentionally removes trailing newlines
+                    currentText="$(<"$encodingXml")"
+                    configuredText="$(<${encodingXmlFile})"
+                    if [[ $currentText == "$configuredText" ]]; then
+                      # don't need to do anything
+                      exit 0
+                    else
+                      encodingXmlBackup="$configDir/encoding.xml.backup-$(date -u +"%FT%H_%M_%SZ")"
+                      mv --update=none-fail -T "$encodingXml" "$encodingXmlBackup"
+                    fi
                   fi
-                else
                   cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
                   chmod u+w "$encodingXml"
-                fi
-              ''
-          )
-        );
+                ''
+              else
+                ''
+                  if [[ -e $encodingXml ]]; then
+                    # this intentionally removes trailing newlines
+                    currentText="$(<"$encodingXml")"
+                    configuredText="$(<${encodingXmlFile})"
+                    if [[ $currentText != "$configuredText" ]]; then
+                      echo "WARN: $encodingXml already exists and is different from the configured settings. transcoding options NOT applied." >&2
+                      echo "WARN: Set config.services.jellyfin.forceEncodingConfig = true to override." >&2
+                    fi
+                  else
+                    cp --update=none-fail -T ${encodingXmlFile} "$encodingXml"
+                    chmod u+w "$encodingXml"
+                  fi
+                ''
+            )
+          ))
+        ];
 
         # This is mostly follows: https://github.com/jellyfin/jellyfin/blob/master/fedora/jellyfin.service
         # Upstream also disable some hardenings when running in LXC, we do the same with the isContainer option
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 7463b920727e..d3ce6c0b0e85 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -48,6 +48,22 @@
       virtualisation.diskSize = 3 * 1024;
     };
 
+    machineWithPlugins = {
+      services.jellyfin = {
+        enable = true;
+        plugins = with pkgs; [
+          jellyfin-plugin-dlna
+          jellyfin-plugin-ldapauth
+          jellyfin-plugin-opensubtitles
+          jellyfin-plugin-reports
+          jellyfin-plugin-trakt
+          jellyfin-plugin-tvdb
+          jellyfin-plugin-webhook
+        ];
+      };
+      virtualisation.diskSize = 3 * 1024;
+    };
+
     machineWithForceConfig = {
       services.jellyfin = {
         enable = true;
@@ -100,6 +116,66 @@
           # Check device access
           machineWithTranscoding.succeed("systemctl show jellyfin.service --property=DeviceAllow | grep '/dev/dri/renderD128 rw'")
 
+      with subtest("Declaratively installed plugins are loaded"):
+          wait_for_jellyfin(machineWithPlugins)
+
+          # Jellyfin rewrites meta.json while instantiating a plugin, so a
+          # read-only one aborts startup instead of skipping the plugin.
+          machineWithPlugins.succeed(
+              "test -L /var/lib/jellyfin/plugins/DLNA_11.0.0.0/Jellyfin.Plugin.Dlna.dll"
+          )
+          machineWithPlugins.succeed(
+              "test -f /var/lib/jellyfin/plugins/DLNA_11.0.0.0/meta.json "
+              "-a ! -L /var/lib/jellyfin/plugins/DLNA_11.0.0.0/meta.json"
+          )
+          machineWithPlugins.succeed(
+              "test -w /var/lib/jellyfin/plugins/DLNA_11.0.0.0/meta.json"
+          )
+
+          # A plugin Jellyfin cannot use is skipped without failing startup,
+          # so only the log distinguishes loaded from silently ignored. These
+          # are the names the plugin classes report, which upstream lets
+          # diverge from the manifest: ldapauth ships as
+          # "LDAP Authentication_23.0.0.0" but calls itself "LDAP-Auth".
+          for plugin in [
+              "DLNA 11.0.0.0",
+              "LDAP-Auth 23.0.0.0",
+              "Open Subtitles 24.0.0.0",
+              "Reports 18.0.0.0",
+              "Trakt 30.0.0.0",
+              "TheTVDB 22.0.0.0",
+              "Webhook 21.0.0.0",
+          ]:
+              machineWithPlugins.wait_until_succeeds(
+                  f"journalctl --unit jellyfin --grep 'Loaded plugin: {plugin}'"
+              )
+
+          machineWithPlugins.succeed(
+              "test -L '/var/lib/jellyfin/plugins/Open Subtitles_24.0.0.0"
+              "/Jellyfin.Plugin.OpenSubtitles.dll'"
+          )
+
+          # A plugin dropped from the configuration has to be cleaned up,
+          # while one installed from Jellyfin's catalogue must survive. Both
+          # fixtures are created as the service user, like the real thing.
+          machineWithPlugins.succeed("systemctl stop jellyfin.service")
+          machineWithPlugins.succeed(
+              "runuser -u jellyfin -- mkdir -p /var/lib/jellyfin/plugins/Stale_1.0.0.0 "
+              "&& runuser -u jellyfin -- touch "
+              "/var/lib/jellyfin/plugins/Stale_1.0.0.0/.nix-jellyfin-plugin"
+          )
+          machineWithPlugins.succeed(
+              "runuser -u jellyfin -- mkdir -p /var/lib/jellyfin/plugins/FromCatalogue_1.0.0.0"
+          )
+          machineWithPlugins.succeed("systemctl start jellyfin.service")
+          wait_for_jellyfin(machineWithPlugins)
+
+          machineWithPlugins.succeed("test ! -e /var/lib/jellyfin/plugins/Stale_1.0.0.0")
+          machineWithPlugins.succeed("test -d /var/lib/jellyfin/plugins/FromCatalogue_1.0.0.0")
+          machineWithPlugins.succeed(
+              "test -L /var/lib/jellyfin/plugins/DLNA_11.0.0.0/Jellyfin.Plugin.Dlna.dll"
+          )
+
       # Test forceEncodingConfig backup functionality
       with subtest("Force encoding config creates backup"):
           wait_for_jellyfin(machineWithForceConfig)
