From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: start nspawn in the supervisor subgroup
Date: Fri, 06 Nov 2026 12:26:46 +0000
Message-ID: <583993.patch.13554e828c10@nixpkgs.nixlore.dev>
In-Reply-To: <583993@nixpkgs.nixlore.dev>
References: <583993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583993/commits/13554e828c109937b7041da262bbc31c6c515c86
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set DelegateSubgroup=supervisor on container@, as systemd's own
systemd-nspawn@.service does. With --forward-journal, nspawn forks
systemd-journal-remote before it moves itself into supervisor/, so the
helper stays in the unit's top cgroup, nspawn can't enable controllers for
payload/, and the container gets none. Podman inside then fails with
"controller `pids` is not available".

Extend containers-unified-hierarchy with a container using
--forward-journal and check both containers get pids delegated and leave
the top cgroup empty.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../modules/virtualisation/nixos-containers.nix  |  4 ++++
 nixos/tests/containers-unified-hierarchy.nix     | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index a4e14288fbde..e25fff1a1f11 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -336,6 +336,10 @@ let
 
     Slice = "machine.slice";
     Delegate = true;
+    # As in systemd-nspawn@.service: nspawn starts in supervisor/, so helpers it
+    # forks (journal-remote for --forward-journal) can't block delegating
+    # controllers to payload/.
+    DelegateSubgroup = "supervisor";
 
     # We rely on systemd-nspawn turning a SIGTERM to itself into a shutdown
     # signal (SIGRTMIN+3) for the inner container.
diff --git a/nixos/tests/containers-unified-hierarchy.nix b/nixos/tests/containers-unified-hierarchy.nix
index ecd1ee54cd4a..dfef74386894 100644
--- a/nixos/tests/containers-unified-hierarchy.nix
+++ b/nixos/tests/containers-unified-hierarchy.nix
@@ -15,6 +15,14 @@
             nix.enable = false; # disabled by default on the test's host. See all-tests.nix / tag(no-nix-by-default)
           };
         };
+        # nspawn forks journal-remote for this one before it sets up the cgroups.
+        forward-journal = {
+          autoStart = true;
+          extraFlags = [ "--forward-journal=/var/log/containers/forward-journal/" ];
+          config = {
+            nix.enable = false;
+          };
+        };
       };
     };
 
@@ -22,5 +30,13 @@
     machine.wait_for_unit("default.target")
 
     machine.succeed("echo 'stat -fc %T /sys/fs/cgroup/ | grep cgroup2fs' | nixos-container root-login test-container")
+
+    # Both containers get controllers delegated (e.g. pids, which podman needs),
+    # and nothing stays in the unit's top cgroup.
+    for name in ["test-container", "forward-journal"]:
+        machine.wait_for_unit(f"container@{name}.service")
+        cg = f"/sys/fs/cgroup/machine.slice/container@{name}.service"
+        machine.succeed(f"grep -qw pids {cg}/payload/cgroup.controllers")
+        machine.succeed(f"test -z \"$(cat {cg}/cgroup.procs)\"")
   '';
 }
