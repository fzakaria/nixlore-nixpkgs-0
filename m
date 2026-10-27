From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/cassandra: give the service a private /tmp
Date: Tue, 27 Oct 2026 19:28:50 +0000
Message-ID: <579761.patch.64d4acfd97a2@nixpkgs.nixlore.dev>
In-Reply-To: <579761@nixpkgs.nixlore.dev>
References: <579761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579761/commits/64d4acfd97a2e17255c1cc42f44a0d16d8691592
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cassandra's own code keeps no durable or high-traffic data in
java.io.tmpdir, so this change only improves the security posture,
but at the cost of ease of accessing some diagnostic files.
JDK 11 attaches across a mount namespace only when the PID namespace
differs as well, so jcmd has to run inside the service's namespace.

The repair units only run nodetool, so they get a private /tmp too.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Fable 5.1)
---
 .../doc/manual/release-notes/rl-2611.section.md  |  2 ++
 nixos/modules/services/databases/cassandra.md    | 16 +++++++++++++---
 nixos/modules/services/databases/cassandra.nix   |  3 +++
 nixos/tests/cassandra.nix                        | 13 +++++++++++++
 4 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f64702bfee1..4589d93c06a2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -524,6 +524,8 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
+- `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
+
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
diff --git a/nixos/modules/services/databases/cassandra.md b/nixos/modules/services/databases/cassandra.md
index 7510f3405cf1..7304bc3bfeab 100644
--- a/nixos/modules/services/databases/cassandra.md
+++ b/nixos/modules/services/databases/cassandra.md
@@ -15,21 +15,31 @@ Cassandra keeps its data, commit log, saved caches and hints in subdirectories o
 
 ## Diagnostics {#module-services-cassandra-diagnostics}
 
+The service has a private {file}`/tmp`, which other processes see as {file}`/proc/<pid>/root/tmp` while the service runs, where `<pid>` is the main PID of {file}`cassandra.service`:
+```shell
+systemctl show --property MainPID --value cassandra.service
+```
+systemd removes the private {file}`/tmp` when the service stops.
+
 Diagnostic files go to these places:
 
-- JVM crash logs go to {file}`/tmp/hs_err_pid<pid>.log`.
+- JVM crash logs go to {file}`hs_err_pid<pid>.log` in the private {file}`/tmp`, which systemd removes when the crash stops the unit.
 
 - To get heap dumps, give the JVM a directory that the `cassandra` user can write, on a file system with space for an {file}`.hprof` file as large as the heap:
   ```nix
   { services.cassandra.jvmOpts = [ "-XX:HeapDumpPath=/var/lib/cassandra" ]; }
   ```
 
+- The output of the JMX operation `dumpInterArrivalTimes` goes to {file}`failuredetector-*.dat` in the private {file}`/tmp`.
+
+- Copies of commit log entries that Cassandra cannot deserialize go to {file}`mutation*dat` in the private {file}`/tmp`, and systemd removes them when the failed start stops the unit.
+
 `jcmd` is the JDK's tool to send diagnostic commands to a running JVM, for example for a thread dump, a heap dump or a Java Flight Recorder recording.
 It comes with the JDK that runs Cassandra, `services.cassandra.package.jre`.
-Run it as the `cassandra` user:
+Run it in the mount namespace of the service, as the `cassandra` user:
 ```shell
 pid=$(systemctl show --property MainPID --value cassandra.service)
-runuser -u cassandra -- jcmd "$pid" VM.version
+nsenter --target "$pid" --mount runuser -u cassandra -- jcmd "$pid" VM.version
 ```
 
 `jps` does not show Cassandra, because the {file}`conf/jvm-server.options` that comes with Cassandra sets `-XX:+PerfDisableSharedMem` to avoid GC pauses.
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index ec3dcef2d6fe..4f29a11b072d 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -512,6 +512,7 @@ in
         Group = cfg.group;
         ExecStart = "${cfg.package}/bin/cassandra -f";
         SuccessExitStatus = 143;
+        PrivateTmp = true;
       };
     };
 
@@ -523,6 +524,7 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
+        PrivateTmp = true;
         ExecStart = concatStringsSep " " (
           [
             "${cfg.package}/bin/nodetool"
@@ -552,6 +554,7 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
+        PrivateTmp = true;
         ExecStart = concatStringsSep " " (
           [
             "${cfg.package}/bin/nodetool"
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index ab6e5730fe4b..68058153c053 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -108,6 +108,19 @@ in
         cass0.wait_until_succeeds("nodetool info -p ${jmxPortStr}")
         cass0.succeed("${checkHeapLimitCommand}")
 
+    with subtest("Private /tmp"):
+        cass0.wait_for_unit("cassandra.service")
+        pid = cass0.succeed("systemctl show --property MainPID --value cassandra.service").strip()
+        cass0.succeed(
+            "[ \"$(stat -c %d:%i /tmp)\" != \"$(stat -c %d:%i /proc/" + pid + "/root/tmp)\" ]"
+        )
+        # The JDK 11 attach client writes its trigger file to its own /tmp, so we run
+        # it in the mount namespace of the service.
+        cass0.succeed(
+            "nsenter --target " + pid + " --mount"
+            + " runuser -u cassandra -- ${testPackage.jre}/bin/jcmd " + pid + " VM.version"
+        )
+
     # Check cluster interaction
     with subtest("Bring up cluster"):
         cass1.wait_for_unit("cassandra.service")
