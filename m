From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: start each nspawn container in its own cgroup
Date: Sun, 29 Nov 2026 18:45:34 +0000
Message-ID: <595168.patch.759dd0e0a5fe@nixpkgs.nixlore.dev>
In-Reply-To: <595168@nixpkgs.nixlore.dev>
References: <595168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595168/commits/759dd0e0a5feae18d514b284f5558b22b357be0a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the `systemd-nspawn` test driver using separate cgroups, to prevent its
containers using the same name from awaiting one another on stop.
Makes `nixosTests.nixos-test-driver.nspawn-unit-cgroup` pass, with its stop now
taking 0s.

Assisted-by: Claude:claude-fable-5-2
---
 .../run-nspawn/src/run_nspawn/__init__.py     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
index bbf4edcc7cb2..666c8d32a5fa 100644
--- a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
+++ b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
@@ -155,6 +155,32 @@ def mk_veth(
             run_ip("link", "delete", host_intf_name)
 
 
+def move_to_own_cgroup(container_name: str) -> None:
+    """
+    Move the process to cgroup `nspawn-<container_name>`.
+
+    This prevents stopping the unit from awaiting the other containers'
+    processes until timeout.
+    """
+    try:
+        with open("/proc/self/cgroup") as f:
+            own = next(line[3:].strip() for line in f if line.startswith("0::"))
+    except OSError as e:
+        logger.warning("cannot read own cgroup, stay in current cgroup: %s", e)
+        return
+    except StopIteration:
+        logger.warning("no cgroup v2 hierarchy, stay in current cgroup")
+        return
+    cgroup = Path("/sys/fs/cgroup" + own.rstrip("/")) / f"nspawn-{container_name}"
+    try:
+        cgroup.mkdir(exist_ok=True)
+        (cgroup / "cgroup.procs").write_text("0")
+    except OSError as e:
+        logger.warning(
+            "cannot move to cgroup %s, stay in current cgroup: %s", cgroup, e
+        )
+
+
 def run(
     container_name: str,
     root_dir_str: str,
@@ -173,6 +199,8 @@ def run(
         f"systemd-nspawn requires root to work. You are {os.geteuid()}"
     )
 
+    move_to_own_cgroup(container_name)
+
     root_dir = Path(root_dir_str)
 
     root_dir.mkdir(parents=True, exist_ok=True)
