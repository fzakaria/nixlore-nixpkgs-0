From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/cassandra: write JVM crash logs to homeDir
Date: Tue, 27 Oct 2026 19:28:51 +0000
Message-ID: <579761.patch.99dbd075e476@nixpkgs.nixlore.dev>
In-Reply-To: <579761@nixpkgs.nixlore.dev>
References: <579761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579761/commits/99dbd075e4769bdeb12161d8087890100390eb41
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HotSpot writes hs_err_pid*.log to /tmp, because the working directory
of the service is not writable, and systemd removes the private /tmp
as soon as the crash stops the unit.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/databases/cassandra.md     |  2 +-
 nixos/modules/services/databases/cassandra.nix    | 10 +++++++++-
 nixos/tests/cassandra.nix                         |  6 ++++++
 4 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4589d93c06a2..ac5cb4fffcd3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -524,6 +524,8 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
+- `services.cassandra` now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
+
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
diff --git a/nixos/modules/services/databases/cassandra.md b/nixos/modules/services/databases/cassandra.md
index 7304bc3bfeab..102c39bd203c 100644
--- a/nixos/modules/services/databases/cassandra.md
+++ b/nixos/modules/services/databases/cassandra.md
@@ -23,7 +23,7 @@ systemd removes the private {file}`/tmp` when the service stops.
 
 Diagnostic files go to these places:
 
-- JVM crash logs go to {file}`hs_err_pid<pid>.log` in the private {file}`/tmp`, which systemd removes when the crash stops the unit.
+- JVM crash logs go to {file}`hs_err_pid<pid>.log` in [](#opt-services.cassandra.homeDir).
 
 - To get heap dumps, give the JVM a directory that the `cassandra` user can write, on a file system with space for an {file}`.hprof` file as large as the heap:
   ```nix
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 4f29a11b072d..c359c7d233c2 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -98,8 +98,16 @@ let
     map (role: "${role.username} ${role.password}") cfg.jmxRoles
   );
 
+  # Ahead of jvmOpts, so that those override them.
+  defaultJvmOptions = [
+    # The working directory is not writable, so the JVM would fall back to /tmp.
+    # %% because systemd expands specifiers in Environment=.
+    "-XX:ErrorFile=${cfg.homeDir}/hs_err_pid%%p.log"
+  ];
+
   fullJvmOptions =
-    cfg.jvmOpts
+    defaultJvmOptions
+    ++ cfg.jvmOpts
     ++ [
       # Historically, we don't use a log dir, whereas the upstream scripts do
       # expect this. We override those by providing our own -Xlog:gc flag.
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index 68058153c053..cbedbc64fb8b 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -164,6 +164,12 @@ in
         cass0.wait_until_succeeds(
             "nodetool status -p ${jmxPortStr} --resolve-ip | egrep '^UN[[:space:]]+cass2'"
         )
+
+    with subtest("JVM crash log"):
+        pid = cass0.succeed("systemctl show --property MainPID --value cassandra.service").strip()
+        cass0.succeed("kill -SEGV " + pid)
+        cass0.wait_until_fails("systemctl is-active cassandra.service")
+        cass0.succeed("test -s /var/lib/cassandra/hs_err_pid" + pid + ".log")
   '';
 
   passthru = {
