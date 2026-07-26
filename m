From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/kubernetes/apiserver: use lib.cli.toCommandLineShell for ExecStart
Date: Sun, 26 Jul 2026 18:39:06 +0000
Message-ID: <546028.patch.a5e62a516497@nixpkgs.nixlore.dev>
In-Reply-To: <546028@nixpkgs.nixlore.dev>
References: <546028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546028/commits/a5e62a51649741a74a746125e7b0cccd31447ce8
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5
---
 .../services/cluster/kubernetes/apiserver.nix | 126 ++++++++----------
 1 file changed, 58 insertions(+), 68 deletions(-)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index fc98a4867494..c62ac02dbff7 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -15,6 +15,14 @@ let
   apiserverServiceIP = (
     lib.concatStringsSep "." (lib.take 3 (lib.splitString "." cfg.serviceClusterIpRange)) + ".1"
   );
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
 
@@ -381,74 +389,56 @@ in
         after = [ "network.target" ];
         serviceConfig = {
           Slice = "kubernetes.slice";
-          ExecStart = ''
-            ${top.package}/bin/kube-apiserver \
-            --allow-privileged=${lib.boolToString cfg.allowPrivileged} \
-            --authorization-mode=${lib.concatStringsSep "," cfg.authorizationMode} \
-              ${lib.optionalString (lib.elem "ABAC" cfg.authorizationMode) "--authorization-policy-file=${pkgs.writeText "kube-auth-policy.jsonl" (lib.concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.authorizationPolicy)}"} \
-              ${lib.optionalString (lib.elem "Webhook" cfg.authorizationMode) "--authorization-webhook-config-file=${cfg.webhookConfig}"} \
-            --bind-address=${cfg.bindAddress} \
-            ${lib.optionalString (cfg.advertiseAddress != null) "--advertise-address=${cfg.advertiseAddress}"} \
-            ${lib.optionalString (cfg.clientCaFile != null) "--client-ca-file=${cfg.clientCaFile}"} \
-            --disable-admission-plugins=${lib.concatStringsSep "," cfg.disableAdmissionPlugins} \
-            --enable-admission-plugins=${lib.concatStringsSep "," cfg.enableAdmissionPlugins} \
-            --etcd-servers=${lib.concatStringsSep "," cfg.etcd.servers} \
-            ${lib.optionalString (cfg.etcd.caFile != null) "--etcd-cafile=${cfg.etcd.caFile}"} \
-            ${lib.optionalString (cfg.etcd.certFile != null) "--etcd-certfile=${cfg.etcd.certFile}"} \
-            ${lib.optionalString (cfg.etcd.keyFile != null) "--etcd-keyfile=${cfg.etcd.keyFile}"} \
-            ${
-              lib.optionalString (cfg.featureGates != { })
-                "--feature-gates=${
-                  (lib.concatStringsSep "," (
-                    builtins.attrValues (lib.mapAttrs (n: v: "${n}=${lib.trivial.boolToString v}") cfg.featureGates)
-                  ))
-                }"
-            } \
-            ${lib.optionalString (cfg.basicAuthFile != null) "--basic-auth-file=${cfg.basicAuthFile}"} \
-            ${
-              lib.optionalString (
-                cfg.kubeletClientCaFile != null
-              ) "--kubelet-certificate-authority=${cfg.kubeletClientCaFile}"
-            } \
-            ${
-              lib.optionalString (
-                cfg.kubeletClientCertFile != null
-              ) "--kubelet-client-certificate=${cfg.kubeletClientCertFile}"
-            } \
-            ${
-              lib.optionalString (
-                cfg.kubeletClientKeyFile != null
-              ) "--kubelet-client-key=${cfg.kubeletClientKeyFile}"
-            } \
-            ${
-              lib.optionalString (
-                cfg.preferredAddressTypes != null
-              ) "--kubelet-preferred-address-types=${cfg.preferredAddressTypes}"
-            } \
-            ${
-              lib.optionalString (
-                cfg.proxyClientCertFile != null
-              ) "--proxy-client-cert-file=${cfg.proxyClientCertFile}"
-            } \
-            ${
-              lib.optionalString (
-                cfg.proxyClientKeyFile != null
-              ) "--proxy-client-key-file=${cfg.proxyClientKeyFile}"
-            } \
-            ${lib.optionalString (cfg.runtimeConfig != "") "--runtime-config=${cfg.runtimeConfig}"} \
-            --secure-port=${toString cfg.securePort} \
-            --api-audiences=${toString cfg.apiAudiences} \
-            --service-account-issuer=${toString cfg.serviceAccountIssuer} \
-            --service-account-signing-key-file=${cfg.serviceAccountSigningKeyFile} \
-            --service-account-key-file=${cfg.serviceAccountKeyFile} \
-            --service-cluster-ip-range=${cfg.serviceClusterIpRange} \
-            --storage-backend=${cfg.storageBackend} \
-            ${lib.optionalString (cfg.tlsCertFile != null) "--tls-cert-file=${cfg.tlsCertFile}"} \
-            ${lib.optionalString (cfg.tlsKeyFile != null) "--tls-private-key-file=${cfg.tlsKeyFile}"} \
-            ${lib.optionalString (cfg.tokenAuthFile != null) "--token-auth-file=${cfg.tokenAuthFile}"} \
-            ${lib.optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-            ${cfg.extraOpts}
-          '';
+          ExecStart = lib.concatStringsSep " " [
+            "${top.package}/bin/kube-apiserver"
+            (lib.cli.toCommandLineShell optionFormat {
+              advertise-address = cfg.advertiseAddress;
+              allow-privileged = cfg.allowPrivileged;
+              api-audiences = cfg.apiAudiences;
+              authorization-mode = lib.concatStringsSep "," cfg.authorizationMode;
+              authorization-policy-file =
+                if lib.elem "ABAC" cfg.authorizationMode then
+                  pkgs.writeText "kube-auth-policy.jsonl" (
+                    lib.concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.authorizationPolicy
+                  )
+                else
+                  null;
+              authorization-webhook-config-file =
+                if lib.elem "Webhook" cfg.authorizationMode then cfg.webhookConfig else null;
+              basic-auth-file = cfg.basicAuthFile;
+              bind-address = cfg.bindAddress;
+              client-ca-file = cfg.clientCaFile;
+              disable-admission-plugins = lib.concatStringsSep "," cfg.disableAdmissionPlugins;
+              enable-admission-plugins = lib.concatStringsSep "," cfg.enableAdmissionPlugins;
+              etcd-cafile = cfg.etcd.caFile;
+              etcd-certfile = cfg.etcd.certFile;
+              etcd-keyfile = cfg.etcd.keyFile;
+              etcd-servers = lib.concatStringsSep "," cfg.etcd.servers;
+              feature-gates =
+                if cfg.featureGates == { } then
+                  null
+                else
+                  lib.concatStringsSep "," (lib.mapAttrsToList (n: v: "${n}=${lib.boolToString v}") cfg.featureGates);
+              kubelet-certificate-authority = cfg.kubeletClientCaFile;
+              kubelet-client-certificate = cfg.kubeletClientCertFile;
+              kubelet-client-key = cfg.kubeletClientKeyFile;
+              kubelet-preferred-address-types = cfg.preferredAddressTypes;
+              proxy-client-cert-file = cfg.proxyClientCertFile;
+              proxy-client-key-file = cfg.proxyClientKeyFile;
+              runtime-config = if cfg.runtimeConfig != "" then cfg.runtimeConfig else null;
+              secure-port = cfg.securePort;
+              service-account-issuer = cfg.serviceAccountIssuer;
+              service-account-key-file = cfg.serviceAccountKeyFile;
+              service-account-signing-key-file = cfg.serviceAccountSigningKeyFile;
+              service-cluster-ip-range = cfg.serviceClusterIpRange;
+              storage-backend = cfg.storageBackend;
+              tls-cert-file = cfg.tlsCertFile;
+              tls-private-key-file = cfg.tlsKeyFile;
+              token-auth-file = cfg.tokenAuthFile;
+              v = cfg.verbosity;
+            })
+            cfg.extraOpts
+          ];
           WorkingDirectory = top.dataDir;
           User = "kubernetes";
           Group = "kubernetes";
