From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/kubernetes/proxy: use lib.cli.toCommandLineShell for ExecStart
Date: Sun, 26 Jul 2026 18:39:09 +0000
Message-ID: <546028.patch.121978dea304@nixpkgs.nixlore.dev>
In-Reply-To: <546028@nixpkgs.nixlore.dev>
References: <546028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546028/commits/121978dea3041c1bfda98059cdfed765b14f9669
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5
---
 .../services/cluster/kubernetes/proxy.nix     | 39 ++++++++++++-------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index 32d2b072f587..3e334aa634bd 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -12,6 +12,14 @@ let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
   cfg = top.proxy;
+
+  # --flag=value form; interpolate path literals so they end up in the store
+  optionFormat = option: {
+    option = "--${option}";
+    sep = "=";
+    explicitBool = true;
+    formatArg = v: if builtins.isPath v then "${v}" else generators.mkValueStringDefault { } v;
+  };
 in
 {
   imports = [
@@ -77,23 +85,24 @@ in
       ];
       serviceConfig = {
         Slice = "kubernetes.slice";
-        ExecStart = ''
-          ${top.package}/bin/kube-proxy \
-          --bind-address=${cfg.bindAddress} \
-          ${optionalString (top.clusterCidr != null) "--cluster-cidr=${top.clusterCidr}"} \
-          ${
-            optionalString (cfg.featureGates != { })
-              "--feature-gates=${
+        ExecStart = concatStringsSep " " [
+          "${top.package}/bin/kube-proxy"
+          (cli.toCommandLineShell optionFormat {
+            bind-address = cfg.bindAddress;
+            cluster-cidr = top.clusterCidr;
+            feature-gates =
+              if cfg.featureGates == { } then
+                null
+              else
                 concatStringsSep "," (
                   builtins.attrValues (mapAttrs (n: v: "${n}=${trivial.boolToString v}") cfg.featureGates)
-                )
-              }"
-          } \
-          --hostname-override=${cfg.hostname} \
-          --kubeconfig=${top.lib.mkKubeConfig "kube-proxy" cfg.kubeconfig} \
-          ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-          ${cfg.extraOpts}
-        '';
+                );
+            hostname-override = cfg.hostname;
+            kubeconfig = top.lib.mkKubeConfig "kube-proxy" cfg.kubeconfig;
+            v = cfg.verbosity;
+          })
+          cfg.extraOpts
+        ];
         WorkingDirectory = top.dataDir;
         Restart = "on-failure";
         RestartSec = 5;
