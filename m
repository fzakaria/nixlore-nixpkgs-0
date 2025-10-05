From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/blackbox-exporter: add secret injection support
Date: Sun, 05 Oct 2025 13:39:31 +0000
Message-ID: <448852.patch.2c2965339cfe@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852/commits/2c2965339cfe60f73efb988744fb960c99cecd82
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix                           | 39 ++++++++++++++-----
 .../prometheus/exporters/blackbox.nix         | 32 +++++++++------
 2 files changed, 49 insertions(+), 22 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index c716e7f98a59..b0102e32829a 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -356,6 +356,18 @@ let
       {
         attr ? "_secret",
         loadCredential ? false,
+        secretsEnvGen ?
+          attr: secrets:
+          concatStringsSep "\n" (
+            imap1 (
+              index: name:
+              # We keep variable assignment and export separated to avoid masking the return code of the file access.
+              # With `set -e` this will now fail if a file doesn't exist.
+              ''
+                secret${toString index}=$(<'${secrets.${name}.${attr}}')
+                export secret${toString index}
+              '') (attrNames secrets)
+          ),
       }:
       set: output:
       let
@@ -394,16 +406,7 @@ let
           shopt -pq inherit_errexit && inherit_errexit_enabled=1
           shopt -s inherit_errexit
         ''
-        + concatStringsSep "\n" (
-          imap1 (
-            index: name:
-            # We keep variable assignment and export separated to avoid masking the return code of the file access.
-            # With `set -e` this will now fail if a file doesn't exist.
-            ''
-              secret${toString index}=$(<${credentialPath index name})
-              export secret${toString index}
-            '') (attrNames secrets)
-        )
+        + secretsEnvGen attr secrets
         + "\n"
         + "${pkgs.jq}/bin/jq >'${output}' "
         + escapeShellArg (
@@ -479,6 +482,22 @@ let
     */
     genJqSecretsReplacementSnippet = set: output: (genJqSecretsReplacement { } set output).script;
 
+    # Like genJqSecretsReplacementSnippet, but inserts dummy secrets values.
+    # This can be useful to validate configuration files at build-time.
+    # NOTE: This can result in non-valid configuration files if secrets with `quote = false` are used.
+    genJqSecretsReplacementSnippetDummy =
+      set: output:
+      (genJqSecretsReplacement {
+        secretsEnvGen =
+          _attr: secrets:
+          concatStringsSep "\n" (
+            imap1 (index: name: ''
+              secret${toString index}=${if secrets.${name}.quote then "\"DUMMY\"" else "DUMMY"}
+              export secret${toString index}
+            '') (attrNames secrets)
+          );
+      } set output).script;
+
     /*
       Remove packages of packagesToRemove from packages, based on their names.
       Relies on package names and has quadratic complexity so use with caution!
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
index 50d55b6374de..9a3b6ddcda0a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  utils,
   options,
   config,
   pkgs,
@@ -9,15 +10,14 @@
 let
   cfg = config.services.prometheus.exporters.blackbox;
   settingsFormat = pkgs.formats.yaml { };
-
-  configFile =
+  dummyConfigFile =
     pkgs.runCommand "checked-blackbox-exporter.conf"
       {
         preferLocalBuild = true;
         nativeBuildInputs = [ pkgs.buildPackages.prometheus-blackbox-exporter ];
       }
       ''
-        ln -s ${settingsFormat.generate "blackbox-exporter-unchecked.conf" cfg.settings} $out
+        ${utils.genJqSecretsReplacementSnippetDummy cfg.settings "${placeholder "out"}"}
         blackbox_exporter --config.check --config.file $out
       '';
 in
@@ -51,14 +51,22 @@ in
     };
   };
 
-  serviceOpts.serviceConfig = {
-    AmbientCapabilities = [ "CAP_NET_RAW" ]; # for ping probes
-    ExecStart = ''
-      ${lib.getExe pkgs.prometheus-blackbox-exporter} \
-        --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-        --config.file ${configFile} \
-        ${lib.concatStringsSep " \\\n  " cfg.extraFlags}
-    '';
-    ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+  serviceOpts = {
+    preStart = utils.genJqSecretsReplacementSnippet cfg.settings "/run/prometheus-blackbox-exporter/blackbox-exporter.conf";
+
+    # just add it somewhere to it actually get build and the configuration gets validated at build time
+    restartTriggers = [ dummyConfigFile ];
+
+    serviceConfig = {
+      AmbientCapabilities = [ "CAP_NET_RAW" ]; # for ping probes
+      ExecStart = ''
+        ${lib.getExe pkgs.prometheus-blackbox-exporter} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --config.file /run/prometheus-blackbox-exporter/blackbox-exporter.conf \
+          ${lib.concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+      RuntimeDirectory = "prometheus-blackbox-exporter";
+    };
   };
 }
