From: "vomba" <hani.harzallah@elastisys.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kubernetes-helmPlugins.helm-secrets-post-renderer: wrap vals for evaluate-templates
Date: Sat, 08 Aug 2026 09:19:22 +0000
Message-ID: <550436.patch.edc40f3411b5@nixpkgs.nixlore.dev>
In-Reply-To: <550436@nixpkgs.nixlore.dev>
References: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436/commits/edc40f3411b50563e66d4c5238cf6984f4e3de5f
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Helm 4 post-renderer always runs `vals eval`, so --evaluate-templates
failed unless vals was already on PATH.
---
 .../cluster/helm/plugins/default.nix          |  9 ++++-
 .../plugins/helm-secrets-post-renderer.nix    | 39 +++++++++++++++++++
 .../evaluate-templates/Chart.yaml             |  3 ++
 .../templates/configmap.yaml                  |  6 +++
 4 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/Chart.yaml
 create mode 100644 pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/templates/configmap.yaml

diff --git a/pkgs/applications/networking/cluster/helm/plugins/default.nix b/pkgs/applications/networking/cluster/helm/plugins/default.nix
index 363a835daf30..a3a3e88f383a 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/default.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/default.nix
@@ -1,5 +1,8 @@
 { callPackage }:
 
+let
+  helm-secrets = callPackage ./helm-secrets.nix { };
+in
 {
   helm-cm-push = callPackage ./helm-cm-push.nix { };
 
@@ -13,11 +16,13 @@
 
   helm-s3 = callPackage ./helm-s3.nix { };
 
-  helm-secrets = callPackage ./helm-secrets.nix { };
+  inherit helm-secrets;
 
   helm-secrets-getter = callPackage ./helm-secrets-getter.nix { };
 
-  helm-secrets-post-renderer = callPackage ./helm-secrets-post-renderer.nix { };
+  helm-secrets-post-renderer = callPackage ./helm-secrets-post-renderer.nix {
+    inherit helm-secrets;
+  };
 
   helm-schema = callPackage ./helm-schema.nix { };
 
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
index 23b50e6af2af..a7c4b5f5e936 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets-post-renderer.nix
@@ -9,6 +9,13 @@
   gnugrep,
   gnused,
   sops,
+  vals,
+
+  helm-secrets,
+  kubernetes-helm,
+  runCommand,
+  wrapHelm,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     getopt
     sops
+    vals
   ];
 
   # NOTE: helm-secrets is comprised of shell scripts.
@@ -42,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -dm755 $out/${finalAttrs.pname} $out/${finalAttrs.pname}/scripts
     install -m644 -Dt $out/${finalAttrs.pname} plugins/helm-secrets-post-renderer/plugin.yaml
     cp -rL scripts/* $out/${finalAttrs.pname}/scripts
+    # NOTE: The Helm 4 post-renderer always runs `vals eval` for --evaluate-templates.
     wrapProgram $out/${finalAttrs.pname}/scripts/run.sh \
         --prefix PATH : ${
           lib.makeBinPath [
@@ -51,12 +60,42 @@ stdenv.mkDerivation (finalAttrs: {
             gnugrep
             gnused
             sops
+            vals
           ]
         }
 
     runHook postInstall
   '';
 
+  passthru.tests.evaluate-templates =
+    let
+      helm = wrapHelm kubernetes-helm {
+        plugins = [
+          helm-secrets
+          finalAttrs.finalPackage
+        ];
+      };
+    in
+    runCommand "helm-secrets-post-renderer-evaluate-templates"
+      {
+        nativeBuildInputs = [
+          helm
+          writableTmpDirAsHomeHook
+        ];
+      }
+      ''
+        cp -r ${./tests/helm-secrets/evaluate-templates} chart
+        chmod -R u+w chart
+        rendered=$(helm secrets --evaluate-templates template smoke chart)
+        echo "$rendered"
+        echo "$rendered" | grep -F 'secret: hunter2'
+        if echo "$rendered" | grep -F 'ref+echo'; then
+          echo "vals expression was not evaluated" >&2
+          exit 1
+        fi
+        touch $out
+      '';
+
   meta = {
     description = "Helm secrets post-renderer plugin for evaluate-templates support";
     homepage = "https://github.com/jkroepke/helm-secrets";
diff --git a/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/Chart.yaml b/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/Chart.yaml
new file mode 100644
index 000000000000..fe0d4f805044
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/Chart.yaml
@@ -0,0 +1,3 @@
+apiVersion: v2
+name: smoke
+version: 0.1.0
diff --git a/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/templates/configmap.yaml b/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/templates/configmap.yaml
new file mode 100644
index 000000000000..72c2ce784a40
--- /dev/null
+++ b/pkgs/applications/networking/cluster/helm/plugins/tests/helm-secrets/evaluate-templates/templates/configmap.yaml
@@ -0,0 +1,6 @@
+apiVersion: v1
+kind: ConfigMap
+metadata:
+  name: "{{ .Release.Name }}-smoke"
+data:
+  secret: "ref+echo://hunter2"
