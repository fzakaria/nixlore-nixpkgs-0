From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rancher: add extraContainerdSettings option and fix list merging
Date: Fri, 27 Feb 2026 12:23:45 +0000
Message-ID: <494799.patch.fc07d135f433@nixpkgs.nixlore.dev>
In-Reply-To: <494799@nixpkgs.nixlore.dev>
References: <494799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494799/commits/fc07d135f4332b73bb3327f9784068c1c5ae8a69
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `extraContainerdSettings` option to k3s/rke2 modules that accepts
Nix attribute sets and generates TOML containerd config with the base
template automatically included. This is mutually exclusive with the
existing `containerdConfigTemplate` string option.

Also fix `warnings` and `assertions` lists from the base rancher module
being silently dropped by `lib.recursiveUpdate` in k3s.nix and rke2.nix.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 .../services/cluster/rancher/default.nix      | 40 +++++++++++++++++++
 .../modules/services/cluster/rancher/k3s.nix  |  4 +-
 .../modules/services/cluster/rancher/rke2.nix |  4 +-
 3 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index 3ed0f75d081e..bf18d49cee09 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -30,6 +30,7 @@ let
       staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
 
       manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml { };
+      containerdSettingsFormat = pkgs.formats.toml { };
       # Manifests need a valid suffix to be respected
       mkManifestTarget =
         name:
@@ -639,6 +640,27 @@ let
           '';
         };
 
+        extraContainerdSettings = lib.mkOption {
+          type = lib.types.nullOr containerdSettingsFormat.type;
+          default = null;
+          example = lib.literalExpression ''
+            {
+              plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom" = {
+                runtime_type = "io.containerd.runc.v2";
+              };
+              plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom".options = {
+                BinaryName = "/path/to/custom-container-runtime";
+              };
+            }
+          '';
+          description = ''
+            Extra structured settings for containerd, converted to TOML and placed at
+            `/var/lib/rancher/${name}/agent/etc/containerd/config.toml.tmpl`.
+            The base containerd config template is automatically included.
+            See the docs on [configuring containerd](https://docs.${name}.io/advanced#configuring-containerd).
+          '';
+        };
+
         images = lib.mkOption {
           type = with lib.types; listOf package;
           default = [ ];
@@ -829,6 +851,13 @@ let
             cfg.role == "agent" && !(cfg.agentTokenFile != null || cfg.agentToken != "")
           ) "${name}: agentToken and agentToken should not be set if role is 'agent'");
 
+        assertions = [
+          {
+            assertion = !(cfg.containerdConfigTemplate != null && cfg.extraContainerdSettings != null);
+            message = "services.${name}.containerdConfigTemplate and services.${name}.extraContainerdSettings are mutually exclusive.";
+          }
+        ];
+
         environment.systemPackages = [ config.services.${name}.package ];
 
         # Use systemd-tmpfiles to activate content
@@ -873,6 +902,17 @@ let
               "L+".argument = "${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate}";
             };
           })
+          // (lib.optionalAttrs (cfg.extraContainerdSettings != null) {
+            ${containerdConfigTemplateFile} = {
+              "L+".argument = "${
+                pkgs.runCommand "config.toml.tmpl" { } ''
+                  echo '{{ template "base" . }}' > $out
+                  echo >> $out
+                  cat ${containerdSettingsFormat.generate "extra-containerd-settings.toml" cfg.extraContainerdSettings} >> $out
+                ''
+              }";
+            };
+          })
           // (lib.mapAttrs' mkChartRule helmCharts);
 
         systemd.services.${serviceName} =
diff --git a/nixos/modules/services/cluster/rancher/k3s.nix b/nixos/modules/services/cluster/rancher/k3s.nix
index 0a8a1fc2be7b..e05805e62d46 100644
--- a/nixos/modules/services/cluster/rancher/k3s.nix
+++ b/nixos/modules/services/cluster/rancher/k3s.nix
@@ -116,13 +116,13 @@ in
 
   config = lib.mkIf cfg.enable (
     lib.recursiveUpdate baseModule.config {
-      warnings = (
+      warnings = baseModule.config.warnings ++ (
         lib.optional (
           cfg.disableAgent && cfg.images != [ ]
         ) "k3s: Images are only imported on nodes with an enabled agent, they will be ignored by this node."
       );
 
-      assertions = [
+      assertions = baseModule.config.assertions ++ [
         {
           assertion = cfg.role == "agent" -> !cfg.disableAgent;
           message = "k3s: disableAgent must be false if role is 'agent'";
diff --git a/nixos/modules/services/cluster/rancher/rke2.nix b/nixos/modules/services/cluster/rancher/rke2.nix
index d1cd0b4630e7..db5c8b1f2a1d 100644
--- a/nixos/modules/services/cluster/rancher/rke2.nix
+++ b/nixos/modules/services/cluster/rancher/rke2.nix
@@ -122,12 +122,14 @@ in
 
   config = lib.mkIf cfg.enable (
     lib.recursiveUpdate baseModule.config {
-      warnings = (
+      warnings = baseModule.config.warnings ++ (
         lib.optional (
           cfg.role == "agent" && cfg.cni != null
         ) "rke2: cni should not be set if role is 'agent'"
       );
 
+      assertions = baseModule.config.assertions;
+
       # Configure NetworkManager to ignore CNI network interfaces.
       # See: https://docs.rke2.io/known_issues#networkmanager
       environment.etc."NetworkManager/conf.d/rke2-canal.conf" = {
