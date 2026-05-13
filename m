From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/suricata: code quality improvements
Date: Wed, 13 May 2026 23:57:41 +0000
Message-ID: <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/0be008b7aa14412cd083cb39f72070ce22fa7aad
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optimized consecutive list of integers function implementation. Removed
redundant assertion. Replaced conditional construct with implication
operator. Removed `with` statements in option type definitions.
---
 .../services/networking/suricata/default.nix  |  24 +---
 .../services/networking/suricata/settings.nix | 122 +++++++++---------
 2 files changed, 67 insertions(+), 79 deletions(-)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 205a87e1a276..02115bb8102e 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -191,17 +191,7 @@ in
           )
         );
       netfilterQueuesSorted = builtins.sort (a: b: a < b) cfg.netfilterQueues;
-      listIsSequential =
-        l:
-        if lists.length l < 2 then
-          true
-        else
-          let
-            first = lists.head l;
-            # using tail recursively is slow
-            second = lists.head (lists.tail l);
-          in
-          second == first + 1 && listIsSequential (lists.tail l);
+      listIsConsecutive = l: l == lib.genList (lib.add (lib.head l)) (lib.length l);
     in
     mkIf cfg.enable {
       assertions = [
@@ -209,12 +199,11 @@ in
           assertion = lib.xor ((builtins.length captureInterfaces) > 0) (
             (builtins.length netfilterQueuesSorted) > 0
           );
-          message = "services.suricata.netfilterQueues is mutually exclusive with other capture modes (e.g. af-packet).";
-        }
-        {
-          assertion = (builtins.length captureInterfaces) > 0 || (builtins.length netfilterQueuesSorted) > 0;
           message = ''
-            At least one layer 2 capture interface must be configured, or `services.suricata.netfilterQueues` must be nonempty.
+            At least one layer 2 capture interface must be configured, or
+            `services.suricata.netfilterQueues` must be nonempty. Netfilter
+            capture mode is mutually exclusive with layer 2 capture modes.
+
             Layer 2 capture interfaces:
             - `services.suricata.settings.af-packet`
             - `services.suricata.settings.af-xdp`
@@ -223,8 +212,7 @@ in
           '';
         }
         {
-          assertion =
-            if builtins.length captureInterfaces == 0 then listIsSequential netfilterQueuesSorted else true;
+          assertion = builtins.length captureInterfaces == 0 -> listIsConsecutive netfilterQueuesSorted;
           message = "`services.suricata.netfilterQueues` must be consecutive (e.g. [ 5 6 7 8 ]).";
         }
       ];
diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
index 644bc40677c4..59a338eef0c7 100644
--- a/nixos/modules/services/networking/suricata/settings.nix
+++ b/nixos/modules/services/networking/suricata/settings.nix
@@ -150,7 +150,7 @@ in
             };
 
             port-groups = mkOption {
-              type = with types; nullOr (attrsOf str);
+              type = types.nullOr (types.attrsOf types.str);
               default = {
                 HTTP_PORTS = "80";
                 SHELLCODE_PORTS = "!80";
@@ -178,9 +178,8 @@ in
     };
 
     stats = mkOption {
-      type =
-        with types;
-        nullOr (submodule {
+      type = types.nullOr (
+        types.submodule {
           options = {
             enable = mkEnableOption "suricata global stats";
 
@@ -218,7 +217,8 @@ in
               '';
             };
           };
-        });
+        }
+      );
       default = null; # do not add to config unless specified
       description = ''
         Engine statistics such as packet counters, memory use counters and others can be logged in several ways. A separate text log 'stats.log' and an EVE record type 'stats' are enabled by default.
@@ -226,7 +226,7 @@ in
     };
 
     plugins = mkOption {
-      type = with types; nullOr (listOf path);
+      type = types.nullOr (types.listOf types.path);
       default = null;
       description = ''
         Plugins -- Experimental -- specify the filename for each plugin shared object.
@@ -234,18 +234,18 @@ in
     };
 
     outputs = mkOption {
-      type =
-        with types;
-        nullOr (
-          listOf (
-            attrsOf (submodule {
+      type = types.nullOr (
+        types.listOf (
+          types.attrsOf (
+            types.submodule {
               freeformType = yaml.type;
               options = {
                 enabled = mkEnableOption "<NAME>";
               };
-            })
+            }
           )
-        );
+        )
+      );
       default = null;
       example = literalExpression ''
         [
@@ -422,10 +422,9 @@ in
     };
 
     "af-packet" = mkOption {
-      type =
-        with types;
-        nullOr (
-          listOf (submodule {
+      type = types.nullOr (
+        types.listOf (
+          types.submodule {
             freeformType = yaml.type;
             options = {
               interface = mkOption {
@@ -436,8 +435,9 @@ in
                 '';
               };
             };
-          })
-        );
+          }
+        )
+      );
       default = null;
       description = ''
         Linux high speed capture support.
@@ -445,10 +445,9 @@ in
     };
 
     "af-xdp" = mkOption {
-      type =
-        with types;
-        nullOr (
-          listOf (submodule {
+      type = types.nullOr (
+        types.listOf (
+          types.submodule {
             freeformType = yaml.type;
             options = {
               interface = mkOption {
@@ -459,8 +458,9 @@ in
                 '';
               };
             };
-          })
-        );
+          }
+        )
+      );
       default = null;
       description = ''
         Linux high speed af-xdp capture support, see
@@ -469,22 +469,20 @@ in
     };
 
     "dpdk" = mkOption {
-      type =
-        with types;
-        nullOr (submodule {
+      type = types.nullOr (
+        types.submodule {
           options = {
             eal-params.proc-type = mkOption {
-              type = with types; nullOr str;
+              type = types.nullOr types.str;
               default = null;
               description = ''
                 dpdk eal-params.proc-type, see [data plane development kit docs](https://doc.dpdk.org/guides/linux_gsg/linux_eal_parameters.html#multiprocessing-related-options).
               '';
             };
             interfaces = mkOption {
-              type =
-                with types;
-                nullOr (
-                  listOf (submodule {
+              type = types.nullOr (
+                types.listOf (
+                  types.submodule {
                     freeformType = yaml.type;
                     options = {
                       interface = mkOption {
@@ -495,15 +493,17 @@ in
                         '';
                       };
                     };
-                  })
-                );
+                  }
+                )
+              );
               default = null;
               description = ''
                 See upstream docs: [docs/capture-hardware/dpdk](https://docs.suricata.io/en/suricata-7.0.7/capture-hardware/dpdk.html) and [docs/configuration/suricata-yaml.html#data-plane-development-kit-dpdk](https://docs.suricata.io/en/suricata-7.0.7/configuration/suricata-yaml.html#data-plane-development-kit-dpdk).
               '';
             };
           };
-        });
+        }
+      );
       default = null;
       description = ''
         Data Plane Development Kit is a framework for fast packet processing in data plane applications running on a wide variety of CPU architectures. DPDK's Environment Abstraction Layer (EAL) provides a generic interface to low-level resources. It is a unique way how DPDK libraries access NICs. EAL creates an API for an application to access NIC resources from the userspace level. In DPDK, packets are not retrieved via interrupt handling. Instead, the application polls the NIC for newly received packets.
@@ -515,9 +515,8 @@ in
 
     # set defaults according to upstream suricata.yaml.in
     "nfq" = mkOption {
-      type =
-        with types;
-        nullOr (submodule {
+      type = types.nullOr (
+        types.submodule {
           options = {
             mode = mkOption {
               type = types.enum [
@@ -569,7 +568,8 @@ in
               description = "Whether to accept packets if Suricata is not able to keep pace.";
             };
           };
-        });
+        }
+      );
       default = null;
       description = ''
         NFQUEUE settings, see [upstream docs](https://docs.suricata.io/en/latest/configuration/suricata-yaml.html#nfq) and [upstream defaults](https://github.com/OISF/suricata/blob/main/suricata.yaml.in). Incompatible with the layer 2 packet capture modes (af-packet, af-xdp, dpdk). Requires a queue rule in the firewall.
@@ -577,10 +577,9 @@ in
     };
 
     "pcap" = mkOption {
-      type =
-        with types;
-        nullOr (
-          listOf (submodule {
+      type = types.nullOr (
+        types.listOf (
+          types.submodule {
             freeformType = yaml.type;
             options = {
               interface = mkOption {
@@ -591,8 +590,9 @@ in
                 '';
               };
             };
-          })
-        );
+          }
+        )
+      );
       default = null;
       description = ''
         Cross platform libpcap capture support.
@@ -617,9 +617,8 @@ in
     };
 
     "app-layer" = mkOption {
-      type =
-        with types;
-        nullOr (submodule {
+      type = types.nullOr (
+        types.submodule {
           options = {
             "error-policy" = mkOption {
               type = types.enum [
@@ -639,10 +638,9 @@ in
               '';
             };
             protocols = mkOption {
-              type =
-                with types;
-                nullOr (
-                  attrsOf (submodule {
+              type = types.nullOr (
+                types.attrsOf (
+                  types.submodule {
                     freeformType = yaml.type;
                     options = {
                       enabled = mkOption {
@@ -659,15 +657,17 @@ in
                         '';
                       };
                     };
-                  })
-                );
+                  }
+                )
+              );
               default = null;
               description = ''
                 app-layer protocols, see [upstream docs](https://docs.suricata.io/en/latest/rules/app-layer.html).
               '';
             };
           };
-        });
+        }
+      );
       default = null; # do not add to config unless specified
       description = ''
         app-layer configuration, see [upstream docs](https://docs.suricata.io/en/latest/rules/app-layer.html).
@@ -703,9 +703,8 @@ in
     };
 
     "unix-command" = mkOption {
-      type =
-        with types;
-        nullOr (submodule {
+      type = types.nullOr (
+        types.submodule {
           options = {
             enabled = mkOption {
               type = types.either types.bool (types.enum [ "auto" ]);
@@ -722,7 +721,8 @@ in
               '';
             };
           };
-        });
+        }
+      );
       default = { };
       description = ''
         Unix command socket that can be used to pass commands to Suricata.
@@ -791,7 +791,7 @@ in
     };
 
     includes = mkOption {
-      type = with types; nullOr (listOf path);
+      type = types.nullOr (types.listOf types.path);
       default = null;
       description = ''
         Files to include in the suricata configuration. See
