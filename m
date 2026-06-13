From: "Lucas Fernando Cardoso Nunes" <lucasfc.nunes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: fix incomplete aggregator configuration
Date: Sat, 13 Jun 2026 20:23:01 +0000
Message-ID: <531462.patch.77f0174b28cb@nixpkgs.nixlore.dev>
In-Reply-To: <531462@nixpkgs.nixlore.dev>
References: <531462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531462/commits/77f0174b28cb085c06a54c527abfe6b850f97167
X-GitHub-Login: lucasfcnunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/apiserver.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index fc98a4867494..e12e342d7b26 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -246,6 +246,37 @@ in
         default = null;
       };
 
+      requestHeaderClientCaFile = lib.mkOption {
+        description = "Kubernetes aggregator CA file.";
+        default = top.caFile;
+        defaultText = lib.literalExpression "config.${otop.caFile}";
+        type = nullOr path;
+      };
+
+      requestHeaderAllowedNames = lib.mkOption {
+        description = "Defines which client cert CNs are trusted to act as proxies.";
+        default = [ "front-proxy-client" ];
+        type = listOf str;
+      };
+
+      requestHeaderExtraHeadersPrefix = lib.mkOption {
+        description = "Kubernetes aggregator extra headers prefix.";
+        default = "X-Remote-Extra-";
+        type = nullOr str;
+      };
+
+      requestHeaderGroupHeaders = lib.mkOption {
+        description = "Kubernetes aggregator group headers.";
+        default = "X-Remote-Group";
+        type = nullOr str;
+      };
+
+      requestHeaderUsernameHeaders = lib.mkOption {
+        description = "Kubernetes aggregator username headers.";
+        default = "X-Remote-User";
+        type = nullOr str;
+      };
+
       proxyClientCertFile = lib.mkOption {
         description = "Client certificate to use for connections to proxy.";
         default = null;
@@ -425,6 +456,31 @@ in
                 cfg.preferredAddressTypes != null
               ) "--kubelet-preferred-address-types=${cfg.preferredAddressTypes}"
             } \
+            ${
+              lib.optionalString (
+                cfg.requestHeaderClientCaFile != null
+              ) "--requestheader-client-ca-file=${cfg.requestHeaderClientCaFile}"
+            } \
+            ${
+              lib.optionalString (
+                cfg.requestHeaderAllowedNames != [ ]
+              ) "--requestheader-allowed-names=${lib.concatStringsSep "," cfg.requestHeaderAllowedNames}"
+            } \
+            ${
+              lib.optionalString (
+                cfg.requestHeaderExtraHeadersPrefix != null
+              ) "--requestheader-extra-headers-prefix=${cfg.requestHeaderExtraHeadersPrefix}"
+            } \
+            ${
+              lib.optionalString (
+                cfg.requestHeaderGroupHeaders != null
+              ) "--requestheader-group-headers=${cfg.requestHeaderGroupHeaders}"
+            } \
+            ${
+              lib.optionalString (
+                cfg.requestHeaderUsernameHeaders != null
+              ) "--requestheader-username-headers=${cfg.requestHeaderUsernameHeaders}"
+            } \
             ${
               lib.optionalString (
                 cfg.proxyClientCertFile != null
