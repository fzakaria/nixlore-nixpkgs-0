From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] litellm: move the configuration options to a generic module
Date: Fri, 23 Oct 2026 14:13:18 +0000
Message-ID: <577887.patch.a3c143be4c12@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/a3c143be4c12597b8e5df9cb142c9a97c48df4f5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`settings` and the code that writes `config.yaml` from it do not depend on
NixOS. They move to a module in `modules/generic/pkgs/by-name/li/litellm`,
which `pkgs.litellm.configFiles` exposes through `pkgs.configFiles`. A system
that does not use NixOS builds the same file with
`(pkgs.litellm.configFiles.eval { settings = ...; }).portable.directory`.
`pkgs.litellm.configModule` exposes the module itself, to use it in a
different `pkgs.configFiles` call.

The NixOS module imports `config-files.nix` by path, and puts the module next
to the options that only NixOS has, so every option keeps its path. It gains
the `services.litellm.portable.files` and
`services.litellm.portable.directory` options. The import does not evaluate
the package, and the documentation of the options builds in the sandbox.

The system that NixOS builds does not change.

Assisted-by: Claude:claude-opus-5-5
---
 .../pkgs/by-name/li/litellm/config-files.nix  |   6 +
 .../pkgs/by-name/li/litellm/config-module.nix |  72 +++++
 nixos/modules/services/misc/litellm.nix       | 252 ++++++++----------
 pkgs/by-name/li/litellm/package.nix           |  19 +-
 4 files changed, 203 insertions(+), 146 deletions(-)
 create mode 100644 modules/generic/pkgs/by-name/li/litellm/config-files.nix
 create mode 100644 modules/generic/pkgs/by-name/li/litellm/config-module.nix

diff --git a/modules/generic/pkgs/by-name/li/litellm/config-files.nix b/modules/generic/pkgs/by-name/li/litellm/config-files.nix
new file mode 100644
index 000000000000..e9e1f3c90dd2
--- /dev/null
+++ b/modules/generic/pkgs/by-name/li/litellm/config-files.nix
@@ -0,0 +1,6 @@
+# The inputs of `pkgs.configFiles`. `nixos/modules/services/misc/litellm.nix`
+# imports this file by path.
+{
+  name = "litellm";
+  moduleFiles = [ ./config-module.nix ];
+}
diff --git a/modules/generic/pkgs/by-name/li/litellm/config-module.nix b/modules/generic/pkgs/by-name/li/litellm/config-module.nix
new file mode 100644
index 000000000000..8c23afd4a5cc
--- /dev/null
+++ b/modules/generic/pkgs/by-name/li/litellm/config-module.nix
@@ -0,0 +1,72 @@
+# Configuration of LiteLLM, as a module that maps the options to the file that
+# LiteLLM reads. `pkgs.litellm.configFiles` exposes it, so that a system that
+# does not use NixOS can also evaluate it. `pkgs.litellm.configModule` exposes
+# this file, to use it in a different `pkgs.configFiles` call.
+# Non-module dependencies. `pkgs.configFiles` gives them.
+{ formats }:
+
+{
+  config,
+  lib,
+  ...
+}:
+let
+  format = formats.yaml { };
+in
+{
+  options.settings = lib.mkOption {
+    type = lib.types.submodule {
+      freeformType = format.type;
+      options = {
+        model_list = lib.mkOption {
+          type = format.type;
+          description = ''
+            List of supported models on the server, with model-specific configs.
+          '';
+          default = [ ];
+        };
+        router_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Router settings
+          '';
+          default = { };
+        };
+
+        litellm_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Module settings
+          '';
+          default = { };
+        };
+
+        general_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Server settings
+          '';
+          default = { };
+        };
+
+        environment_variables = lib.mkOption {
+          type = format.type;
+          description = ''
+            Environment variables to pass to the Lite
+          '';
+          default = { };
+        };
+      };
+    };
+    default = { };
+    description = ''
+      Configuration for LiteLLM.
+      See <https://docs.litellm.ai/docs/proxy/configs> for more.
+    '';
+  };
+
+  config.portable.files."config.yaml" = {
+    inherit format;
+    value = config.settings;
+  };
+}
diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index c23b99e5ef71..12faf27c2e59 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -8,7 +8,6 @@ let
   inherit (lib) types;
 
   cfg = config.services.litellm;
-  settingsFormat = pkgs.formats.yaml { };
 
   tiktokenEncodings = {
     cl100k_base = {
@@ -41,123 +40,88 @@ let
   '';
 in
 {
-  options = {
-    services.litellm = {
-      enable = lib.mkEnableOption "LiteLLM server";
-      package = lib.mkPackageOption pkgs "litellm" { };
-
-      stateDir = lib.mkOption {
-        type = types.path;
-        default = "/var/lib/litellm";
-        example = "/home/foo";
-        description = "State directory of LiteLLM.";
-      };
-
-      host = lib.mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        example = "0.0.0.0";
-        description = ''
-          The host address which the LiteLLM server HTTP interface listens to.
-        '';
-      };
-
-      port = lib.mkOption {
-        type = types.port;
-        default = 8080;
-        example = 11111;
-        description = ''
-          Which port the LiteLLM server listens to.
-        '';
-      };
-
-      settings = lib.mkOption {
-        type = types.submodule {
-          freeformType = settingsFormat.type;
+  options.services.litellm = lib.mkOption {
+    default = { };
+    description = ''
+      LiteLLM, an LLM gateway.
+    '';
+
+    # The options that map the settings to the configuration file are next to
+    # the package, so that a system that does not use NixOS can use them too.
+    # The import by path does not evaluate the package, see `pkgs.configFiles`.
+    type = types.submoduleWith {
+      modules = [
+        (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/li/litellm/config-files.nix))
+        .module
+        {
           options = {
-            model_list = lib.mkOption {
-              type = settingsFormat.type;
+            enable = lib.mkEnableOption "LiteLLM server";
+            package = lib.mkPackageOption pkgs "litellm" { };
+
+            stateDir = lib.mkOption {
+              type = types.path;
+              default = "/var/lib/litellm";
+              example = "/home/foo";
+              description = "State directory of LiteLLM.";
+            };
+
+            host = lib.mkOption {
+              type = types.str;
+              default = "127.0.0.1";
+              example = "0.0.0.0";
               description = ''
-                List of supported models on the server, with model-specific configs.
+                The host address which the LiteLLM server HTTP interface listens to.
               '';
-              default = [ ];
             };
-            router_settings = lib.mkOption {
-              type = settingsFormat.type;
+
+            port = lib.mkOption {
+              type = types.port;
+              default = 8080;
+              example = 11111;
               description = ''
-                LiteLLM Router settings
+                Which port the LiteLLM server listens to.
               '';
-              default = { };
             };
 
-            litellm_settings = lib.mkOption {
-              type = settingsFormat.type;
+            environment = lib.mkOption {
+              type = types.attrsOf types.str;
+              default = {
+                SCARF_NO_ANALYTICS = "True";
+                DO_NOT_TRACK = "True";
+                ANONYMIZED_TELEMETRY = "False";
+              };
+              example = ''
+                {
+                  NO_DOCS="True";
+                }
+              '';
               description = ''
-                LiteLLM Module settings
+                Extra environment variables for LiteLLM.
               '';
-              default = { };
             };
 
-            general_settings = lib.mkOption {
-              type = settingsFormat.type;
+            environmentFile = lib.mkOption {
               description = ''
-                LiteLLM Server settings
+                Environment file to be passed to the systemd service.
+                Useful for passing secrets to the service to prevent them from being
+                world-readable in the Nix store.
               '';
-              default = { };
+              type = types.nullOr types.path;
+              default = null;
+              example = "/var/lib/secrets/liteLLMSecrets";
             };
 
-            environment_variables = lib.mkOption {
-              type = settingsFormat.type;
+            openFirewall = lib.mkOption {
+              type = types.bool;
+              default = false;
               description = ''
-                Environment variables to pass to the Lite
+                Whether to open the firewall for LiteLLM.
+                This adds `services.litellm.port` to `networking.firewall.allowedTCPPorts`.
               '';
-              default = { };
             };
           };
-        };
-        default = { };
-        description = ''
-          Configuration for LiteLLM.
-          See <https://docs.litellm.ai/docs/proxy/configs> for more.
-        '';
-      };
-
-      environment = lib.mkOption {
-        type = types.attrsOf types.str;
-        default = {
-          SCARF_NO_ANALYTICS = "True";
-          DO_NOT_TRACK = "True";
-          ANONYMIZED_TELEMETRY = "False";
-        };
-        example = ''
-          {
-            NO_DOCS="True";
-          }
-        '';
-        description = ''
-          Extra environment variables for LiteLLM.
-        '';
-      };
-
-      environmentFile = lib.mkOption {
-        description = ''
-          Environment file to be passed to the systemd service.
-          Useful for passing secrets to the service to prevent them from being
-          world-readable in the Nix store.
-        '';
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        example = "/var/lib/secrets/liteLLMSecrets";
-      };
-
-      openFirewall = lib.mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to open the firewall for LiteLLM.
-          This adds `services.litellm.port` to `networking.firewall.allowedTCPPorts`.
-        '';
-      };
+        }
+      ];
     };
   };
 
@@ -184,53 +148,51 @@ in
       }
       // cfg.environment;
 
-      serviceConfig =
-        let
-          configFile = settingsFormat.generate "config.yaml" cfg.settings;
-        in
-        {
-          ExecStartPre = [
-            # Seed tokenizer cache with fixed-output files so startup does not
-            # depend on outbound network access.
-            seedTiktokenCacheScript
-
-            # LiteLLM may rewrite/copy UI assets with read-only permissions
-            # during previous runs; normalize writability on each start.
-            "${pkgs.runtimeShell} -euc 'chmod -R u+rwX ${cfg.stateDir}/ui'"
-          ];
-          ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
-          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-          WorkingDirectory = cfg.stateDir;
-          StateDirectory = [
-            "litellm"
-            "litellm/ui"
-            "litellm/tiktoken-cache"
-          ];
-          RuntimeDirectory = "litellm";
-          RuntimeDirectoryMode = "0755";
-          PrivateTmp = true;
-          DynamicUser = true;
-          DevicePolicy = "closed";
-          LockPersonality = true;
-          PrivateUsers = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectControlGroups = true;
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          SystemCallArchitectures = "native";
-          UMask = "0077";
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-            "AF_UNIX"
-          ];
-          ProtectClock = true;
-          ProtectProc = "invisible";
-        };
+      serviceConfig = {
+        ExecStartPre = [
+          # Seed tokenizer cache with fixed-output files so startup does not
+          # depend on outbound network access.
+          seedTiktokenCacheScript
+
+          # LiteLLM may rewrite/copy UI assets with read-only permissions
+          # during previous runs; normalize writability on each start.
+          "${pkgs.runtimeShell} -euc 'chmod -R u+rwX ${cfg.stateDir}/ui'"
+        ];
+        ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${
+          cfg.portable.files."config.yaml".source
+        }";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = [
+          "litellm"
+          "litellm/ui"
+          "litellm/tiktoken-cache"
+        ];
+        RuntimeDirectory = "litellm";
+        RuntimeDirectoryMode = "0755";
+        PrivateTmp = true;
+        DynamicUser = true;
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        ProtectClock = true;
+        ProtectProc = "invisible";
+      };
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
index 2a4f10d0ffd0..6169406e93f0 100644
--- a/pkgs/by-name/li/litellm/package.nix
+++ b/pkgs/by-name/li/litellm/package.nix
@@ -1,4 +1,16 @@
-{ lib, python3Packages }:
+{
+  lib,
+  configFiles,
+  path,
+  python3Packages,
+}:
+
+let
+  # In `modules`, not in this directory, so that the sandbox that builds the
+  # option documentation contains it. See "Modules of a package" in the Nixpkgs
+  # manual.
+  genericModules = path + "/modules/generic/pkgs/by-name/li/litellm";
+in
 
 python3Packages.toPythonApplication (
   python3Packages.litellm.overridePythonAttrs (oldAttrs: {
@@ -11,5 +23,10 @@ python3Packages.toPythonApplication (
           "proxy-runtime"
         ] oldAttrs.optional-dependencies
       );
+
+    passthru = (oldAttrs.passthru or { }) // {
+      configFiles = configFiles (import (genericModules + "/config-files.nix"));
+      configModule = genericModules + "/config-module.nix";
+    };
   })
 )
