From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/kubernetes/kubelet: use lib.cli.toCommandLineShell for ExecStart
Date: Sun, 26 Jul 2026 18:39:08 +0000
Message-ID: <546028.patch.e99099850e1e@nixpkgs.nixlore.dev>
In-Reply-To: <546028@nixpkgs.nixlore.dev>
References: <546028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546028/commits/e99099850e1e56bd2d3a8a4f6f47fb7949ac7125
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5
---
 .../services/cluster/kubernetes/kubelet.nix   | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 9290ba8e7237..48c92f34d973 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -13,6 +13,14 @@ let
   otop = options.services.kubernetes;
   cfg = top.kubelet;
 
+  # --flag=value form; interpolate path literals so they end up in the store
+  optionFormat = option: {
+    option = "--${option}";
+    sep = "=";
+    explicitBool = true;
+    formatArg = v: if builtins.isPath v then "${v}" else lib.generators.mkValueStringDefault { } v;
+  };
+
   cniConfig =
     if cfg.cni.config != [ ] && cfg.cni.configDir != null then
       throw "Verbatim CNI-config and CNI configDir cannot both be set."
@@ -365,18 +373,20 @@ in
           MemoryAccounting = true;
           Restart = "on-failure";
           RestartSec = "1000ms";
-          ExecStart = ''
-            ${top.package}/bin/kubelet \
-                        --config=${kubeletConfig} \
-                        --hostname-override=${cfg.hostname} \
-                        --kubeconfig=${kubeconfig} \
-                        ${optionalString (cfg.nodeIp != null) "--node-ip=${cfg.nodeIp}"} \
-                        ${optionalString (cfg.manifests != { }) "--pod-manifest-path=/etc/${manifestPath}"} \
-                        ${optionalString (taints != "") "--register-with-taints=${taints}"} \
-                        --root-dir=${top.dataDir} \
-                        ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-                        ${cfg.extraOpts}
-          '';
+          ExecStart = lib.concatStringsSep " " [
+            "${top.package}/bin/kubelet"
+            (lib.cli.toCommandLineShell optionFormat {
+              config = kubeletConfig;
+              hostname-override = cfg.hostname;
+              inherit kubeconfig;
+              node-ip = cfg.nodeIp;
+              pod-manifest-path = if cfg.manifests != { } then "/etc/${manifestPath}" else null;
+              register-with-taints = if taints != "" then taints else null;
+              root-dir = top.dataDir;
+              v = cfg.verbosity;
+            })
+            cfg.extraOpts
+          ];
           WorkingDirectory = top.dataDir;
         };
         unitConfig = {
