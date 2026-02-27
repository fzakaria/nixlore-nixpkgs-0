From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rancher: reformat code
Date: Fri, 27 Feb 2026 12:23:46 +0000
Message-ID: <494799.patch.8be158d69571@nixpkgs.nixlore.dev>
In-Reply-To: <494799@nixpkgs.nixlore.dev>
References: <494799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494799/commits/8be158d69571829f08ee1622a241a242094f1c7c
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/rancher/default.nix | 12 +++++-------
 nixos/modules/services/cluster/rancher/k3s.nix     | 10 +++++-----
 nixos/modules/services/cluster/rancher/rke2.nix    |  8 ++++----
 3 files changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index bf18d49cee09..1e0aaf96c1f7 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -904,13 +904,11 @@ let
           })
           // (lib.optionalAttrs (cfg.extraContainerdSettings != null) {
             ${containerdConfigTemplateFile} = {
-              "L+".argument = "${
-                pkgs.runCommand "config.toml.tmpl" { } ''
-                  echo '{{ template "base" . }}' > $out
-                  echo >> $out
-                  cat ${containerdSettingsFormat.generate "extra-containerd-settings.toml" cfg.extraContainerdSettings} >> $out
-                ''
-              }";
+              "L+".argument = "${pkgs.runCommand "config.toml.tmpl" { } ''
+                echo '{{ template "base" . }}' > $out
+                echo >> $out
+                cat ${containerdSettingsFormat.generate "extra-containerd-settings.toml" cfg.extraContainerdSettings} >> $out
+              ''}";
             };
           })
           // (lib.mapAttrs' mkChartRule helmCharts);
diff --git a/nixos/modules/services/cluster/rancher/k3s.nix b/nixos/modules/services/cluster/rancher/k3s.nix
index e05805e62d46..c2c86c62b3f5 100644
--- a/nixos/modules/services/cluster/rancher/k3s.nix
+++ b/nixos/modules/services/cluster/rancher/k3s.nix
@@ -116,11 +116,11 @@ in
 
   config = lib.mkIf cfg.enable (
     lib.recursiveUpdate baseModule.config {
-      warnings = baseModule.config.warnings ++ (
-        lib.optional (
-          cfg.disableAgent && cfg.images != [ ]
-        ) "k3s: Images are only imported on nodes with an enabled agent, they will be ignored by this node."
-      );
+      warnings =
+        baseModule.config.warnings
+        ++ (lib.optional (cfg.disableAgent && cfg.images != [ ])
+          "k3s: Images are only imported on nodes with an enabled agent, they will be ignored by this node."
+        );
 
       assertions = baseModule.config.assertions ++ [
         {
diff --git a/nixos/modules/services/cluster/rancher/rke2.nix b/nixos/modules/services/cluster/rancher/rke2.nix
index db5c8b1f2a1d..23c4dbfea753 100644
--- a/nixos/modules/services/cluster/rancher/rke2.nix
+++ b/nixos/modules/services/cluster/rancher/rke2.nix
@@ -122,11 +122,11 @@ in
 
   config = lib.mkIf cfg.enable (
     lib.recursiveUpdate baseModule.config {
-      warnings = baseModule.config.warnings ++ (
-        lib.optional (
+      warnings =
+        baseModule.config.warnings
+        ++ (lib.optional (
           cfg.role == "agent" && cfg.cni != null
-        ) "rke2: cni should not be set if role is 'agent'"
-      );
+        ) "rke2: cni should not be set if role is 'agent'");
 
       assertions = baseModule.config.assertions;
 
