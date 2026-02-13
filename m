From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/reaction: refactor tests
Date: Fri, 13 Feb 2026 10:07:38 +0000
Message-ID: <490062.patch.94cf274c92a5@nixpkgs.nixlore.dev>
In-Reply-To: <490062@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062/commits/94cf274c92a5ca71336b90f4a6f4f407884cff18
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix            |   6 +-
 nixos/tests/reaction-firewall.nix    |  87 --------------------
 nixos/tests/reaction.nix             | 110 -------------------------
 nixos/tests/reaction/basic.nix       | 116 +++++++++++++++++++++++++++
 nixos/tests/reaction/default.nix     |   5 ++
 nixos/tests/reaction/firewall.nix    |  87 ++++++++++++++++++++
 pkgs/by-name/re/reaction/package.nix |   2 +-
 7 files changed, 213 insertions(+), 200 deletions(-)
 delete mode 100644 nixos/tests/reaction-firewall.nix
 delete mode 100644 nixos/tests/reaction.nix
 create mode 100644 nixos/tests/reaction/basic.nix
 create mode 100644 nixos/tests/reaction/default.nix
 create mode 100644 nixos/tests/reaction/firewall.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0ad508dd87ec..6261b2f02cba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1378,8 +1378,10 @@ in
   rasdaemon = runTest ./rasdaemon.nix;
   rathole = runTest ./rathole.nix;
   rauc = runTest ./rauc.nix;
-  reaction = runTest ./reaction.nix;
-  reaction-firewall = runTest ./reaction-firewall.nix;
+  reaction = import ./reaction {
+    inherit (pkgs) lib;
+    inherit runTest;
+  };
   readarr = runTest ./readarr.nix;
   readeck = runTest ./readeck.nix;
   realm = runTest ./realm.nix;
diff --git a/nixos/tests/reaction-firewall.nix b/nixos/tests/reaction-firewall.nix
deleted file mode 100644
index 9286c036a025..000000000000
--- a/nixos/tests/reaction-firewall.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-{
-  name = "reaction-firewall-interaction";
-
-  nodes.machine =
-    { config, pkgs, ... }:
-    {
-      services.reaction = {
-        enable = true;
-        stopForFirewall = true; # with this enabled restarting firewall will restart reaction
-        settingsFiles = [
-          "${pkgs.reaction}/share/examples/example.jsonnet"
-          # "${pkgs.reaction}/share/examples/example.yml" # can't specify both because conflicts
-        ];
-        runAsRoot = true;
-        settings = {
-          # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
-          # see https://reaction.ppom.me/reference.html#systemd
-          plugins.ipset.systemd = false;
-          plugins.virtual.systemd = false;
-        };
-      };
-      networking.firewall.enable = true;
-    };
-
-  testScript = # py
-    ''
-      start_all()
-
-      machine.wait_for_unit("multi-user.target")
-      machine.wait_for_unit("firewall.service")
-      machine.wait_for_unit("reaction.service")
-
-      def check_reaction_in_iptables(context = ""):
-        with subtest("check reaction chain exists"):
-          machine.sleep(3)
-          output = machine.succeed("iptables -nvL")
-          assert "reaction" in output, f"error: reaction chain missing in iptables, {context}"
-
-      check_reaction_in_iptables()
-
-      with subtest("reload firewall"):
-        machine.succeed("systemctl reload firewall")
-        output = machine.succeed("journalctl -u firewall.service --no-pager")
-        assert "ERROR" not in output, "firewall reload failed due to reaction"
-
-        check_reaction_in_iptables(context="after firewall reload")
-
-      with subtest("restart firewall"):
-        machine.succeed("systemctl restart firewall")
-        output = machine.succeed("journalctl -u reaction.service --no-pager")
-        assert "INFO stop command" in output and "INFO start command" in output, "reaction did not restart when firewall was restarted"
-
-        check_reaction_in_iptables(context="after firewall restart")
-
-      with subtest("stop reaction manually and verify chains are cleaned up"):
-        machine.succeed("systemctl stop reaction")
-        machine.sleep(3)
-        output = machine.succeed("iptables -nvL")
-        assert "reaction" not in output, "reaction chain still exists after the service was stopped"
-
-        with subtest("start reaction again and verify it works"):
-          machine.succeed("systemctl start reaction")
-          machine.wait_for_unit("reaction.service")
-
-          check_reaction_in_iptables()
-    '';
-
-  # Debug interactively with:
-  # - nix run .#nixosTests.reaction-firewall.driverInteractive -L
-  # - run_tests()
-  interactive.sshBackdoor.enable = true; # ssh -o User=root vsock%3
-  interactive.nodes.machine = _: {
-    virtualisation.graphics = false;
-  };
-
-  meta.maintainers =
-    with lib.maintainers;
-    [
-      ppom
-    ]
-    ++ lib.teams.ngi.members;
-}
diff --git a/nixos/tests/reaction.nix b/nixos/tests/reaction.nix
deleted file mode 100644
index ff20f687a7e1..000000000000
--- a/nixos/tests/reaction.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-{
-  name = "reaction";
-
-  nodes.server = _: {
-    services.reaction = {
-      enable = true;
-      stopForFirewall = false;
-      # example.jsonnet/example.yml can be copied and modified from ${pkgs.reaction}/share/examples
-      settingsFiles = [ "${pkgs.reaction}/share/examples/example.jsonnet" ];
-      runAsRoot = false;
-    };
-    services.openssh.enable = true;
-    # If not running as root you need to give the reaction user and service the proper permissions
-
-    # allows reading journal logs of processess
-    users.users.reaction.extraGroups = [ "systemd-journal" ];
-
-    # allows modifying ip firewall rules
-    systemd.services.reaction.unitConfig.ConditionCapability = "CAP_NET_ADMIN";
-    systemd.services.reaction.serviceConfig = {
-      CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
-      AmbientCapabilities = [ "CAP_NET_ADMIN" ];
-    };
-
-    users.users.nixos.isNormalUser = true; # neeeded to establish a ssh connection, by default root login is succeeding without any password
-  };
-
-  nodes.client = _: {
-    environment.systemPackages = [
-      pkgs.sshpass
-      pkgs.libressl.nc
-    ];
-  };
-
-  testScript =
-    { nodes, ... }: # py
-    ''
-      start_all()
-
-      # Wait for everything to be ready.
-      server.wait_for_unit("multi-user.target")
-      server.wait_for_unit("reaction")
-      server.wait_for_unit("sshd")
-
-      client_addr = "${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}"
-      server_addr = "${(lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address}"
-
-      # Verify there is not ban and the port is reachable from the client.
-      server.succeed(f"reaction show | grep -q {client_addr} || test $? -eq 1")
-      client.succeed(f"nc -w3 -z {server_addr} 22")
-
-      # Cause authentication failure log entries.
-      for _ in range(2):
-        client.fail(f"""
-          sshpass -p 'wrongpassword' \
-            ssh -o StrictHostKeyChecking=no \
-              -o User=nixos \
-              -o ServerAliveInterval=1 \
-              -o ServerAliveCountMax=2 \
-              {server_addr}
-        """)
-
-      # Verify there is a ban and the port is unreachable from the client.
-      server.sleep(2)
-      output = server.succeed("reaction show")
-      print(output)
-      assert client_addr in output, f"client did not get banned, {client_addr}"
-
-      client.fail(f"nc -w3 -z {server_addr} 22")
-
-      # Check that unbanning works
-      output = server.succeed("reaction flush")
-      print(output)
-
-      client.succeed(f"nc -w3 -z {server_addr} 22")
-    '';
-
-  # Debug interactively with:
-  # - nix run .#nixosTests.reaction.driverInteractive -L
-  # - run_tests()
-  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
-  # ssh -o User=root vsock%4
-  interactive.sshBackdoor.enable = true;
-
-  interactive.nodes.server =
-    { config, ... }:
-    {
-      # not needed, only for manual interactive debugging
-      virtualisation.memorySize = 4096;
-      virtualisation.graphics = false;
-      environment.systemPackages = with pkgs; [
-        btop
-        sysz
-        sshpass
-        libressl.nc
-      ];
-    };
-
-  meta.maintainers =
-    with lib.maintainers;
-    [
-      ppom
-    ]
-    ++ lib.teams.ngi.members;
-}
diff --git a/nixos/tests/reaction/basic.nix b/nixos/tests/reaction/basic.nix
new file mode 100644
index 000000000000..1001eb80ca95
--- /dev/null
+++ b/nixos/tests/reaction/basic.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  name = "reaction";
+
+  nodes.server = _: {
+    services.reaction = {
+      enable = true;
+      stopForFirewall = false;
+      # example.jsonnet or example.yml can be copied and modified from ${pkgs.reaction}/share/examples
+      settingsFiles = [ "${pkgs.reaction}/share/examples/example.jsonnet" ];
+      settings = {
+        # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
+        # see https://reaction.ppom.me/reference.html#systemd
+        plugins.ipset.systemd = false;
+        plugins.virtual.systemd = false;
+      };
+      runAsRoot = false;
+    };
+    services.openssh.enable = true;
+    # If not running as root you need to give the reaction user and service the proper permissions
+
+    # allows reading journal logs of processess
+    users.users.reaction.extraGroups = [ "systemd-journal" ];
+
+    # allows modifying ip firewall rules
+    systemd.services.reaction.unitConfig.ConditionCapability = "CAP_NET_ADMIN";
+    systemd.services.reaction.serviceConfig = {
+      CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
+      AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+    };
+
+    users.users.nixos.isNormalUser = true; # neeeded to establish a ssh connection, by default root login is succeeding without any password
+  };
+
+  nodes.client = _: {
+    environment.systemPackages = [
+      pkgs.sshpass
+      pkgs.libressl.nc
+    ];
+  };
+
+  testScript =
+    { nodes, ... }: # py
+    ''
+      start_all()
+
+      # Wait for everything to be ready.
+      server.wait_for_unit("multi-user.target")
+      server.wait_for_unit("reaction")
+      server.wait_for_unit("sshd")
+
+      client_addr = "${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}"
+      server_addr = "${(lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address}"
+
+      # Verify there is not ban and the port is reachable from the client.
+      server.succeed(f"reaction show | grep -q {client_addr} || test $? -eq 1")
+      client.succeed(f"nc -w3 -z {server_addr} 22")
+
+      # Cause authentication failure log entries.
+      for _ in range(2):
+        client.fail(f"""
+          sshpass -p 'wrongpassword' \
+            ssh -o StrictHostKeyChecking=no \
+              -o User=nixos \
+              -o ServerAliveInterval=1 \
+              -o ServerAliveCountMax=2 \
+              {server_addr}
+        """)
+
+      # Verify there is a ban and the port is unreachable from the client.
+      server.sleep(2)
+      output = server.succeed("reaction show")
+      print(output)
+      assert client_addr in output, f"client did not get banned, {client_addr}"
+
+      client.fail(f"nc -w3 -z {server_addr} 22")
+
+      # Check that unbanning works
+      output = server.succeed("reaction flush")
+      print(output)
+
+      client.succeed(f"nc -w3 -z {server_addr} 22")
+    '';
+
+  # Debug interactively with:
+  # - nix run .#nixosTests.reaction.driverInteractive -L
+  # - run_tests()
+  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
+  # ssh -o User=root vsock%4
+  interactive.sshBackdoor.enable = true;
+
+  interactive.nodes.server =
+    { config, ... }:
+    {
+      # not needed, only for manual interactive debugging
+      virtualisation.memorySize = 4096;
+      virtualisation.graphics = false;
+      environment.systemPackages = with pkgs; [
+        btop
+        sysz
+        sshpass
+        libressl.nc
+      ];
+    };
+
+  meta.maintainers =
+    with lib.maintainers;
+    [
+      ppom
+    ]
+    ++ lib.teams.ngi.members;
+}
diff --git a/nixos/tests/reaction/default.nix b/nixos/tests/reaction/default.nix
new file mode 100644
index 000000000000..e4667e9e8b1d
--- /dev/null
+++ b/nixos/tests/reaction/default.nix
@@ -0,0 +1,5 @@
+{ lib, runTest }:
+lib.recurseIntoAttrs {
+  basic = runTest ./basic.nix;
+  firewall = runTest ./firewall.nix;
+}
diff --git a/nixos/tests/reaction/firewall.nix b/nixos/tests/reaction/firewall.nix
new file mode 100644
index 000000000000..9286c036a025
--- /dev/null
+++ b/nixos/tests/reaction/firewall.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  name = "reaction-firewall-interaction";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.reaction = {
+        enable = true;
+        stopForFirewall = true; # with this enabled restarting firewall will restart reaction
+        settingsFiles = [
+          "${pkgs.reaction}/share/examples/example.jsonnet"
+          # "${pkgs.reaction}/share/examples/example.yml" # can't specify both because conflicts
+        ];
+        runAsRoot = true;
+        settings = {
+          # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
+          # see https://reaction.ppom.me/reference.html#systemd
+          plugins.ipset.systemd = false;
+          plugins.virtual.systemd = false;
+        };
+      };
+      networking.firewall.enable = true;
+    };
+
+  testScript = # py
+    ''
+      start_all()
+
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("firewall.service")
+      machine.wait_for_unit("reaction.service")
+
+      def check_reaction_in_iptables(context = ""):
+        with subtest("check reaction chain exists"):
+          machine.sleep(3)
+          output = machine.succeed("iptables -nvL")
+          assert "reaction" in output, f"error: reaction chain missing in iptables, {context}"
+
+      check_reaction_in_iptables()
+
+      with subtest("reload firewall"):
+        machine.succeed("systemctl reload firewall")
+        output = machine.succeed("journalctl -u firewall.service --no-pager")
+        assert "ERROR" not in output, "firewall reload failed due to reaction"
+
+        check_reaction_in_iptables(context="after firewall reload")
+
+      with subtest("restart firewall"):
+        machine.succeed("systemctl restart firewall")
+        output = machine.succeed("journalctl -u reaction.service --no-pager")
+        assert "INFO stop command" in output and "INFO start command" in output, "reaction did not restart when firewall was restarted"
+
+        check_reaction_in_iptables(context="after firewall restart")
+
+      with subtest("stop reaction manually and verify chains are cleaned up"):
+        machine.succeed("systemctl stop reaction")
+        machine.sleep(3)
+        output = machine.succeed("iptables -nvL")
+        assert "reaction" not in output, "reaction chain still exists after the service was stopped"
+
+        with subtest("start reaction again and verify it works"):
+          machine.succeed("systemctl start reaction")
+          machine.wait_for_unit("reaction.service")
+
+          check_reaction_in_iptables()
+    '';
+
+  # Debug interactively with:
+  # - nix run .#nixosTests.reaction-firewall.driverInteractive -L
+  # - run_tests()
+  interactive.sshBackdoor.enable = true; # ssh -o User=root vsock%3
+  interactive.nodes.machine = _: {
+    virtualisation.graphics = false;
+  };
+
+  meta.maintainers =
+    with lib.maintainers;
+    [
+      ppom
+    ]
+    ++ lib.teams.ngi.members;
+}
diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 4edea0b94ab5..b8a693d4349a 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     inherit (callPackage ./plugins { }) mkReactionPlugin plugins;
     updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) reaction reaction-firewall; };
+    tests = nixosTests.reaction;
   };
 
   meta = {
