From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/nordvpn: expand nixosTests.nordvpn coverage
Date: Tue, 29 Sep 2026 14:42:25 +0000
Message-ID: <568291.patch.65b1b87b7a2b@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/65b1b87b7a2bfd108e62fa6fde7da709aa3319a4
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assert the exact capability bitmask on the running nordvpnd process
(/proc/<pid>/status), verify polkit rules, kernel modules, TUN device
access via the service's cgroup, and runtime/state directory
ownership+permissions across all four user/group config combinations.

Also cover norduserd startup through a lingering user manager without
a graphical session, and check that the user can query nordvpn status.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
Assisted-by: OpenCode (GPT-6.1 Sol, openai/gpt-6.1-sol)
---
 nixos/tests/nordvpn.nix | 161 ++++++++++++++++++++++++++++++++--------
 1 file changed, 132 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 399860472a87..ff946a33eab4 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -18,6 +18,14 @@
     in
     {
       nada = { ... }: { };
+      headless = {
+        services.nordvpn.enable = true;
+        users.users.alice = {
+          extraGroups = [ "nordvpn" ];
+          isNormalUser = true;
+          linger = true;
+        };
+      };
       basic =
         { ... }:
         lib.recursiveUpdate {
@@ -31,88 +39,174 @@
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
+        uid = self.machine.succeed(f"id -u {self.machine_user}").strip()
+        self.machine.wait_for_file(f"/run/user/{uid}/bus")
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
@@ -125,5 +219,14 @@
 
     for test_case in test_cases:
       test_case.run()
+
+    with subtest("norduserd starts without a graphical session"):
+      headless.start()
+      uid = headless.succeed("id -u alice").strip()
+      headless.wait_for_file(f"/run/user/{uid}/bus")
+      headless.wait_for_unit("norduserd.service", user=ALICE)
+      assert headless.get_unit_property("graphical-session.target", "ActiveState", user=ALICE) == "inactive"
+      headless.wait_until_succeeds("sudo -u alice nordvpn status")
+      headless.shutdown()
   '';
 }
