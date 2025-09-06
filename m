From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking-interfaces: add vxlan support
Date: Sat, 06 Sep 2025 13:14:53 +0000
Message-ID: <440664.patch.62d5561c2e8f@nixpkgs.nixlore.dev>
In-Reply-To: <440664@nixpkgs.nixlore.dev>
References: <440664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440664/commits/62d5561c2e8f44a4916dc589dabae064d6b6a418
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tasks/network-interfaces-systemd.nix      | 52 +++++++++++++++++++
 nixos/modules/tasks/network-interfaces.nix    | 41 +++++++++++++++
 2 files changed, 93 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 653fafb9b216..7629bbc7f766 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -220,6 +220,58 @@ let
     )
   );
 
+  vxlanNetworks = mkMerge [
+    {
+      systemd.network = mkMerge (
+        flip mapAttrsToList cfg.vxlans (
+          name: vxlan: {
+            networks."45-${name}" = {
+              inherit name;
+              address = vxlan.address;
+            };
+            netdevs."45-${name}" = {
+              netdevConfig = {
+                Name = name;
+                Kind = "vxlan";
+              };
+              vxlanConfig = {
+                VNI = vxlan.vni;
+                Local = vxlan.local;
+                Remote = vxlan.remote;
+                DestinationPort = vxlan.port;
+                Independent = true;
+                MacLearning = true;
+              };
+            };
+          }
+        )
+      );
+    }
+    {
+      networking.firewall.allowedUDPPorts = optionals (cfg.vxlans != { }) (
+        map (vxlan: vxlan.port) (attrValues cfg.vxlans)
+      );
+
+      networking.firewall.extraInputRules = concatStringsSep "\n  " (
+        map (
+          vxlan:
+          "${
+            if (hasInfix ":" vxlan.local) then "ip6" else "ip"
+          } saddr ${vxlan.local} udp dport ${toString vxlan.port} accept"
+        ) (attrValues cfg.vxlans)
+      );
+
+      networking.firewall.extraReversePathFilterRules = concatStringsSep "\n  " (
+        map (
+          vxlan:
+          (concatStringsSep "\n  " (
+            map (addr: "${if (hasInfix ":" addr) then "ip6" else "ip"} saddr ${addr} accept") vxlan.address
+          ))
+        ) (attrValues cfg.vxlans)
+      );
+    }
+  ];
+
 in
 
 {
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 09b6cec4e7ea..51212bd2171c 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1517,6 +1517,47 @@ in
 
     };
 
+    options.networking.vxlans = lib.mkOption {
+      default = { };
+
+      example = literalExpression ''
+        {
+
+        }
+      '';
+
+      description = ''
+
+      '';
+
+      type =
+        with types;
+        attrsOf (submodule {
+          options = {
+            vni = mkOption {
+              type = types.int;
+              description = "VxLAN network identifier";
+            };
+            local = mkOption {
+              type = types.str;
+              description = "Local IP address";
+            };
+            remote = mkOption {
+              type = types.str;
+              description = "Remote IP address";
+            };
+            port = mkOption {
+              type = types.int;
+              description = "UDP port";
+            };
+            address = mkOption {
+              type = with types; listOf str;
+              description = "IP address(es)";
+            };
+          };
+        });
+    };
+
     networking.wlanInterfaces = mkOption {
       default = { };
       example = literalExpression ''
