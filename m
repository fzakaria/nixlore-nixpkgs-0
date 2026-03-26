From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rancher: add extraContainerdSettings option
Date: Thu, 26 Mar 2026 05:57:22 +0000
Message-ID: <503608.patch.29a572c9d31c@nixpkgs.nixlore.dev>
In-Reply-To: <503608@nixpkgs.nixlore.dev>
References: <503608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503608/commits/29a572c9d31c987d35bcbc2201fdfaeea8fd3f54
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a structured alternative to containerdConfigTemplate that accepts
Nix attribute sets and generates TOML containerd config. The base
template directive is automatically included. This is mutually
exclusive with the existing containerdConfigTemplate string option.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .../services/cluster/rancher/default.nix      | 40 +++++++++++++
 nixos/tests/rancher/default.nix               |  1 +
 .../rancher/extra-containerd-settings.nix     | 59 +++++++++++++++++++
 3 files changed, 100 insertions(+)
 create mode 100644 nixos/tests/rancher/extra-containerd-settings.nix

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index c511da5a62f5..804e2d14538e 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -30,6 +30,7 @@ let
       staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
 
       manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml { };
+      containerdSettingsFormat = pkgs.formats.toml { };
       # Manifests need a valid suffix to be respected
       mkManifestTarget =
         name:
@@ -639,6 +640,28 @@ let
           '';
         };
 
+        extraContainerdSettings = lib.mkOption {
+          type = containerdSettingsFormat.type;
+          default = { };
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
+            Mutually exclusive with [](#opt-services.${name}.containerdConfigTemplate).
+            See the docs on [configuring containerd](https://docs.${name}.io/advanced#configuring-containerd).
+          '';
+        };
+
         images = lib.mkOption {
           type = with lib.types; listOf package;
           default = [ ];
@@ -829,6 +852,13 @@ let
             cfg.role == "agent" && !(cfg.agentTokenFile != null || cfg.agentToken != "")
           ) "${name}: agentToken and agentToken should not be set if role is 'agent'");
 
+        assertions = [
+          {
+            assertion = cfg.containerdConfigTemplate == null || cfg.extraContainerdSettings == { };
+            message = "services.${name}.containerdConfigTemplate and services.${name}.extraContainerdSettings are mutually exclusive.";
+          }
+        ];
+
         environment.systemPackages = [ config.services.${name}.package ];
 
         # Use systemd-tmpfiles to activate content
@@ -873,6 +903,16 @@ let
               "L+".argument = "${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate}";
             };
           })
+          // (lib.optionalAttrs (cfg.extraContainerdSettings != { }) {
+            ${containerdConfigTemplateFile} = {
+              "L+".argument = "${pkgs.runCommand "config.toml.tmpl" { } ''
+                # Include the base containerd config via k3s/rke2's Go template mechanism
+                echo '{{ template "base" . }}' > $out
+                echo >> $out
+                cat ${containerdSettingsFormat.generate "extra-containerd-settings.toml" cfg.extraContainerdSettings} >> $out
+              ''}";
+            };
+          })
           // (lib.mapAttrs' mkChartRule helmCharts);
 
         systemd.services.${serviceName} =
diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
index 82ddc2a292e8..0c9f1d69eb7e 100644
--- a/nixos/tests/rancher/default.nix
+++ b/nixos/tests/rancher/default.nix
@@ -99,6 +99,7 @@ let
     {
       auto-deploy = mkTests ./auto-deploy.nix;
       configuration = mkTests ./configuration.nix;
+      extra-containerd-settings = mkTests ./extra-containerd-settings.nix;
       etcd = mkTests ./etcd.nix;
       multi-node = mkTests ./multi-node.nix;
       single-node = mkTests ./single-node.nix;
diff --git a/nixos/tests/rancher/extra-containerd-settings.nix b/nixos/tests/rancher/extra-containerd-settings.nix
new file mode 100644
index 000000000000..6cda8fbf3bbb
--- /dev/null
+++ b/nixos/tests/rancher/extra-containerd-settings.nix
@@ -0,0 +1,59 @@
+# Tests that extraContainerdSettings generates a valid containerd config template
+{
+  pkgs,
+  lib,
+  rancherDistro,
+  rancherPackage,
+  serviceName,
+  disabledComponents,
+  coreImages,
+  vmResources,
+  ...
+}:
+let
+  nodeName = "test";
+in
+{
+  name = "${rancherPackage.name}-extra-containerd-settings";
+  nodes.machine =
+    { ... }:
+    {
+      environment.systemPackages = with pkgs; [
+        kubectl
+        jq
+      ];
+      environment.sessionVariables.KUBECONFIG = "/etc/rancher/${rancherDistro}/${rancherDistro}.yaml";
+
+      virtualisation = vmResources;
+
+      services.${rancherDistro} = {
+        enable = true;
+        package = rancherPackage;
+        disable = disabledComponents;
+        images = coreImages;
+        inherit nodeName;
+        extraContainerdSettings = {
+          plugins."io.containerd.grpc.v1.cri".containerd.runtimes."test-runtime" = {
+            runtime_type = "io.containerd.runc.v2";
+          };
+        };
+      };
+    };
+
+  testScript = # python
+    ''
+      machine.wait_for_unit("${serviceName}")
+      machine.wait_until_succeeds(r"""kubectl get node ${nodeName} -ojson | jq -e '.status.conditions[] | select(.type == "Ready") | .status == "True"'""")
+
+      with subtest("Containerd config template contains base template and extra settings"):
+        tmpl = machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml.tmpl")
+        t.assertIn('{{ template "base" . }}', tmpl, "the containerd config template does not contain the base template directive")
+        t.assertIn("test-runtime", tmpl, "the containerd config template does not contain the extra runtime")
+
+      with subtest("Containerd config is rendered correctly"):
+        cfg = machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")
+        t.assertIn("test-runtime", cfg, "the rendered containerd config does not contain the extra runtime")
+    '';
+
+  meta.maintainers = lib.teams.k3s.members ++ pkgs.rke2.meta.maintainers;
+}
