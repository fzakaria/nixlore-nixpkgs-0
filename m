From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rancher: redeploy autoDeployCharts when the chart package changes
Date: Thu, 13 Aug 2026 15:31:54 +0000
Message-ID: <552325.patch.a59c178cf2b9@nixpkgs.nixlore.dev>
In-Reply-To: <552325@nixpkgs.nixlore.dev>
References: <552325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552325/commits/a59c178cf2b9c1202bb22fa8964e280dc93e59cf
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `HelmChart` CR generated for `autoDeployCharts` referenced the chart by a
URL that only depended on the chart name. Swapping the chart package for a
derivation with different contents left the on-disk manifest byte-identical,
so the distro never re-applied the `HelmChart` CR and helm-controller never
upgraded the chart.

Append the chart's store-path hash to the `spec.chart` URL as a query string
(e.g. `.../chart.tgz?v=<storehash>`). Serving a chart ignores the query
string, but the manifest bytes now change whenever the chart changes, which
makes the distro re-apply the `HelmChart` CR and helm-controller upgrade the
chart. `package` also accepts a plain path (e.g. `../my-chart.tgz`), whose
name carries no hash, so copy those to the store first, exactly like the
chart file that ends up being served.

Add an end-to-end test that declares a chart, switches to a NixOS
specialisation declaring the same chart name and version with different
contents, and asserts the cluster runs the new chart's job. The test also
checks that the `?v=` query parameter matches the hash of the store path the
chart is linked from, for both a derivation chart and a path chart.

Assisted-by: OpenCode + DeepSeek v4 Flash
Assisted-by: Goose + deepseek-v4.1-flash
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../services/cluster/rancher/default.nix      |  21 +-
 nixos/tests/rancher/auto-deploy-upgrade.nix   | 187 ++++++++++++++++++
 nixos/tests/rancher/default.nix               |   1 +
 4 files changed, 206 insertions(+), 5 deletions(-)
 create mode 100644 nixos/tests/rancher/auto-deploy-upgrade.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e9def64cc19a..ad1bb5e9d7cc 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -492,6 +492,8 @@ The above example can be migrated via the following structured code block:
 
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
 
+- `services.k3s` and `services.rke2` append the chart's store-path hash to the `spec.chart` URL of the `HelmChart` CR generated for each `autoDeployCharts` entry, for example `.../chart.tgz?v=<storehash>`. The hash changes with the chart, so the manifest bytes change too, `${name}` re-applies the `HelmChart` CR, and helm-controller upgrades the chart. Without the hash, swapping the chart for one that produces the same file name leaves the manifest unchanged and skips the upgrade. Charts declared as plain paths get copied to the store first, so the URL carries their hash as well. Serving a chart ignores the query string.
+
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
 
 - [services.netbox](#opt-services.netbox.enable) has received a number of updates:
diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index 203716026aaf..78e2ab080c37 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -121,6 +121,16 @@ let
         else
           x;
 
+      # Embed the chart's nix store hash in the chart URL so that swapping
+      # the chart derivation changes the on-disk manifest, which makes
+      # ${name} re-apply the HelmChart CR and helm-controller upgrade the
+      # chart. The query string is ignored by the static file server.
+      # Only derivations and store paths carry the hash in their name, so any
+      # other path is copied to the store first, just like the chart file that
+      # ends up being served.
+      chartStorePath = pkg: if lib.isPath pkg then builtins.path { path = pkg; } else pkg;
+      chartRevision = pkg: builtins.head (builtins.split "-" (baseNameOf (chartStorePath pkg)));
+
       # Generate a HelmChart custom resource.
       mkHelmChartCR =
         name: value:
@@ -131,6 +141,11 @@ let
               builtins.toJSON value.values
             else
               builtins.readFile (toString value.values);
+          chartBase =
+            if staticContentPort == null then
+              "https://%{KUBERNETES_API}%/static/charts/${name}.tgz"
+            else
+              "https://localhost:${toString staticContentPort}/static/charts/${name}.tgz";
         in
         # merge with extraFieldDefinitions to allow setting advanced values and overwrite generated
         # values
@@ -144,11 +159,7 @@ let
           spec = {
             inherit valuesContent;
             inherit (value) targetNamespace createNamespace;
-            chart =
-              if staticContentPort == null then
-                "https://%{KUBERNETES_API}%/static/charts/${name}.tgz"
-              else
-                "https://localhost:${toString staticContentPort}/static/charts/${name}.tgz";
+            chart = "${chartBase}?v=${chartRevision value.package}";
             bootstrap = staticContentPort != null; # needed for host network access
           };
         } value.extraFieldDefinitions;
diff --git a/nixos/tests/rancher/auto-deploy-upgrade.nix b/nixos/tests/rancher/auto-deploy-upgrade.nix
new file mode 100644
index 000000000000..0932d2ac85c5
--- /dev/null
+++ b/nixos/tests/rancher/auto-deploy-upgrade.nix
@@ -0,0 +1,187 @@
+# Tests that a Helm chart whose package changes (same name and version,
+# different contents) is detected and redeployed by the cluster.
+# It declares the chart change (via a NixOS specialisation) and checks the end
+# result (the chart job's output). It also checks that the generated chart URLs
+# pin the hash of the chart file that is served, so that swapping the chart
+# always changes the manifest, no matter how the chart was declared.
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
+  testImage = pkgs.dockerTools.buildImage {
+    name = "test.local/test";
+    tag = "local";
+    compressor = "zstd";
+    copyToRoot = pkgs.busybox;
+  };
+  # Pack a test Helm chart as a .tgz archive. The chart's job template
+  # hard-codes `commandOutput` so that two charts with the same name and
+  # version but different contents produce a different, observable output.
+  mkTestChartPackage =
+    commandOutput:
+    pkgs.runCommand "${rancherDistro}-test-chart.tgz"
+      {
+        nativeBuildInputs = [ pkgs.kubernetes-helm ];
+        chart = builtins.toJSON {
+          name = "${rancherDistro}-test-chart";
+          version = "0.1.0";
+        };
+        values = builtins.toJSON {
+          restartPolicy = "Never";
+          image = {
+            repository = testImage.imageName;
+            tag = testImage.imageTag;
+          };
+        };
+        job = builtins.toJSON {
+          apiVersion = "batch/v1";
+          kind = "Job";
+          metadata = {
+            name = "{{ .Release.Name }}";
+            namespace = "{{ .Release.Namespace }}";
+          };
+          spec = {
+            template = {
+              spec = {
+                containers = [
+                  {
+                    name = "test";
+                    image = "{{ .Values.image.repository }}:{{ .Values.image.tag }}";
+                    command = [ "sh" ];
+                    args = [
+                      "-c"
+                      "echo '${commandOutput}'"
+                    ];
+                  }
+                ];
+                restartPolicy = "{{ .Values.restartPolicy }}";
+              };
+            };
+          };
+        };
+        passAsFile = [
+          "values"
+          "chart"
+          "job"
+        ];
+      }
+      ''
+        mkdir -p chart/templates
+        cp "$chartPath" chart/Chart.yaml
+        cp "$valuesPath" chart/values.yaml
+        cp "$jobPath" chart/templates/job.json
+
+        helm package chart
+        mv ./*.tgz $out
+      '';
+  # Two charts with the same name and version, differing only in their
+  # template's output.
+  testChartPackage = mkTestChartPackage "chart v1 deployed";
+  testChartV2Package = mkTestChartPackage "chart v2 deployed";
+  chart = package: {
+    inherit package;
+    values = {
+      image = {
+        repository = testImage.imageName;
+        tag = testImage.imageTag;
+      };
+    };
+  };
+in
+{
+  name = "${rancherPackage.name}-auto-deploy-upgrade";
+  interactive.sshBackdoor.enable = true;
+
+  nodes.machine = { pkgs, ... }: {
+    imports = [ ../../modules/profiles/base.nix ];
+
+    environment.systemPackages = with pkgs; [
+      kubectl
+      cri-tools
+    ];
+    environment.sessionVariables.KUBECONFIG = "/etc/rancher/${rancherDistro}/${rancherDistro}.yaml";
+
+    virtualisation = vmResources;
+
+    services.${rancherDistro} = {
+      enable = true;
+      role = "server";
+      package = rancherPackage;
+      disable =
+        {
+          k3s = lib.remove "traefik" disabledComponents;
+          rke2 = lib.remove "rke2-ingress-nginx" disabledComponents;
+        }
+        .${rancherDistro};
+      images =
+        coreImages ++ lib.optional (rancherDistro == "k3s") rancherPackage.airgap-images ++ [ testImage ];
+      autoDeployCharts = {
+        chart-hello = chart testChartPackage;
+        # A chart declared as a plain path instead of a derivation. Any file
+        # works here: this entry only exists so that the test can inspect the
+        # manifest generated for it, as Helm will reject it (it is not a chart
+        # archive) and the test never waits for it.
+        chart-path = {
+          package = ./auto-deploy-upgrade.nix;
+          values = { };
+        };
+      };
+    };
+
+    # A declaration that swaps chart-hello for a chart with the same name and
+    # version but different contents. Switching to this specialisation is the
+    # only thing the test does to trigger a redeploy.
+    specialisation.chart-v2 = {
+      inheritParentConfig = true;
+      configuration = { lib, ... }: {
+        services.${rancherDistro}.autoDeployCharts.chart-hello = lib.mkForce (chart testChartV2Package);
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      def switch_to_v2():
+          toplevel = "${nodes.machine.system.build.toplevel}";
+          machine.succeed(f"{toplevel}/specialisation/chart-v2/bin/switch-to-configuration switch")
+
+      machine.wait_for_unit("${serviceName}")
+
+      with subtest("Chart URLs pin the hash of the chart that is served"):
+          # Swapping a chart must change the manifest, so its URL has to carry
+          # the hash of the file that is actually served. This covers charts
+          # declared as plain paths, whose file name carries no hash.
+          for chart in ("chart-hello", "chart-path"):
+              url = machine.succeed(f"kubectl -n kube-system get helmchart {chart} -o jsonpath={{.spec.chart}}").strip()
+              served = machine.succeed(f"readlink -f /var/lib/rancher/${rancherDistro}/server/static/charts/{chart}.tgz").strip()
+              revision = served.rsplit("/", 1)[-1].split("-", 1)[0]
+              t.assertTrue(
+                  url.endswith(f"?v={revision}"),
+                  f"{chart}: chart URL {url!r} does not pin the served hash {revision!r}",
+              )
+
+      with subtest("v1 chart is deployed"):
+          machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-hello --timeout=180s")
+          v1_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=chart-hello").rstrip()
+          t.assertEqual(v1_output, "chart v1 deployed", f"unexpected v1 output: {v1_output!r}")
+
+      with subtest("Same-name/same-version chart with different contents is redeployed"):
+          # Remove the completed v1 job so the redeploy is unambiguous.
+          machine.succeed("kubectl delete job chart-hello --ignore-not-found=true")
+          switch_to_v2()
+          machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-hello --timeout=240s")
+          v2_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=chart-hello").rstrip()
+          t.assertEqual(v2_output, "chart v2 deployed", f"unexpected v2 output: {v2_output!r}")
+    '';
+
+  meta.maintainers = lib.teams.k3s.members ++ pkgs.rke2.meta.maintainers;
+}
diff --git a/nixos/tests/rancher/default.nix b/nixos/tests/rancher/default.nix
index 63a79aa4a8ea..48bbcff13505 100644
--- a/nixos/tests/rancher/default.nix
+++ b/nixos/tests/rancher/default.nix
@@ -97,6 +97,7 @@ let
     in
     {
       auto-deploy = mkTests ./auto-deploy.nix;
+      auto-deploy-upgrade = mkTests ./auto-deploy-upgrade.nix;
       configuration = mkTests ./configuration.nix;
       etcd = mkTests ./etcd.nix;
       image-upgrade = mkTests ./image-upgrade.nix;
