From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: add tls config for scheduler
Date: Sun, 07 Sep 2025 11:31:21 +0000
Message-ID: <440893.patch.47ae29544f04@nixpkgs.nixlore.dev>
In-Reply-To: <440893@nixpkgs.nixlore.dev>
References: <440893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440893/commits/47ae29544f04f64215d96d7a714f7576091b2620
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unifies the config of securePort and tls certs for
the scheduler and the controller-manager
---
 .../services/cluster/kubernetes/scheduler.nix | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index f31a92f36840..5ce4ea1d85ca 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -8,6 +8,10 @@ let
   cfg = top.scheduler;
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "services" "kubernetes" "scheduler" "port" ] [ "services" "services" "kubernetes" "scheduler" "securePort" ])
+  ];
+
   ###### interface
   options.services.kubernetes.scheduler = with lib.types; {
 
@@ -40,12 +44,24 @@ in
       default = true;
     };
 
-    port = mkOption {
-      description = lib.mdDoc "Kubernetes scheduler listening port.";
+    securePort = mkOption {
+      description = lib.mdDoc "Kubernetes scheduler secure listening port.";
       default = 10251;
       type = port;
     };
 
+    tlsCertFile = mkOption {
+      description = lib.mdDoc "Kubernetes controller-manager certificate file.";
+      default = null;
+      type = nullOr path;
+    };
+
+    tlsKeyFile = mkOption {
+      description = lib.mdDoc "Kubernetes controller-manager private key file.";
+      default = null;
+      type = nullOr path;
+    };
+
     verbosity = mkOption {
       description = lib.mdDoc ''
         Optional glog verbosity level for logging statements. See
@@ -71,7 +87,11 @@ in
             "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
           --kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig} \
           --leader-elect=${boolToString cfg.leaderElect} \
-          --secure-port=${toString cfg.port} \
+          --secure-port=${toString cfg.securePort} \
+          ${optionalString (cfg.tlsCertFile!=null)
+            "--tls-cert-file=${cfg.tlsCertFile}"} \
+          ${optionalString (cfg.tlsKeyFile!=null)
+            "--tls-private-key-file=${cfg.tlsKeyFile}"} \
           ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
           ${cfg.extraOpts}
         '';
