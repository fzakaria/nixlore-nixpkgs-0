From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.btrfs-autoscrub: init
Date: Thu, 03 Sep 2026 19:40:16 +0000
Message-ID: <559627.patch.6a860c7026a1@nixpkgs.nixlore.dev>
In-Reply-To: <559627@nixpkgs.nixlore.dev>
References: <559627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559627/commits/6a860c7026a1fd0ead24dafe4931c97ad5bc6263
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/btrfs-autoscrub.nix | 69 +++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/btrfs-autoscrub.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 294a9e6f9e91..d4f6cf555772 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -362,6 +362,7 @@ in
   btrbk-doas = runTest ./btrbk-doas.nix;
   btrbk-no-timer = runTest ./btrbk-no-timer.nix;
   btrbk-section-order = runTest ./btrbk-section-order.nix;
+  btrfs-autoscrub = runTest ./btrfs-autoscrub.nix;
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
diff --git a/nixos/tests/btrfs-autoscrub.nix b/nixos/tests/btrfs-autoscrub.nix
new file mode 100644
index 000000000000..e7cebda09815
--- /dev/null
+++ b/nixos/tests/btrfs-autoscrub.nix
@@ -0,0 +1,69 @@
+{ ... }:
+{
+  name = "btrfs-autoscrub";
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.emptyDiskImages = [ 128 ];
+      # test sandbox permissiveness and command line escaping
+      virtualisation.fileSystems."/home/test/btrfs autoscrub test" = {
+        fsType = "btrfs";
+        device = "/dev/vdb";
+        autoFormat = true;
+        options = [ "X-mount.mkdir" ];
+      };
+      services.btrfs.autoScrub = {
+        enable = true;
+        # test that setting the limit works
+        limit = "1G";
+      };
+    };
+
+  testScript = ''
+    def run_scrub(fs):
+      machine.start_job(f"'btrfs-scrub@{fs}.service'")
+      machine.wait_until_fails(f"systemctl --quiet is-active 'btrfs-scrub@{fs}.service'")
+      machine.fail(f"systemctl is-failed 'btrfs-scrub@{fs}.service'")
+      invocation_id = machine.succeed(
+        f"systemctl show --value -p InvocationID 'btrfs-scrub@{fs}.service'"
+      )
+      output = machine.succeed(
+        f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation_id}"
+      )
+      t.assertNotRegex(output, "(?i)warning:|error:")
+
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    fs = "/home/test/btrfs autoscrub test"
+    escaped = r"home-test-btrfs\x20autoscrub\x20test"
+
+    with subtest("Verify that the configured timers and file systems are active"):
+      machine.require_unit_state(f"{escaped}.mount", "active")
+      machine.require_unit_state(f"btrfs-scrub@{escaped}.timer", "active")
+
+    # disable timers (and possible triggered services) to prevent them
+    # from interfering with the tests
+    machine.stop_job(f"'btrfs-scrub@{escaped}.timer'")
+    machine.stop_job(f"'btrfs-scrub@{escaped}.service'")
+
+    with subtest("Verify that scrubbing works"):
+      run_scrub(escaped)
+      result = machine.succeed(f"btrfs scrub status '{fs}'")
+      t.assertRegex(result, r"Status:\s*finished")
+
+    with subtest("Verify that scrubbing causes filesystems to be mounted"):
+      machine.stop_job(f"'{escaped}.mount'")
+      run_scrub(escaped)
+      machine.require_unit_state(f"{escaped}.mount", "active")
+
+    with subtest("Verify that the service can scrub private mountpoints"):
+      machine.succeed(f"chmod 000 '{fs}'")
+      machine.succeed("chmod 000 /home/test")
+      run_scrub(escaped)
+
+    with subtest("Verify that the service can scrub device files directly"):
+      run_scrub("dev-vdb")
+  '';
+}
