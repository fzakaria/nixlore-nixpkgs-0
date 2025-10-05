From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/blackbox-exporter: migrate to rfc42
Date: Sun, 05 Oct 2025 13:39:30 +0000
Message-ID: <448852.patch.9998d464daab@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852/commits/9998d464daab1c2fdd8f0ebcd0502dd2305c1431
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/blackbox.nix         | 95 ++++++++-----------
 nixos/tests/prometheus-exporters.nix          | 16 ++--
 2 files changed, 44 insertions(+), 67 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
index 55847902aa05..50d55b6374de 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
@@ -1,85 +1,64 @@
 {
-  config,
   lib,
-  pkgs,
   options,
+  config,
+  pkgs,
   ...
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.blackbox";
   cfg = config.services.prometheus.exporters.blackbox;
-  inherit (lib)
-    mkOption
-    types
-    concatStringsSep
-    escapeShellArg
-    ;
+  settingsFormat = pkgs.formats.yaml { };
 
-  # This ensures that we can deal with string paths, path types and
-  # store-path strings with context.
-  coerceConfigFile =
-    file:
-    if (builtins.isPath file) || (lib.isStorePath file) then
-      file
-    else
-      (lib.warn ''
-        ${logPrefix}: configuration file "${file}" is being copied to the nix-store.
-        If you would like to avoid that, please set enableConfigCheck to false.
-      '' (builtins.toFile (builtins.baseNameOf file) (builtins.readFile file)));
-  checkConfigLocation =
-    file:
-    if lib.hasPrefix "/tmp/" file then
-      throw "${logPrefix}: configuration file must not reside within /tmp - it won't be visible to the systemd service."
-    else
-      file;
-  checkConfig =
-    file:
+  configFile =
     pkgs.runCommand "checked-blackbox-exporter.conf"
       {
         preferLocalBuild = true;
         nativeBuildInputs = [ pkgs.buildPackages.prometheus-blackbox-exporter ];
       }
       ''
-        ln -s ${coerceConfigFile file} $out
+        ln -s ${settingsFormat.generate "blackbox-exporter-unchecked.conf" cfg.settings} $out
         blackbox_exporter --config.check --config.file $out
       '';
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "configFile" ] ''
+      Use services.prometheus.exporters.blackbox.settings instead.
+    '')
+    (lib.mkRemovedOptionModule [ "enableConfigCheck" ] ''
+      The configuration file is now always checked.
+    '')
+    {
+      options.warnings = options.warnings;
+      options.assertions = options.assertions;
+    }
+  ];
+
   port = 9115;
   extraOpts = {
-    configFile = mkOption {
-      type = types.path;
-      description = ''
-        Path to configuration file.
-      '';
-    };
-    enableConfigCheck = mkOption {
-      type = types.bool;
-      default = true;
+    settings = lib.mkOption {
+      inherit (settingsFormat) type;
+      default = { };
       description = ''
-        Whether to run a correctness check for the configuration file. This depends
-        on the configuration file residing in the nix-store. Paths passed as string will
-        be copied to the store.
+        Structured configuration that is being written into blackbox' configFile option.
+
+        See <https://github.com/prometheus/blackbox_exporter/blob/master/CONFIGURATION.md> for upstream documentation.
+
+        Secrets can be passed using the corresponding `file`-options. (ex. username -> username_file)
+        See the upstream documentation for available `file`-options.
       '';
     };
   };
 
-  serviceOpts =
-    let
-      adjustedConfigFile =
-        if cfg.enableConfigCheck then checkConfig cfg.configFile else checkConfigLocation cfg.configFile;
-    in
-    {
-      serviceConfig = {
-        AmbientCapabilities = [ "CAP_NET_RAW" ]; # for ping probes
-        ExecStart = ''
-          ${pkgs.prometheus-blackbox-exporter}/bin/blackbox_exporter \
-            --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-            --config.file ${escapeShellArg adjustedConfigFile} \
-            ${concatStringsSep " \\\n  " cfg.extraFlags}
-        '';
-        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-      };
-    };
+  serviceOpts.serviceConfig = {
+    AmbientCapabilities = [ "CAP_NET_RAW" ]; # for ping probes
+    ExecStart = ''
+      ${lib.getExe pkgs.prometheus-blackbox-exporter} \
+        --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+        --config.file ${configFile} \
+        ${lib.concatStringsSep " \\\n  " cfg.extraFlags}
+    '';
+    ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+  };
 }
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 6383f1b54cfd..0b594a34ddf7 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -166,18 +166,16 @@ let
       };
 
     blackbox =
-      { pkgs, ... }:
+      { ... }:
       {
         exporterConfig = {
           enable = true;
-          configFile = pkgs.writeText "config.yml" (
-            builtins.toJSON {
-              modules.icmp_v6 = {
-                prober = "icmp";
-                icmp.preferred_ip_protocol = "ip6";
-              };
-            }
-          );
+          settings = {
+            modules.icmp_v6 = {
+              prober = "icmp";
+              icmp.preferred_ip_protocol = "ip6";
+            };
+          };
         };
         exporterTest = ''
           wait_for_unit("prometheus-blackbox-exporter.service")
