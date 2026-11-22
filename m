From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/doc: add release notes for phpfpm hardening
Date: Sun, 22 Nov 2026 21:18:13 +0000
Message-ID: <591856.patch.99f2499c0372@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856/commits/99f2499c0372692060aae2d77d67889a9c2018d2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index f9ccb60143ba..703891c1a7b3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -627,6 +627,12 @@
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
+- The `phpfpm` pool services are much stronger hardened now, most notably:
+    - The number of capabilities the service needs was restricted to the ones phpfpm needs to start a pool. If your application does initialization in a `preStart`-hook of the `phpfpm`-service, this will likely break. Create a dedicated oneshot-unit with the correct permissions instead that starts before `phpfpm`.
+    - UMask is 0007, i.e. files are by default no longer world-readable.
+    - Allowed syscalls are restricted to [`@system-service`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#id-1.15.2.1.2.8.2).
+    - `phpfpm` still starts as root, so access to a lot of system-level resources is blocked now (e.g. clock, kernel modules, namespaces).
+
 - `services.cassandra` now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
 
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
