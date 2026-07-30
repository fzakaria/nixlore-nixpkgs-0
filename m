From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nordvpn: make more secure and robust
Date: Thu, 30 Jul 2026 15:57:02 +0000
Message-ID: <547437.patch.c1fd43f10723@nixpkgs.nixlore.dev>
In-Reply-To: <547437@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437/commits/c1fd43f107232991e7dbaa78107a862613050e43
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- shrink blast radius of a compromised nordvpnd
- ensure prerequisite kernel modules have loaded
- fix norduserd systemd user service to restart on rebuilds
- run go test recursively
- update documentation; firewall.checkReversePath defaults to "loose"

Assisted-by: Claude Code (Claude Sonnet 5)
---
 nixos/modules/services/networking/nordvpn.md  |  30 ++--
 nixos/modules/services/networking/nordvpn.nix |  35 ++++-
 nixos/tests/nordvpn.nix                       | 142 ++++++++++++++----
 pkgs/by-name/no/nordvpn/cli.nix               |  30 +++-
 4 files changed, 185 insertions(+), 52 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
index 06016098894a..2abea463e861 100644
--- a/nixos/modules/services/networking/nordvpn.md
+++ b/nixos/modules/services/networking/nordvpn.md
@@ -13,14 +13,22 @@ A minimal configuration in NixOS appears as follows:
 {
   services.nordvpn.enable = true;
   networking.firewall.enable = true;
-  networking.firewall.checkReversePath = "loose";
 }
 ```
 
-When using a firewall, set `networking.firewall.checkReversePath` to `"loose"` or `false`.
 NordVPN includes a `kill-switch` feature that blocks all packets not associated with the VPN connection.
 
-Additionally, add your user to the `nordvpn` group.
+If you prefer to use your own user and group, you can do so using
+
+```nix
+{
+  services.nordvpn.user = "SOME-USER";
+  services.nordvpn.group = "SOME-GROUP";
+}
+```
+
+Otherwise, the service creates a `nordvpn` user and group,
+in which case you should add your user to the `nordvpn` group.
 
 ```nix
 {
@@ -34,15 +42,6 @@ Additionally, add your user to the `nordvpn` group.
 }
 ```
 
-If you prefer to use your own user and group, you can do so using
-
-```nix
-{
-  services.nordvpn.user = "SOME-USER";
-  services.nordvpn.group = "SOME-GROUP";
-}
-```
-
 NordVPN provides several useful CLI commands, including:
 
 ```bash
@@ -61,5 +60,12 @@ Additionally, if you prefer to use the friendly GUI,
 nordvpn-gui
 ```
 
+Some notes on where the NixOS nordvpn service differs from upstream:
+
+- `nordvpnd` runs as an unprivileged user
+- `norduserd` spawns as a user service
+- `nordvpnd`'s systemd unit applies additional sandboxing,
+further minimizing its blast radius
+
 **Disclaimer:** NixOS currently does not support meshnet.
 Contributions welcome!
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 02c3379c89c1..493140829753 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -99,6 +99,11 @@ in
       nordvpn
     ];
 
+    boot.kernelModules = [
+      "tun" # needed by openvpn
+      "wireguard" # needed by nordlynx
+    ];
+
     systemd.services.nordvpnd = {
       after = [ "network-online.target" ];
       description = "NordVPN daemon.";
@@ -115,21 +120,40 @@ in
         ++ [ nordvpn ]
       );
       serviceConfig = {
-        # nordvpnd needs CAP_NET_ADMIN to configure network interfaces
-        AmbientCapabilities = "CAP_NET_ADMIN";
-        CapabilityBoundingSet = "CAP_NET_ADMIN";
+        # nordvpnd needs CAP_NET_ADMIN to configure network interfaces.
+        AmbientCapabilities = [
+          "CAP_NET_ADMIN"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_NET_ADMIN"
+        ];
+        DeviceAllow = [
+          "/dev/net/tun rw"
+        ];
         ExecStart = lib.getExe' nordvpn "nordvpnd";
         Group = cfg.group;
         KillMode = "process";
+        NoNewPrivileges = "yes";
         NonBlocking = true;
+        ProtectControlGroups = true;
+        ProtectSystem = "strict";
+        ReadWritePaths = "/tmp/";
         Requires = "nordvpnd.socket";
         Restart = "on-failure";
         RestartSec = 5;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = "yes";
         RuntimeDirectory = "nordvpn";
         RuntimeDirectoryMode = "0750";
         StateDirectory = "nordvpn";
         StateDirectoryMode = "0750";
         User = cfg.user;
+        WorkingDirectory = "/var/lib/nordvpn";
       };
       wantedBy = [ "default.target" ];
       wants = [ "network-online.target" ];
@@ -143,7 +167,7 @@ in
         DirectoryMode = "0750";
         NoDelay = true;
         SocketGroup = cfg.group;
-        SocketMode = "0770";
+        SocketMode = "0660";
         SocketUser = cfg.user;
       };
       wantedBy = [ "sockets.target" ];
@@ -158,10 +182,9 @@ in
         Restart = "on-failure";
         RestartSec = 5;
       };
-      wantedBy = [ "graphical-session.target" ];
+      wantedBy = [ "default.target" ];
       wants = [ "network-online.target" ];
     };
-
   };
 
   meta = {
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 399860472a87..198ae2901218 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -31,88 +31,172 @@
       userOnly =
         { ... }:
         lib.recursiveUpdate {
-          users.users.kanye = {
+          users.users.bob = {
             extraGroups = [ "nordvpn" ];
             isNormalUser = true;
           };
-          # run nordvpnd as kanye:nordvpn
+          # run nordvpnd as bob:nordvpn
           services.nordvpn = {
             enable = true;
-            user = "kanye";
+            user = "bob";
           };
-        } (commonConfig "kanye");
+        } (commonConfig "bob");
       groupOnly =
         { ... }:
         lib.recursiveUpdate {
           users.users.alice = {
-            extraGroups = [ "kanye" ];
+            extraGroups = [ "bob" ];
             isNormalUser = true;
           };
-          users.groups.kanye = { };
-          # run nordvpnd as nordvpn:kanye
+          users.groups.bob = { };
+          # run nordvpnd as nordvpn:bob
           services.nordvpn = {
             enable = true;
-            group = "kanye";
+            group = "bob";
           };
         } (commonConfig "alice");
       userAndGroup =
         { ... }:
         lib.recursiveUpdate {
-          users.users.kanye = {
-            group = "kanye";
+          users.users.bob = {
+            group = "bob";
             isNormalUser = true;
           };
-          users.groups.kanye = { };
-          # run nordvpnd as kanye:kanye
+          users.groups.bob = { };
+          # run nordvpnd as bob:bob
           services.nordvpn = {
             enable = true;
-            group = "kanye";
-            user = "kanye";
+            group = "bob";
+            user = "bob";
           };
-        } (commonConfig "kanye");
+        } (commonConfig "bob");
     };
 
   testScript = ''
+    ALICE = "alice"
+    BOB = "bob"
+    NORDVPN = "nordvpn"
+    ALLOWED = [ ALICE, BOB, NORDVPN ]
+    KERNEL_MODULES = [ "tun", "wireguard" ]
+
+    def is_in_allowed(s):
+      assert s in ALLOWED, f"{s} is not in ALLOWED"
+
     class UserGroupTestCase:
-      def __init__(self, machine, user, has_nordvpn_usr, has_nordvpn_gp):
+      def __init__(self, machine, machine_user, nordvpn_user, nordvpn_group):
         self.machine = machine
-        self.user = user
-        self.has_nordvpn_usr = has_nordvpn_usr
-        self.has_nordvpn_gp = has_nordvpn_gp
+
+        self.machine_user = machine_user
+        self.nordvpn_user = NORDVPN if nordvpn_user is None else nordvpn_user
+        self.nordvpn_group = NORDVPN if nordvpn_group is None else nordvpn_group
+
+        is_in_allowed(self.machine_user)
+        is_in_allowed(self.nordvpn_user)
+        is_in_allowed(self.nordvpn_group)
 
       def run(self):
         self.machine.start()
         self.verify_nordvpn_user()
         self.verify_nordvpn_group()
         self.verify_services()
+        self.verify_polkit_rules()
+        self.verify_kernel_modules_loaded()
+
+        # nordvpnd related tests
+        self.verify_nordvpnd_process_ownership()
+        self.verify_nordvpnd_process_capabilities()
+        self.verify_nordvpnd_can_access_tun()
+        self.verify_nordvpnd_runtime_directory()
+        self.verify_nordvpnd_state_directory()
+
         self.machine.shutdown()
 
       def verify_nordvpn_user(self):
-          if self.has_nordvpn_usr:
+          if self.nordvpn_user == NORDVPN:
             self.machine.succeed("id nordvpn")
           else:
             self.machine.fail("id nordvpn")
 
       def verify_nordvpn_group(self):
-        group_str = self.machine.succeed(f"sudo -u {self.user} groups")
+        group_str = self.machine.succeed(f"sudo -u {self.machine_user} groups")
         groups = [x.strip() for x in group_str.split(" ")]
-        if self.has_nordvpn_gp:
-          assert "nordvpn" in groups, f"nordvpn is not in {groups} but should be"
+        if self.nordvpn_group == NORDVPN:
+          assert NORDVPN in groups, f"{NORDVPN} is not in {groups} but should be"
         else:
-          assert "nordvpn" not in groups, f"nordvpn is in {groups} but should not be"
+          assert NORDVPN not in groups, f"{NORDVPN} is in {groups} but should not be"
 
       def verify_services(self):
         self.machine.wait_for_unit("nordvpnd", timeout=60)
-        self.machine.wait_for_unit("norduserd", self.user, timeout=90)
+        self.machine.wait_for_unit("norduserd", self.machine_user, timeout=90)
         # verify can talk to nordvpnd. give nordvpnd at most 5s to initialize.
         self.machine.wait_until_succeeds("nordvpn status", timeout=5)
         self.machine.succeed("nordvpn status")
 
+      def verify_polkit_rules(self):
+        rules = self.machine.succeed("cat /etc/polkit-1/rules.d/10-nixos.rules")
+        expected = f'subject.isInGroup("{self.nordvpn_group}")'
+        assert expected in rules, f"expected polkit rules to reference group {self.nordvpn_group}"
+
+      def verify_kernel_modules_loaded(self):
+        lines = self.machine.succeed("lsmod").splitlines()
+        loaded = {line.split()[0] for line in lines[1:] if line.strip()}
+        for module in KERNEL_MODULES:
+          assert module in loaded, f"expected kernel module {module} to be loaded, got {loaded}"
+
+      def verify_nordvpnd_process_ownership(self):
+        pid = self.machine.succeed("pidof nordvpnd").strip()
+        user, group = self.machine.succeed(
+          f"ps -o user=,group= -p {pid}"
+        ).strip().split()
+        assert user == self.nordvpn_user, f"expected nordvpnd to run as user {self.nordvpn_user}, got {user}"
+        assert group == self.nordvpn_group, f"expected nordvpnd to run as group {self.nordvpn_group}, got {group}"
+
+      def verify_nordvpnd_process_capabilities(self):
+        pid = self.machine.succeed("pidof nordvpnd").strip()
+        status = self.machine.succeed(f"cat /proc/{pid}/status")
+        caps = {}
+        for line in status.splitlines():
+          if line.startswith("Cap"):
+            key, value = line.split(":")
+            caps[key.strip()] = int(value.strip(), base=16)
+
+        # CAP_NET_ADMIN (bit 12)
+        expected = (1 << 12)
+        for cap_set in ["CapAmb", "CapBnd", "CapEff", "CapPrm"]:
+          assert caps[cap_set] == expected, (
+            f"expected {cap_set} to be exactly CAP_NET_ADMIN"
+            f"({expected:#x}), got {caps[cap_set]:#x}"
+          )
+
+      def verify_nordvpnd_can_access_tun(self):
+        cgroup = self.machine.get_unit_property("nordvpnd", "ControlGroup").strip()
+
+        # enter the cgroup of nordvpnd service and verify access to /dev/net/tun
+        self.machine.succeed(
+          f"sh -c 'echo $$ > /sys/fs/cgroup{cgroup}/cgroup.procs && exec 3<>/dev/net/tun'"
+        )
+
+      def verify_nordvpnd_runtime_directory(self):
+        self.__verify_group_and_permissions("/run/nordvpn", perm="750")
+
+      def verify_nordvpnd_state_directory(self):
+        self.__verify_group_and_permissions("/var/lib/nordvpn", perm="750")
+
+      def __verify_group_and_permissions(self, path, perm):
+        # has the correct group
+        actual_group, actual_perm = self.machine.succeed(
+          f"stat -c '%G %a' {path}"
+        ).strip().split()
+        assert actual_group == self.nordvpn_group, f"expected {path} group {self.nordvpn_group}, got {actual_group}"
+
+        # has correct permissions
+        assert actual_perm == perm, f"expected {path} permission {perm}, got {actual_perm}"
+
     test_cases = [
-      UserGroupTestCase(basic, "alice", has_nordvpn_usr=True,  has_nordvpn_gp=True),
-      UserGroupTestCase(userOnly, "kanye", has_nordvpn_usr=False, has_nordvpn_gp=True),
-      UserGroupTestCase(groupOnly, "alice", has_nordvpn_usr=True,  has_nordvpn_gp=False),
-      UserGroupTestCase(userAndGroup, "kanye", has_nordvpn_usr=False, has_nordvpn_gp=False),
+      UserGroupTestCase(basic, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=None),
+      UserGroupTestCase(userOnly, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=None),
+      UserGroupTestCase(groupOnly, machine_user=ALICE, nordvpn_user=None,  nordvpn_group=BOB),
+      UserGroupTestCase(userAndGroup, machine_user=BOB, nordvpn_user=BOB, nordvpn_group=BOB),
     ]
 
     # NADA
diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index 13078bf4bc64..d389e283e6bf 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -85,11 +85,31 @@ buildGoModule (finalAttrs: {
   checkPhase = ''
     runHook preCheck
 
-    go test ./cli
-    # skip tests that require network access
-    go test ./daemon -skip \
-        'TestTransports|TestH1Transport_RoundTrip|Test.*FileList_RealURL'
-    go test ./norduser
+    go test ./cli/...
+    go test ./fileshare/...
+    go test ./norduser/...
+
+    # skip tests requiring network access, root/CAP_NET_ADMIN,
+    # or network state the sandbox doesn't provide
+    # skip libtelio tests as the package lacks meshnet support
+    go test $(go list ./daemon/... | grep -v /daemon/vpn/nordlynx/libtelio) -skip \
+      'Test.*FileList_RealURL|'\
+      'TestAddAllowlistRules|'\
+      'TestAddDevice|'\
+      'TestConnectionInfo_TransferRatesShallBeProvidedOnlyForConnectedState|'\
+      'TestCustomTable|'\
+      'TestDiscoverNameserverIp|'\
+      'TestFwmarkRule|'\
+      'TestH1Transport_RoundTrip|'\
+      'TestMeshnetRuleset|'\
+      'TestMultiFwmarkRule|'\
+      'TestNetlinkManager_SetUnset|'\
+      'TestRouter_Add|'\
+      'TestSetMTU|'\
+      'TestSuppressRule|'\
+      'TestTransports|'\
+      'TestUpWGInterface|'\
+      'TestVPNRuleset'
 
     runHook postCheck
   '';
