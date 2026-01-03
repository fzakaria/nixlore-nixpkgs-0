From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nixos/k3s: make auto-deploy-charts test standalone
Date: Sat, 03 Jan 2026 20:22:44 +0000
Message-ID: <476689.patch.a4233c76834b@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/a4233c76834b22bb20ac4450da98e190bb86391c
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using a prepared helm chart from the tests directory, the
test now builds the helm chart on its own.

(cherry picked from commit 7a9fddc571050d80a9db9c909fe6a0193a2dc695)
---
 nixos/tests/k3s/auto-deploy-charts.nix        | 50 ++++++++++++++++++-
 nixos/tests/k3s/k3s-test-chart/Chart.yaml     | 24 ---------
 .../k3s/k3s-test-chart/templates/job.yaml     | 14 ------
 nixos/tests/k3s/k3s-test-chart/values.yaml    |  5 --
 4 files changed, 49 insertions(+), 44 deletions(-)
 delete mode 100644 nixos/tests/k3s/k3s-test-chart/Chart.yaml
 delete mode 100644 nixos/tests/k3s/k3s-test-chart/templates/job.yaml
 delete mode 100644 nixos/tests/k3s/k3s-test-chart/values.yaml

diff --git a/nixos/tests/k3s/auto-deploy-charts.nix b/nixos/tests/k3s/auto-deploy-charts.nix
index f64728f44f64..3bd44da66372 100644
--- a/nixos/tests/k3s/auto-deploy-charts.nix
+++ b/nixos/tests/k3s/auto-deploy-charts.nix
@@ -26,9 +26,57 @@ import ../make-test-python.nix (
       pkgs.runCommand "k3s-test-chart.tgz"
         {
           nativeBuildInputs = [ pkgs.kubernetes-helm ];
+          chart = builtins.toJSON {
+            name = "k3s-test-chart";
+            version = "0.1.0";
+          };
+          values = builtins.toJSON {
+            restartPolicy = "Never";
+            runCommand = "";
+            image = {
+              repository = "foo";
+              tag = "1.0.0";
+            };
+          };
+          job = builtins.toJSON {
+            apiVersion = "batch/v1";
+            kind = "Job";
+            metadata = {
+              name = "{{ .Release.Name }}";
+              namespace = "{{ .Release.Namespace }}";
+            };
+            spec = {
+              template = {
+                spec = {
+                  containers = [
+                    {
+                      name = "test";
+                      image = "{{ .Values.image.repository }}:{{ .Values.image.tag }}";
+                      command = [ "sh" ];
+                      args = [
+                        "-c"
+                        "{{ .Values.runCommand }}"
+                      ];
+                    }
+                  ];
+                  restartPolicy = "{{ .Values.restartPolicy }}";
+                };
+              };
+            };
+          };
+          passAsFile = [
+            "values"
+            "chart"
+            "job"
+          ];
         }
         ''
-          helm package ${./k3s-test-chart}
+          mkdir -p chart/templates
+          cp "$chartPath" chart/Chart.yaml
+          cp "$valuesPath" chart/values.yaml
+          cp "$jobPath" chart/templates/job.json
+
+          helm package chart
           mv ./*.tgz $out
         '';
     # The common Helm chart that is used in this test
diff --git a/nixos/tests/k3s/k3s-test-chart/Chart.yaml b/nixos/tests/k3s/k3s-test-chart/Chart.yaml
deleted file mode 100644
index 9cc0ae87678f..000000000000
--- a/nixos/tests/k3s/k3s-test-chart/Chart.yaml
+++ /dev/null
@@ -1,24 +0,0 @@
-apiVersion: v2
-name: k3s-test-chart
-description: A Helm chart that is used in k3s NixOS tests.
-
-# A chart can be either an 'application' or a 'library' chart.
-#
-# Application charts are a collection of templates that can be packaged into versioned archives
-# to be deployed.
-#
-# Library charts provide useful utilities or functions for the chart developer. They're included as
-# a dependency of application charts to inject those utilities and functions into the rendering
-# pipeline. Library charts do not define any templates and therefore cannot be deployed.
-type: application
-
-# This is the chart version. This version number should be incremented each time you make changes
-# to the chart and its templates, including the app version.
-# Versions are expected to follow Semantic Versioning (https://semver.org/)
-version: 0.1.0
-
-# This is the version number of the application being deployed. This version number should be
-# incremented each time you make changes to the application. Versions are not expected to
-# follow Semantic Versioning. They should reflect the version the application is using.
-# It is recommended to use it with quotes.
-appVersion: "1.16.0"
diff --git a/nixos/tests/k3s/k3s-test-chart/templates/job.yaml b/nixos/tests/k3s/k3s-test-chart/templates/job.yaml
deleted file mode 100644
index 029453e56219..000000000000
--- a/nixos/tests/k3s/k3s-test-chart/templates/job.yaml
+++ /dev/null
@@ -1,14 +0,0 @@
-apiVersion: batch/v1
-kind: Job
-metadata:
-  name: {{ .Release.Name | quote }}
-  namespace: {{ .Release.Namespace | quote }}
-spec:
-  template:
-    spec:
-      containers:
-      - name: test
-        image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
-        command: ["sh"]
-        args: ["-c", "{{ .Values.runCommand }}"]
-      restartPolicy: {{ .Values.restartPolicy | quote }}
diff --git a/nixos/tests/k3s/k3s-test-chart/values.yaml b/nixos/tests/k3s/k3s-test-chart/values.yaml
deleted file mode 100644
index cca4a557fd90..000000000000
--- a/nixos/tests/k3s/k3s-test-chart/values.yaml
+++ /dev/null
@@ -1,5 +0,0 @@
-restartPolicy: "Never"
-runCommand: ""
-image:
-  repository: foo
-  tag: 1.0.0
