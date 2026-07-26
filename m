From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/kubernetes/scheduler: use lib.cli.toCommandLineShell for ExecStart
Date: Sun, 26 Jul 2026 18:39:10 +0000
Message-ID: <546028.patch.bf52dbdb9139@nixpkgs.nixlore.dev>
In-Reply-To: <546028@nixpkgs.nixlore.dev>
References: <546028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546028/commits/bf52dbdb913957265060dc54ca960004dc8a8925
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5
---
 .../services/cluster/kubernetes/scheduler.nix | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index 3cab4ce492b2..a6ce9f86b536 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -9,6 +9,14 @@ let
   top = config.services.kubernetes;
   otop = options.services.kubernetes;
   cfg = top.scheduler;
+
+  # --flag=value form; interpolate path literals so they end up in the store
+  optionFormat = option: {
+    option = "--${option}";
+    sep = "=";
+    explicitBool = true;
+    formatArg = v: if builtins.isPath v then "${v}" else lib.generators.mkValueStringDefault { } v;
+  };
 in
 {
   ###### interface
@@ -68,23 +76,22 @@ in
       after = [ "kube-apiserver.service" ];
       serviceConfig = {
         Slice = "kubernetes.slice";
-        ExecStart = ''
-          ${top.package}/bin/kube-scheduler \
-                    --bind-address=${cfg.address} \
-                    ${
-                      lib.optionalString (cfg.featureGates != { })
-                        "--feature-gates=${
-                          lib.concatStringsSep "," (
-                            builtins.attrValues (lib.mapAttrs (n: v: "${n}=${lib.trivial.boolToString v}") cfg.featureGates)
-                          )
-                        }"
-                    } \
-                    --kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig} \
-                    --leader-elect=${lib.boolToString cfg.leaderElect} \
-                    --secure-port=${toString cfg.port} \
-                    ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-                    ${cfg.extraOpts}
-        '';
+        ExecStart = lib.concatStringsSep " " [
+          "${top.package}/bin/kube-scheduler"
+          (lib.cli.toCommandLineShell optionFormat {
+            bind-address = cfg.address;
+            feature-gates =
+              if cfg.featureGates == { } then
+                null
+              else
+                lib.concatStringsSep "," (lib.mapAttrsToList (n: v: "${n}=${lib.boolToString v}") cfg.featureGates);
+            kubeconfig = top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig;
+            leader-elect = cfg.leaderElect;
+            secure-port = cfg.port;
+            v = cfg.verbosity;
+          })
+          cfg.extraOpts
+        ];
         WorkingDirectory = top.dataDir;
         User = "kubernetes";
         Group = "kubernetes";
