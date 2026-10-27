From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/cassandra: add a manual chapter
Date: Tue, 27 Oct 2026 19:28:48 +0000
Message-ID: <579761.patch.eb4e2236c40a@nixpkgs.nixlore.dev>
In-Reply-To: <579761@nixpkgs.nixlore.dev>
References: <579761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579761/commits/eb4e2236c40a4833bd1e07285a33a477d44c2b09
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/redirects.json               |  6 ++++
 nixos/modules/services/databases/cassandra.md | 35 +++++++++++++++++++
 .../modules/services/databases/cassandra.nix  |  1 +
 3 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/services/databases/cassandra.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 47c42a300379..a4d0a93d24f4 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1747,6 +1747,12 @@
   "module-services-flatpak": [
     "index.html#module-services-flatpak"
   ],
+  "module-services-cassandra": [
+    "index.html#module-services-cassandra"
+  ],
+  "module-services-cassandra-diagnostics": [
+    "index.html#module-services-cassandra-diagnostics"
+  ],
   "module-services-tigerbeetle": [
     "index.html#module-services-tigerbeetle"
   ],
diff --git a/nixos/modules/services/databases/cassandra.md b/nixos/modules/services/databases/cassandra.md
new file mode 100644
index 000000000000..7510f3405cf1
--- /dev/null
+++ b/nixos/modules/services/databases/cassandra.md
@@ -0,0 +1,35 @@
+# Apache Cassandra {#module-services-cassandra}
+
+*Source:* {file}`modules/services/databases/cassandra.nix`
+
+*Upstream documentation:* <https://cassandra.apache.org/doc/latest/>
+
+Apache Cassandra is a distributed, wide-column NoSQL database.
+
+To enable Cassandra, add the following to your {file}`configuration.nix`:
+```nix
+{ services.cassandra.enable = true; }
+```
+
+Cassandra keeps its data, commit log, saved caches and hints in subdirectories of [](#opt-services.cassandra.homeDir), {file}`/var/lib/cassandra` by default.
+
+## Diagnostics {#module-services-cassandra-diagnostics}
+
+Diagnostic files go to these places:
+
+- JVM crash logs go to {file}`/tmp/hs_err_pid<pid>.log`.
+
+- To get heap dumps, give the JVM a directory that the `cassandra` user can write, on a file system with space for an {file}`.hprof` file as large as the heap:
+  ```nix
+  { services.cassandra.jvmOpts = [ "-XX:HeapDumpPath=/var/lib/cassandra" ]; }
+  ```
+
+`jcmd` is the JDK's tool to send diagnostic commands to a running JVM, for example for a thread dump, a heap dump or a Java Flight Recorder recording.
+It comes with the JDK that runs Cassandra, `services.cassandra.package.jre`.
+Run it as the `cassandra` user:
+```shell
+pid=$(systemctl show --property MainPID --value cassandra.service)
+runuser -u cassandra -- jcmd "$pid" VM.version
+```
+
+`jps` does not show Cassandra, because the {file}`conf/jvm-server.options` that comes with Cassandra sets `-XX:+PerfDisableSharedMem` to avoid GC pauses.
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 845cc2669555..ec3dcef2d6fe 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -573,5 +573,6 @@ in
     };
   };
 
+  meta.doc = ./cassandra.md;
   meta.maintainers = with lib.maintainers; [ roberth ];
 }
