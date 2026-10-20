From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nordvpn: add meshnet support
Date: Tue, 20 Oct 2026 13:49:23 +0000
Message-ID: <576413.patch.ce7fbde3564d@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413/commits/ce7fbde3564db5cdf8fab18abcee3976baf0dc2d
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add nordlynx to firewall trustedInterfaces, grant CAP_NET_RAW
- extend the NixOS test to verify trusted interfaces and the
  new socket permissions
- update nordvpn documentation to include information regarding meshnet

Co-authored-by: novalkun <novalkun@gmail.com>
Assisted-by: Claude Code (Claude Sonnet 5)
---
 nixos/modules/services/networking/nordvpn.md  | 42 +++++++++++++--
 nixos/modules/services/networking/nordvpn.nix | 14 ++++-
 nixos/tests/nordvpn.nix                       | 54 +++++++++++++++++--
 3 files changed, 100 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
index 7a7c4b46206a..031b8fba92cc 100644
--- a/nixos/modules/services/networking/nordvpn.md
+++ b/nixos/modules/services/networking/nordvpn.md
@@ -42,16 +42,42 @@ in which case add your user to the `nordvpn` group.
 }
 ```
 
-NordVPN provides several CLI commands, including:
+To use NordVPN's Meshnet,
+declare the IP to peer mapping explicitly,
+for example via `networking.hosts`:
+
+```nix
+{
+  networking.hosts = {
+    "1.2.3.4" = [
+      "my-alias"
+      "my-nick"
+    ];
+  };
+}
+```
+
+Find the IP to peer mapping using the command
+
+```bash
+nordvpn mesh peer list
+```
+
+which also lists devices *not* present inside {file}`/etc/hosts`.
+
+NordVPN provides several useful CLI commands, including:
 
 ```bash
 nordvpn login  # Log in using an OAuth URL
 nordvpn login --token <token>  # Log in with a token from your account
 nordvpn c  # Connect to the VPN
 nordvpn c ie  # Connect to a NordVPN server in Ireland
-nordvpn d  # Disconnect from the VPN
+nordvpn set mesh on  # Turn on meshnet
+nordvpn mesh peer list  # List meshnet peers
+nordvpn fileshare list  # List incoming/outgoing file transfers
 nordvpn set protocol openvpn_tcp  # Switch to OpenVPN protocol
 nordvpn c  # Reconnect after changing protocol
+nordvpn d  # Disconnect from the VPN
 ```
 
 Additionally, if you prefer to use the GUI,
@@ -65,7 +91,13 @@ The NixOS nordvpn service includes the following security improvements:
 - `nordvpnd` runs as an unprivileged user
 - `norduserd` spawns as a user service
 - `nordvpnd`'s systemd unit applies additional sandboxing,
-further minimizing its blast radius
+  further minimizing its blast radius
+- `nordvpnd` can only *read* {file}`/etc/hosts`
+
+Additionally, the service:
+
+- adds `nordlynx` to the firewall's `trustedInterfaces`
 
-**Disclaimer:** NixOS does not support meshnet.
-Contributions welcome!
+**Disclaimer:** this module does not support nordwhisper,
+NordVPN's closed-source protocol,
+since it requires the proprietary `quench` library.
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index b9a89ac23fe5..e0fae6562fd1 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -82,6 +82,12 @@ in
     # nordvpnd uses resolved to configure dns
     services.resolved.enable = true;
 
+    networking.firewall = {
+      # encrypted tunnels with the server and with other meshnet peers
+      # can trust those
+      trustedInterfaces = [ "nordlynx" ];
+    };
+
     # policy that allows nordvpnd to configure dns
     security.polkit = {
       enable = true;
@@ -125,16 +131,19 @@ in
       );
       serviceConfig = {
         # nordvpnd needs CAP_NET_ADMIN to configure network interfaces.
+        # libtelio needs CAP_NET_RAW for ping.
         AmbientCapabilities = [
           "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
         ];
         CapabilityBoundingSet = [
           "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
         ];
         DeviceAllow = [
           "/dev/net/tun rw"
         ];
-        ExecStart = lib.getExe' nordvpn "nordvpnd";
+        ExecStart = "${lib.getExe' nordvpn "nordvpnd"} --hosts-readonly";
         Group = cfg.group;
         KillMode = "process";
         NoNewPrivileges = "yes";
@@ -179,13 +188,14 @@ in
     systemd.user.services.norduserd = {
       after = [ "network-online.target" ];
       description = "NordUserD Service";
+      unitConfig.ConditionGroup = cfg.group;
       serviceConfig = {
         ExecStart = lib.getExe' nordvpn "norduserd";
         NonBlocking = true;
         Restart = "on-failure";
         RestartSec = 5;
       };
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "graphical-session.target" ];
       wants = [ "network-online.target" ];
     };
   };
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 198ae2901218..18d9c5be17d7 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -5,6 +5,18 @@
   nodes =
     let
       commonConfig = user: {
+        # Use the nftables-based firewall backend so `verify_trusted_interfaces`
+        # can inspect a native nftables ruleset. It achieves this by checking for
+        # the "trusted interfaces" comment, which the default `iptables-nft`
+        # backend omits.
+        networking.nftables.enable = true;
+
+        # a user outside the nordvpn group.
+        users.users.mallory = {
+          isNormalUser = true;
+          linger = true;
+        };
+
         # norduserd reads DBUS_SESSION_BUS_ADDRESS which the
         # desktopManager sets on user session creation (i.e. login)
         services.xserver.enable = true;
@@ -100,6 +112,7 @@
         self.verify_nordvpn_group()
         self.verify_services()
         self.verify_polkit_rules()
+        self.verify_trusted_interfaces()
         self.verify_kernel_modules_loaded()
 
         # nordvpnd related tests
@@ -109,6 +122,11 @@
         self.verify_nordvpnd_runtime_directory()
         self.verify_nordvpnd_state_directory()
 
+        # norduserd/fileshare related tests
+        self.verify_norduserd_socket()
+        self.verify_fileshare_socket()
+        self.verify_nonmember_service()
+
         self.machine.shutdown()
 
       def verify_nordvpn_user(self):
@@ -137,6 +155,14 @@
         expected = f'subject.isInGroup("{self.nordvpn_group}")'
         assert expected in rules, f"expected polkit rules to reference group {self.nordvpn_group}"
 
+      def verify_trusted_interfaces(self):
+        ruleset = self.machine.succeed("${lib.getExe pkgs.nftables} list ruleset")
+        trusted_line = next(
+          (line for line in ruleset.splitlines() if "trusted interfaces" in line), None
+        )
+        assert trusted_line is not None, "expected a trusted interfaces rule in the nftables ruleset"
+        assert "nordlynx" in trusted_line, f"expected nordlynx to be a trusted interface, got: {trusted_line}"
+
       def verify_kernel_modules_loaded(self):
         lines = self.machine.succeed("lsmod").splitlines()
         loaded = {line.split()[0] for line in lines[1:] if line.strip()}
@@ -160,11 +186,11 @@
             key, value = line.split(":")
             caps[key.strip()] = int(value.strip(), base=16)
 
-        # CAP_NET_ADMIN (bit 12)
-        expected = (1 << 12)
+        # CAP_NET_ADMIN (bit 12) and CAP_NET_RAW (bit 13)
+        expected = (1 << 12) | (1 << 13)
         for cap_set in ["CapAmb", "CapBnd", "CapEff", "CapPrm"]:
           assert caps[cap_set] == expected, (
-            f"expected {cap_set} to be exactly CAP_NET_ADMIN"
+            f"expected {cap_set} to be exactly CAP_NET_ADMIN|CAP_NET_RAW "
             f"({expected:#x}), got {caps[cap_set]:#x}"
           )
 
@@ -182,6 +208,28 @@
       def verify_nordvpnd_state_directory(self):
         self.__verify_group_and_permissions("/var/lib/nordvpn", perm="750")
 
+      def verify_norduserd_socket(self):
+        # norduserd listens on /tmp/<uid>-norduserd.sock
+        uid = self.machine.succeed(f"id -u {self.machine_user}").strip()
+        self.__verify_group_and_permissions(f"/tmp/{uid}-norduserd.sock", perm="660")
+
+      def verify_fileshare_socket(self):
+        # fileshare is only spawned by norduserd once meshnet is enabled,
+        # which requires a logged in account. Instead, run nordfileshare directly.
+        self.machine.execute(f"sudo -u {self.machine_user} nordfileshare")
+        self.__verify_group_and_permissions("/tmp/fileshare.sock", perm="660")
+
+      def verify_nonmember_service(self):
+        uid = self.machine.succeed("id -u mallory").strip()
+        self.machine.wait_for_file(f"/run/user/{uid}/bus")
+        status, output = self.machine.systemctl("start norduserd.service", user="mallory")
+        assert status == 0, f"expected norduserd to be skipped for a non-member: {output}"
+        for prop, expected in [("ConditionResult", "no"), ("ActiveState", "inactive"), ("NRestarts", "0")]:
+          actual = self.machine.get_unit_property("norduserd.service", prop, user="mallory")
+          assert actual == expected, f"expected {prop}={expected} for a non-member, got {actual}"
+        self.machine.fail(f"test -e /tmp/{uid}-norduserd.sock")
+        self.machine.fail("sudo -u mallory nordvpn status")
+
       def __verify_group_and_permissions(self, path, perm):
         # has the correct group
         actual_group, actual_perm = self.machine.succeed(
