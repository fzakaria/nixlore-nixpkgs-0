From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rancher: avoid IFD in auto-deploy charts manifests
Date: Thu, 10 Sep 2026 08:28:44 +0000
Message-ID: <561842.patch.011c1bdb102b@nixpkgs.nixlore.dev>
In-Reply-To: <561842@nixpkgs.nixlore.dev>
References: <561842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561842/commits/011c1bdb102b0191d091f747cbefff1539f3a96d
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building autoDeployCharts manifests required import-from-derivation
(IFD): YAML `values` files and path/derivation `extraDeploy` items were
parsed into Nix at eval time via a yq derivation just to be
re-serialized by `formats.generate`.

Assemble the whole multi-document manifest in a single build step
instead: the HelmChart CR and attrs items are written as JSON files,
file items are read verbatim, and yq merges everything into the
`List` document at build time. This makes k3s/rke2 modules evaluate
with `allow-import-from-derivation false`.

The VM test now covers an `extraDeploy` item given as a YAML file and
asserts the resulting ConfigMap is deployed.

Assisted-by: OpenCode + GLM 5.3-flash
---
 .../services/cluster/rancher/default.nix      | 37 ++++++++++---------
 nixos/tests/rancher/auto-deploy.nix           |  9 +++++
 2 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index c8c09a0b6685..a81ef80eeef3 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -62,17 +62,6 @@ let
         builtins.attrNames cfg.charts
       );
 
-      # Converts YAML -> JSON -> Nix
-      fromYaml =
-        path:
-        builtins.fromJSON (
-          builtins.readFile (
-            pkgs.runCommand "${path}-converted.json" { nativeBuildInputs = [ pkgs.yq-go ]; } ''
-              yq --no-colors --output-format json ${path} > $out
-            ''
-          )
-        );
-
       # Replace prefixes and characters that are problematic in file names
       cleanHelmChartName =
         name:
@@ -136,9 +125,12 @@ let
       mkHelmChartCR =
         name: value:
         let
-          chartValues = if (lib.isPath value.values) then fromYaml value.values else value.values;
-          # use JSON for values as it's a subset of YAML and understood by the rancher Helm controller
-          valuesContent = builtins.toJSON chartValues;
+          # file values are inlined as YAML; attrs are converted to JSON (a YAML subset)
+          valuesContent =
+            if builtins.isAttrs value.values then
+              builtins.toJSON value.values
+            else
+              builtins.readFile (toString value.values);
         in
         # merge with extraFieldDefinitions to allow setting advanced values and overwrite generated
         # values
@@ -162,15 +154,24 @@ let
         } value.extraFieldDefinitions;
 
       # Generate a HelmChart custom resource together with extraDeploy manifests.
+      # Assembled at build time to avoid IFD.
       mkAutoDeployChartManifest = name: value: {
         # target is the final name of the link created for the manifest file
         target = mkManifestTarget name;
         inherit (value) enable package;
         # source is a store path containing the complete manifest file
-        source = mkManifestSource "auto-deploy-chart-${name}" (
-          lib.singleton (mkHelmChartCR name value)
-          ++ map (x: fromYaml (mkExtraDeployManifest x)) value.extraDeploy
-        );
+        source =
+          let
+            crFile = pkgs.writers.writeJSON "auto-deploy-chart-${name}-cr" (mkHelmChartCR name value);
+            allFiles = [ crFile ] ++ map mkExtraDeployManifest value.extraDeploy;
+            docs = lib.concatStringsSep "\necho ---\n" (map (f: "yq -o json '.' ${f}") allFiles);
+          in
+          pkgs.runCommand "auto-deploy-chart-${name}" { nativeBuildInputs = [ pkgs.yq-go ]; } ''
+            {
+              ${docs}
+            } | yq eval-all -o json '[.] | {"apiVersion": "v1", "kind": "List", "items": .}' - \
+              ${lib.optionalString (!jsonManifests) "| yq -o yaml -P '.'"} > $out
+          '';
       };
 
       autoDeployChartsModule = lib.types.submodule (
diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
index cbf81ab134cb..437c120f8aed 100644
--- a/nixos/tests/rancher/auto-deploy.nix
+++ b/nixos/tests/rancher/auto-deploy.nix
@@ -199,6 +199,14 @@ in
                 kind = "Namespace";
                 metadata.name = "test";
               }
+              # extraDeploy item from a YAML file
+              (builtins.toFile "${rancherDistro}-test-chart-extra.yaml" ''
+                apiVersion: v1
+                kind: ConfigMap
+                metadata:
+                  name: extra-from-file
+                  namespace: test
+              '')
             ];
             extraFieldDefinitions = {
               spec = {
@@ -256,6 +264,7 @@ in
         machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-hello")
         machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-values-file")
         machine.wait_until_succeeds("kubectl -n test wait --for=condition=complete job/chart-advanced")
+        machine.succeed("kubectl -n test get configmap extra-from-file")
 
       with subtest("Output of manifest test job"):
         hello_output = machine.succeed("kubectl logs -l batch.kubernetes.io/job-name=manifest-hello")
