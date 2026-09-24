From: "Daniel Cavalli" <daniel@cavalli.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rancher: add containerdConfigTemplateV3 option
Date: Thu, 24 Sep 2026 14:44:18 +0000
Message-ID: <566534.patch.d54cfc6eafce@nixpkgs.nixlore.dev>
In-Reply-To: <566534@nixpkgs.nixlore.dev>
References: <566534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566534/commits/d54cfc6eafce17b67794b32e34df5106191868a5
X-GitHub-Login: danielcavalli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K3s and RKE2 ship containerd 2 (K3s since v1.31.6+k3s1 and
v1.32.2+k3s1). At startup they look for
agent/etc/containerd/config-v3.toml.tmpl first. Only when it is absent
do they read config.toml.tmpl, and then they render containerd's legacy
version 2 configuration. containerdConfigTemplate writes
config.toml.tmpl, so a template set through it always produces the
legacy format and has to use the version 2 plugin names; there is no
way to provide a version 3 template.

Add containerdConfigTemplateV3, which writes config-v3.toml.tmpl, and
state in both option descriptions which template takes precedence.
containerdConfigTemplate keeps its current behaviour, but now warns that
containerd 2 prefers version 3, or that it is ignored when
containerdConfigTemplateV3 is also set.

Extend the configuration test to switch to a specialisation that sets
the new option and check that the rendered config uses the version 3
format and ignores the version 2 template.

https://docs.k3s.io/advanced#configuring-containerd
https://docs.rke2.io/advanced#configuring-containerd

Co-authored-by: maevii <me@maevi.net>
Co-authored-by: rorosen <robert.rose@mailbox.org>
Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../services/cluster/rancher/default.nix      | 37 +++++++++++++++++++
 nixos/tests/rancher/configuration.nix         | 26 ++++++++++++-
 2 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index 7f1bc200118d..b205d6150edc 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -27,6 +27,7 @@ let
       manifestDir = "/var/lib/rancher/${name}/server/manifests";
       imageDir = "/var/lib/rancher/${name}/agent/images";
       containerdConfigTemplateFile = "/var/lib/rancher/${name}/agent/etc/containerd/config.toml.tmpl";
+      containerdConfigTemplateV3File = "/var/lib/rancher/${name}/agent/etc/containerd/config-v3.toml.tmpl";
       staticContentChartDir = "/var/lib/rancher/${name}/server/static/charts";
 
       manifestFormat = if jsonManifests then pkgs.formats.json { } else pkgs.formats.yaml_1_2 { };
@@ -399,6 +400,7 @@ let
           manifestDir
           imageDir
           containerdConfigTemplateFile
+          containerdConfigTemplateV3File
           staticContentChartDir
           ;
       };
@@ -641,6 +643,30 @@ let
           description = ''
             Config template for containerd, to be placed at
             `/var/lib/rancher/${name}/agent/etc/containerd/config.toml.tmpl`.
+            ${name} renders this template as containerd's legacy version 2 configuration and ignores
+            it when [](#opt-services.${name}.containerdConfigTemplateV3) is set.
+            See the docs on [configuring containerd](https://docs.${name}.io/advanced#configuring-containerd).
+          '';
+        };
+
+        containerdConfigTemplateV3 = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = lib.literalExpression ''
+            # Base config
+            {{ template "base" . }}
+
+            # Add a custom runtime
+            [plugins.'io.containerd.cri.v1.runtime'.containerd.runtimes.custom]
+              runtime_type = "io.containerd.runc.v2"
+            [plugins.'io.containerd.cri.v1.runtime'.containerd.runtimes.custom.options]
+              BinaryName = "/path/to/custom-container-runtime"
+          '';
+          description = ''
+            Config template for containerd in its version 3 configuration format, to be placed at
+            `/var/lib/rancher/${name}/agent/etc/containerd/config-v3.toml.tmpl`.
+            ${name} uses this template instead of [](#opt-services.${name}.containerdConfigTemplate)
+            when both are set.
             See the docs on [configuring containerd](https://docs.${name}.io/advanced#configuring-containerd).
           '';
         };
@@ -821,6 +847,12 @@ let
           ++ (lib.optional (duplicateCharts != [ ])
             "${name}: The following auto deploying charts are overriden by charts of the same name: ${toString duplicateCharts}."
           )
+          ++ (lib.optional (
+            cfg.containerdConfigTemplate != null && cfg.containerdConfigTemplateV3 != null
+          ) "${name}: containerdConfigTemplate is ignored because containerdConfigTemplateV3 is set.")
+          ++ (lib.optional (cfg.containerdConfigTemplate != null && cfg.containerdConfigTemplateV3 == null)
+            "${name}: containerdConfigTemplate renders containerd's legacy version 2 configuration, but the containerd 2 shipped with ${name} prefers version 3. Consider moving the template to containerdConfigTemplateV3."
+          )
           ++ (lib.optional (cfg.role != "server" && cfg.charts != { })
             "${name}: Helm charts are only made available to the cluster on server nodes (role == server), they will be ignored by this node."
           )
@@ -892,6 +924,11 @@ let
               "L+".argument = "${pkgs.writeText "config.toml.tmpl" cfg.containerdConfigTemplate}";
             };
           })
+          // (lib.optionalAttrs (cfg.containerdConfigTemplateV3 != null) {
+            ${containerdConfigTemplateV3File} = {
+              "L+".argument = "${pkgs.writeText "config-v3.toml.tmpl" cfg.containerdConfigTemplateV3}";
+            };
+          })
           // (lib.mapAttrs' mkChartRule helmCharts);
 
         systemd.services.${serviceName} =
diff --git a/nixos/tests/rancher/configuration.nix b/nixos/tests/rancher/configuration.nix
index c5b1688a944d..77c66a8f3ba0 100644
--- a/nixos/tests/rancher/configuration.nix
+++ b/nixos/tests/rancher/configuration.nix
@@ -1,5 +1,5 @@
-# Tests that containerd configuration, kubelet configuration, and graceful node shutdown are
-# configured correctly
+# Tests that containerd configuration (both template versions), kubelet configuration, and graceful
+# node shutdown are configured correctly
 {
   pkgs,
   lib,
@@ -54,6 +54,15 @@ in
           inherit podsPerCore memoryThrottlingFactor containerLogMaxSize;
         };
       };
+
+      specialisation.containerd-v3.configuration = {
+        services.${rancherDistro}.containerdConfigTemplateV3 = ''
+          # Base ${rancherDistro} config
+          {{ template "base" . }}
+
+          # MAGIC V3 COMMENT
+        '';
+      };
     };
 
   testScript = # python
@@ -85,6 +94,19 @@ in
         t.assertEqual(kubelet_config["podsPerCore"], ${toString podsPerCore})
         t.assertEqual(kubelet_config["memoryThrottlingFactor"], ${toString memoryThrottlingFactor})
         t.assertEqual(kubelet_config["containerLogMaxSize"],"${containerLogMaxSize}")
+
+      with subtest("Containerd version 3 config template takes precedence"):
+        machine.succeed("/run/booted-system/specialisation/containerd-v3/bin/switch-to-configuration test")
+        machine.succeed("systemctl restart ${serviceName}")
+        machine.wait_for_unit("${serviceName}")
+        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config-v3.toml.tmpl")
+        t.assertIn("MAGIC V3 COMMENT", out, "the containerd version 3 config template does not contain the magic comment")
+        # the rendered config is the version 3 format, contains the magic comment, and ignores the
+        # version 2 template
+        out=machine.succeed("cat /var/lib/rancher/${rancherDistro}/agent/etc/containerd/config.toml")
+        t.assertIn("MAGIC V3 COMMENT", out, "the rendered containerd version 3 config does not contain the magic comment")
+        t.assertIn("version = 3", out, "the containerd config is not in the version 3 format")
+        t.assertNotIn("MAGIC COMMENT", out, "the containerd config contains the version 2 template")
     '';
 
   meta.maintainers = lib.teams.k3s.members ++ pkgs.rke2.meta.maintainers;
