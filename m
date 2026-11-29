From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.nixos-test-driver.nspawn-unit-cgroup: init
Date: Sun, 29 Nov 2026 18:45:33 +0000
Message-ID: <595168.patch.7fd1174773c8@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168/commits/7fd1174773c8ead2ab28b11a37cf2be499e915fe
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, containers of a test use the same cgroup of a unit with the same name.
Add `nixosTests.nixos-test-driver.nspawn-unit-cgroup`, a test showing the issue
this causes: when the test stops the unit in one container it waits for the
processes of the other containers until `TimeoutStopSec`.
The test will only suceed at the next commit.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/tests/all-tests.nix                     |  1 +
 .../nixos-test-driver/nspawn-unit-cgroup.nix  | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/nspawn-unit-cgroup.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1a5790fe9cd5..26db0389a119 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -199,6 +199,7 @@ in
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
+    nspawn-unit-cgroup = runTest ./nixos-test-driver/nspawn-unit-cgroup.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
diff --git a/nixos/tests/nixos-test-driver/nspawn-unit-cgroup.nix b/nixos/tests/nixos-test-driver/nspawn-unit-cgroup.nix
new file mode 100644
index 000000000000..213a72cd18d4
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/nspawn-unit-cgroup.nix
@@ -0,0 +1,48 @@
+# Verify containers of a test don't share a unit's cgroup by a sleeper service.
+{ lib, ... }:
+let
+  timeoutStopSec = 30;
+  container = {
+    systemd.services.sleeper = {
+      wantedBy = [ "multi-user.target" ];
+      # The process forks, systemd will not get its main PID - like `named`.
+      serviceConfig = {
+        Type = "forking";
+        GuessMainPID = false;
+        ExecStart = "/bin/sh -c '/run/current-system/sw/bin/sleep infinity &'";
+        TimeoutStopSec = timeoutStopSec;
+      };
+    };
+  };
+in
+{
+  name = "nspawn-unit-cgroup";
+  meta.maintainers = [ ];
+
+  containers = lib.genAttrs [ "a" "b" "c" ] (_: container);
+
+  testScript = # python
+    ''
+      import time
+
+      PROCS = "/sys/fs/cgroup/system.slice/sleeper.service/cgroup.procs"
+
+      def procs(m):
+          return m.succeed(f"cat {PROCS}").split()
+
+      start_all()
+      for m in (a, b, c):
+          m.wait_for_unit("sleeper.service")
+
+      # PIDs from another namespace read as 0
+      shared = {m.name: procs(m) for m in (a, b, c)}
+      a.log(f"processes in the cgroup of sleeper.service: {shared}")
+
+      t0 = time.monotonic()
+      a.succeed("systemctl stop sleeper.service")
+      elapsed = time.monotonic() - t0
+      a.log(f"stop of sleeper.service took {elapsed:.1f} s (TimeoutStopSec=${toString timeoutStopSec})")
+
+      assert elapsed < ${toString (timeoutStopSec / 3)}, f"stop waited {elapsed:.1f} s for the processes of other containers"
+    '';
+}
