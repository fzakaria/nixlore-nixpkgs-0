From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/suricata: add submodule option for "nfq" setting
Date: Wed, 13 May 2026 23:57:36 +0000
Message-ID: <519957.patch.e7cb3cf0348a@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/e7cb3cf0348a68c8b95f2bbe40136ec0a03be8b0
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/suricata/settings.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
index 438de696e120..b607840012d7 100644
--- a/nixos/modules/services/networking/suricata/settings.nix
+++ b/nixos/modules/services/networking/suricata/settings.nix
@@ -513,6 +513,56 @@ in
       '';
     };
 
+    # set defaults according to upstream suricata.yaml.in
+    "nfq" = mkOption {
+      type =
+        with types;
+        nullOr (submodule {
+          options = {
+            mode = mkOption {
+              type = types.enum [
+                "accept"
+                "repeat"
+                "route"
+              ];
+              default = "accept";
+            };
+            repeat-mark = mkOption {
+              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              default = 1;
+            };
+            repeat-mask = mkOption {
+              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              default = 1;
+            };
+            bypass-mark = mkOption {
+              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              default = 1;
+            };
+            bypass-mask = mkOption {
+              type = types.either types.ints.u32 (types.coercedTo (types.str lib.fromHexString types.ints.u32));
+              default = 1;
+            };
+            route-queue = mkOption {
+              type = types.ints.u16;
+              default = 2;
+            };
+            batchcount = mkOption {
+              type = types.int;
+              default = 1;
+            };
+            fail-open = mkOption {
+              type = types.bool;
+              default = true;
+            };
+          };
+        });
+      default = null;
+      description = ''
+        NFQUEUE settings, see [upstream docs](https://docs.suricata.io/en/latest/configuration/suricata-yaml.html#nfq) and [upstream defaults](https://github.com/OISF/suricata/blob/main/suricata.yaml.in). Incompatible with the layer 2 packet capture modes (af-packet, af-xdp, dpdk). Requires a queue rule in the firewall.
+      '';
+    };
+
     "pcap" = mkOption {
       type =
         with types;
