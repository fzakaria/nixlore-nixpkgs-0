From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/prometheus-exporters: test IPMI sensors (lan)
Date: Fri, 18 Sep 2026 03:41:35 +0000
Message-ID: <564424.patch.2bc98dd3d1f5@nixpkgs.nixlore.dev>
In-Reply-To: <564424@nixpkgs.nixlore.dev>
References: <564424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564424/commits/2bc98dd3d1f52d232a692a038330f29b58ee0c41
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version of the test wasn't utilizing IPMI datapath, merely
checking that the exporter started.

Here, we start ipmi_sim from `openipmi` and scrape its sensor value.

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/tests/prometheus-exporters.nix | 61 +++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 527f96ef6408..eeb8645179ae 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -596,16 +596,73 @@ let
       };
 
     ipmi =
-      { ... }:
+      { pkgs, ... }:
+      let
+        exporterConfig = pkgs.writeText "ipmi-exporter.yml" ''
+          modules:
+            default:
+              user: ipmiusr
+              pass: test
+              privilege: admin
+              driver: LAN_2_0
+              timeout: 2000
+              # necessary for openipmi bmc, per ipmi-sensors(8)
+              workaround_flags:
+                - opensesspriv
+              collectors:
+                - ipmi
+        '';
+        simulatorConfig = pkgs.writeText "ipmi-simulator.conf" ''
+          name "ipmisim1"
+
+          startlan 1
+            addr 192.168.1.1 623
+            priv_limit admin
+            guid a123456789abcdefa123456789abcdef
+          endlan
+
+          user 2 true "ipmiusr" "test" admin 10
+        '';
+        simulatorCommands = "${pkgs.openipmi}/etc/ipmi/ipmisim1.emu";
+      in
       {
         exporterConfig = {
           enable = true;
+          configFile = exporterConfig;
+        };
+        metricProvider = {
+          networking.firewall.allowedUDPPorts = [ 623 ];
+          systemd.services.ipmi-simulator = {
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network.target" ];
+            preStart = ''
+              # ipmi_sim expects specific name for its SDR.
+              ${pkgs.coreutils}/bin/install -Dm600 \
+                ${pkgs.openipmi}/share/openipmi/ipmisim1.bsdr \
+                /run/ipmi-simulator/ipmi_sim/ipmisim1/sdr.20.main
+            '';
+            serviceConfig = {
+              ExecStart = ''
+                ${pkgs.openipmi}/bin/ipmi_sim -n \
+                  -c ${simulatorConfig} \
+                  -f ${simulatorCommands} \
+                  -s /run/ipmi-simulator
+              '';
+              RuntimeDirectory = "ipmi-simulator";
+            };
+          };
         };
         exporterTest = ''
+          wait_for_unit("ipmi-simulator.service")
+          wait_until_succeeds("ss -lunp | grep -F '192.168.1.1:623'")
           wait_for_unit("prometheus-ipmi-exporter.service")
           wait_for_open_port(9290)
+
+          # ipmi_sim command file sets MBTemp = 0x60 (96).
           succeed(
-            "curl -sSf http://localhost:9290/metrics | grep 'ipmi_scrape_duration_seconds'"
+            "curl -sSf 'http://localhost:9290/ipmi?target=192.168.1.1' > /tmp/ipmi-metrics",
+            "grep -F 'ipmi_up{collector=\"ipmi\"} 1' /tmp/ipmi-metrics",
+            "grep -F 'ipmi_temperature_celsius{id=\"3\",name=\"MBTemp\"} 96' /tmp/ipmi-metrics",
           )
         '';
       };
