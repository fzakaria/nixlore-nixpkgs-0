From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus.exporters.nvidia-gpu: allow customization of exec
Date: Thu, 08 Oct 2026 16:52:57 +0000
Message-ID: <571798.patch.f0f819072ec0@nixpkgs.nixlore.dev>
In-Reply-To: <571798@nixpkgs.nixlore.dev>
References: <571798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571798/commits/f0f819072ec06c26e0d5084f6710e428bc7cc369
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/nvidia-gpu.nix       | 72 ++++++++++++++++---
 1 file changed, 63 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
index ad70f3e90ccd..12537816ef07 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
@@ -2,27 +2,81 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
 let
   cfg = config.services.prometheus.exporters.nvidia-gpu;
   inherit (lib)
+    cli
     concatStringsSep
+    filterAttrs
+    mkOption
+    mkPackageOption
+    types
     ;
 in
 {
   port = 9835;
-  serviceOpts = {
-    serviceConfig = {
-      ExecStart = ''
-        ${pkgs.prometheus-nvidia-gpu-exporter}/bin/nvidia_gpu_exporter \
-          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
-          --nvidia-smi-command ${config.hardware.nvidia.package.bin}/bin/nvidia-smi \
-          ${concatStringsSep " " cfg.extraFlags}
-      '';
-      PrivateDevices = false;
+  extraOpts = {
+    package = mkPackageOption pkgs "prometheus-nvidia-gpu-exporter" { };
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (
+          types.oneOf [
+            types.bool
+            types.str
+            (types.listOf types.str)
+          ]
+        );
+        options = {
+          "collect.backend" = mkOption {
+            type = types.enum [
+              "exec"
+              "nvml"
+              "demo"
+            ];
+            default = "exec";
+            description = "How to collect GPU metrics.";
+          };
+          "nvidia-smi-command" = mkOption {
+            type = types.str;
+            default = "${config.hardware.nvidia.package.bin}/bin/nvidia-smi";
+            defaultText = lib.literalExpression ''
+              "''${config.hardware.nvidia.package.bin}/bin/nvidia-smi"
+            '';
+            description = "Path or command to be used for the nvidia-smi executable.";
+          };
+          "web.listen-address" = mkOption {
+            type = types.str;
+            default = "${cfg.listenAddress}:${toString cfg.port}";
+            defaultText = lib.literalExpression ''
+              "''${config.services.prometheus.exporters.nvidia-gpu.listenAddress}:''${toString config.services.prometheus.exporters.nvidia-gpu.port}"
+            '';
+            description = "Addresses on which to expose metrics and web interface.";
+          };
+        };
+      };
+      description = "Command line flags from the --help text of the exporter.";
     };
+  };
+  serviceOpts = {
+    serviceConfig =
+      let
+        settings = filterAttrs (
+          # specifying nvidia-smi-command when collect.backend isn't 'exec' errors
+          n: v: if n == "nvidia-smi-command" && cfg.settings."collect.backend" != "exec" then false else true
+        ) cfg.settings;
+      in
+      {
+        ExecStart = ''
+          ${lib.getExe cfg.package} \
+            ${utils.escapeSystemdExecArgs (cli.toCommandLineGNU { explicitBool = false; } settings)} \
+            ${concatStringsSep " " cfg.extraFlags}
+        '';
+        PrivateDevices = false;
+      };
     wantedBy = [ "multi-user.target" ];
   };
 }
