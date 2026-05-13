From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tests/suricata: add NFQUEUE mode test
Date: Wed, 13 May 2026 23:57:39 +0000
Message-ID: <519957.patch.1e9ccc372ac3@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/1e9ccc372ac3e82bc37d65e8e76caccfc9132490
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/suricata/nfqueue.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 nixos/tests/suricata/nfqueue.nix

diff --git a/nixos/tests/suricata/nfqueue.nix b/nixos/tests/suricata/nfqueue.nix
new file mode 100644
index 000000000000..c9d8150228eb
--- /dev/null
+++ b/nixos/tests/suricata/nfqueue.nix
@@ -0,0 +1,52 @@
+{ lib, pkgs, ... }:
+{
+  name = "nfqueue";
+  meta.maintainers = with lib.maintainers; [ felbinger ];
+
+  imports = [ ./common.nix ];
+
+  nodes = {
+    ids = {
+      # need to put an early queue statement for suricata, so use a custom firewall.
+      networking.nftables.enable = true;
+      networking.nftables.tables.nixos-fw.enable = false;
+      networking.nftables.ruleset = ''
+        table inet default {
+          chain input {
+            type filter hook input priority filter;
+            queue flags fanout to 100 - 103
+          }
+          chain output {
+            type filter hook output priority filter;
+            queue flags fanout to 100 - 103
+          }
+        }
+      '';
+      services.suricata = {
+        enable = true;
+        netfilterQueues = [ 100 101 102 103 ];
+        settings.nfq = {
+          mode = "accept";
+          fail-open = true;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    # check that configuration has been applied correctly with suricatasc
+    with subtest("suricata configuration test"):
+        ids.wait_for_unit("suricata.service")
+        assert '4' in ids.wait_until_succeeds("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count", timeout=5)
+
+    # test detection of events based on a static ruleset (output of id command)
+    with subtest("suricata rule test"):
+        helper.wait_for_unit("nginx.service")
+        ids.wait_for_unit("suricata.service")
+
+        ids.succeed("curl http://192.168.1.1/id/")
+        assert "id check returned root [**] [Classification: Potentially Bad Traffic]" in ids.succeed("tail -n 1 /var/log/suricata/fast.log"), "Suricata didn't detect the output of id comment"
+  '';
+}
