From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/suricata: split test into several files
Date: Wed, 13 May 2026 23:57:38 +0000
Message-ID: <519957.patch.700067fd5800@nixpkgs.nixlore.dev>
In-Reply-To: <519957@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957/commits/700067fd5800c81be2ff05c23a4174242d3f70e5
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for adding a new test for Suricata in NFQUEUE mode.
---
 nixos/tests/all-tests.nix          |  2 +-
 nixos/tests/suricata.nix           | 79 ------------------------------
 nixos/tests/suricata/af-packet.nix | 32 ++++++++++++
 nixos/tests/suricata/common.nix    | 61 +++++++++++++++++++++++
 nixos/tests/suricata/default.nix   |  5 ++
 5 files changed, 99 insertions(+), 80 deletions(-)
 delete mode 100644 nixos/tests/suricata.nix
 create mode 100644 nixos/tests/suricata/af-packet.nix
 create mode 100644 nixos/tests/suricata/common.nix
 create mode 100644 nixos/tests/suricata/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e49f415dc2a1..91d6dc128280 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1556,7 +1556,7 @@ in
   sudo = runTest ./sudo.nix;
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
-  suricata = runTest ./suricata.nix;
+  suricata = import ./suricata { inherit runTest; };
   suwayomi-server = import ./suwayomi-server.nix {
     inherit runTest;
     inherit (pkgs) lib;
diff --git a/nixos/tests/suricata.nix b/nixos/tests/suricata.nix
deleted file mode 100644
index c79d0799551b..000000000000
--- a/nixos/tests/suricata.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{ lib, pkgs, ... }:
-{
-  name = "suricata";
-  meta.maintainers = with lib.maintainers; [ felbinger ];
-
-  nodes = {
-    ids = {
-      networking.interfaces.eth1 = {
-        useDHCP = false;
-        ipv4.addresses = [
-          {
-            address = "192.168.1.2";
-            prefixLength = 24;
-          }
-        ];
-      };
-
-      # disable suricata-update because this requires an Internet connection
-      systemd.services.suricata-update.enable = false;
-
-      # install suricata package to make suricatasc program available
-      environment.systemPackages = with pkgs; [ suricata ];
-
-      services.suricata = {
-        enable = true;
-        settings = {
-          vars.address-groups.HOME_NET = "192.168.1.0/24";
-          unix-command.enabled = true;
-          outputs = [ { fast.enabled = true; } ];
-          af-packet = [ { interface = "eth1"; } ];
-          classification-file = "${pkgs.suricata}/etc/suricata/classification.config";
-        };
-      };
-
-      # create suricata.rules with the rule to detect the output of the id command
-      systemd.tmpfiles.rules = [
-        ''f /var/lib/suricata/rules/suricata.rules 644 suricata suricata 0 alert ip any any -> any any (msg:"GPL ATTACK_RESPONSE id check returned root"; content:"uid=0|28|root|29|"; classtype:bad-unknown; sid:2100498; rev:7; metadata:created_at 2010_09_23, updated_at 2019_07_26;)''
-      ];
-    };
-    helper = {
-      imports = [ ../modules/profiles/minimal.nix ];
-
-      networking.interfaces.eth1 = {
-        useDHCP = false;
-        ipv4.addresses = [
-          {
-            address = "192.168.1.1";
-            prefixLength = 24;
-          }
-        ];
-      };
-
-      services.nginx = {
-        enable = true;
-        virtualHosts."localhost".locations = {
-          "/id/".return = "200 'uid=0(root) gid=0(root) groups=0(root)'";
-        };
-      };
-      networking.firewall.allowedTCPPorts = [ 80 ];
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    # check that configuration has been applied correctly with suricatasc
-    with subtest("suricata configuration test"):
-        ids.wait_for_unit("suricata.service")
-        assert '1' in ids.succeed("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count")
-
-    # test detection of events based on a static ruleset (output of id command)
-    with subtest("suricata rule test"):
-        helper.wait_for_unit("nginx.service")
-        ids.wait_for_unit("suricata.service")
-
-        ids.succeed("curl http://192.168.1.1/id/")
-        assert "id check returned root [**] [Classification: Potentially Bad Traffic]" in ids.succeed("tail -n 1 /var/log/suricata/fast.log"), "Suricata didn't detect the output of id comment"
-  '';
-}
diff --git a/nixos/tests/suricata/af-packet.nix b/nixos/tests/suricata/af-packet.nix
new file mode 100644
index 000000000000..9eaea7d4cf67
--- /dev/null
+++ b/nixos/tests/suricata/af-packet.nix
@@ -0,0 +1,32 @@
+{ lib, pkgs, ... }:
+{
+  name = "afPacket";
+  meta.maintainers = with lib.maintainers; [ felbinger ];
+
+  imports = [ ./common.nix ];
+
+  nodes = {
+    ids = {
+      services.suricata = {
+        settings.af-packet = [ { interface = "eth1"; } ];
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
+        assert '1' in ids.succeed("suricatasc -c 'iface-list' | ${pkgs.jq}/bin/jq .message.count")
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
diff --git a/nixos/tests/suricata/common.nix b/nixos/tests/suricata/common.nix
new file mode 100644
index 000000000000..11dbd7704561
--- /dev/null
+++ b/nixos/tests/suricata/common.nix
@@ -0,0 +1,61 @@
+{ lib, pkgs, ... }:
+{
+  # shared configuration module for suricata tests. it not a NixOS test by itself.
+  meta.maintainers= with lib.maintainers; [ felbinger ];
+
+  nodes = {
+    ids = {
+      networking.interfaces.eth1 = {
+        useDHCP = false;
+        ipv4.addresses = [
+          {
+            address = "192.168.1.2";
+            prefixLength = 24;
+          }
+        ];
+      };
+
+      # disable suricata-update because this requires an Internet connection
+      systemd.services.suricata-update.enable = false;
+
+      # install suricata package to make suricatasc program available
+      environment.systemPackages = with pkgs; [ suricata ];
+
+      services.suricata = {
+        enable = true;
+        settings = {
+          vars.address-groups.HOME_NET = "192.168.1.0/24";
+          unix-command.enabled = true;
+          outputs = [ { fast.enabled = true; } ];
+          classification-file = "${pkgs.suricata}/etc/suricata/classification.config";
+        };
+      };
+
+      # create suricata.rules with the rule to detect the output of the id command
+      systemd.tmpfiles.rules = [
+        ''f /var/lib/suricata/rules/suricata.rules 644 suricata suricata 0 alert ip any any -> any any (msg:"GPL ATTACK_RESPONSE id check returned root"; content:"uid=0|28|root|29|"; classtype:bad-unknown; sid:2100498; rev:7; metadata:created_at 2010_09_23, updated_at 2019_07_26;)''
+      ];
+    };
+    helper = {
+      imports = [ ../../modules/profiles/minimal.nix ];
+
+      networking.interfaces.eth1 = {
+        useDHCP = false;
+        ipv4.addresses = [
+          {
+            address = "192.168.1.1";
+            prefixLength = 24;
+          }
+        ];
+      };
+
+      services.nginx = {
+        enable = true;
+        virtualHosts."localhost".locations = {
+          "/id/".return = "200 'uid=0(root) gid=0(root) groups=0(root)'";
+        };
+      };
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+  };
+}
diff --git a/nixos/tests/suricata/default.nix b/nixos/tests/suricata/default.nix
new file mode 100644
index 000000000000..7eda08a4f815
--- /dev/null
+++ b/nixos/tests/suricata/default.nix
@@ -0,0 +1,5 @@
+{ runTest, ... }:
+{
+  afPacket = runTest ./af-packet.nix;
+  nfqueue = runTest ./nfqueue.nix;
+}
