From: "BenZuckier" <ben@anterior.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: nspawn cgroup test
Date: Tue, 01 Dec 2026 02:05:58 +0000
Message-ID: <595905.patch.fe747fad019f@nixpkgs.nixlore.dev>
In-Reply-To: <595905@nixpkgs.nixlore.dev>
References: <595905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595905/commits/fe747fad019f5c26a096448860c681b05ceb676d
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/nspawn-cgroup.nix | 49 +++++++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/tests/nspawn-cgroup.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cce0adc919e6..4210c7d16888 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -199,6 +199,7 @@ in
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
     nspawn-interactive = runTest ./nixos-test-driver/nspawn-interactive.nix;
+    nspawn-cgroup = runTest ./nspawn-cgroup.nix;
     nspawn-daemon-reexec-dbus = runTest ./nspawn-daemon-reexec-dbus.nix;
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
diff --git a/nixos/tests/nspawn-cgroup.nix b/nixos/tests/nspawn-cgroup.nix
new file mode 100644
index 000000000000..089a0857db1b
--- /dev/null
+++ b/nixos/tests/nspawn-cgroup.nix
@@ -0,0 +1,49 @@
+{ ... }:
+{
+  name = "nspawn-cgroup";
+
+  containers.machine = { };
+
+  testScript = # python
+    ''
+      import os
+      import signal
+      from pathlib import Path
+
+      _, _, rel = Path("/proc/self/cgroup").read_text(encoding="utf-8").partition("0::")
+      cgroup = (
+          Path("/sys/fs/cgroup")
+          / rel.splitlines()[0].removesuffix(" (deleted)").strip().lstrip("/")
+          / "nspawn-machine"
+      )
+
+      # simulate a stale child cgroup being left behind
+      stale = cgroup / "stale"
+      stale.mkdir(parents=True)
+      assert stale.exists()
+
+      # starting the machine should cleanup any stale children
+      machine.start()
+      machine.wait_for_unit("default.target")
+      assert not stale.exists()
+
+      # check that it's running in the proper cgroup
+      assert "populated 1" in (cgroup / "cgroup.events").read_text(encoding="utf-8")
+
+      # kill a process in the container cgroup tree without clean shutdown
+      pid = None
+      for procs_file in cgroup.rglob("cgroup.procs"):
+          for line in procs_file.read_text(encoding="utf-8").splitlines():
+              if line.strip():
+                  pid = int(line)
+                  break
+          if pid is not None:
+              break
+
+      assert pid is not None, f"expected at least one PID under {cgroup}"
+      os.kill(pid, signal.SIGKILL)
+
+      machine.shutdown()
+      assert not cgroup.exists()
+    '';
+}
