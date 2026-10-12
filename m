From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/{podman,docker}: test logs with the journald log driver
Date: Mon, 12 Oct 2026 11:27:43 +0000
Message-ID: <573159.patch.4180581a21e0@nixpkgs.nixlore.dev>
In-Reply-To: <573159@nixpkgs.nixlore.dev>
References: <573159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573159/commits/4180581a21e0137360fd4cb28dcea8d085dc6230
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading container logs from the journal needs a libsystemd that can read
compressed journal files.

See https://github.com/NixOS/nixpkgs/pull/569814#discussion_r4246906182
---
 nixos/tests/docker.nix         | 7 +++++++
 nixos/tests/podman/default.nix | 9 +++++++++
 2 files changed, 16 insertions(+)

diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 7d6b3c400f36..4033ef3bb92e 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -41,6 +41,13 @@
     docker.fail("sudo -u noprivs docker ps")
     docker.succeed("docker stop sleeping")
 
+    with subtest("docker logs can read compressed journal files"):
+        docker.succeed(
+            "docker run --name=journald --log-driver=journald -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/echo docker-journald-test"
+        )
+        docker.wait_until_succeeds("docker logs journald | grep docker-journald-test", timeout=30)
+        docker.succeed("docker rm journald")
+
     # Must match version 4 times to ensure client and server git commits and versions are correct
     docker.succeed('[ $(docker version | grep ${pkgs.docker.version} | wc -l) = "4" ]')
     docker.succeed("systemctl restart systemd-sysctl")
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 2f2788591574..64ca81833af9 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -203,6 +203,15 @@ import ../make-test-python.nix (
           pid = rootful.succeed("podman run --rm --init busybox readlink /proc/self").strip()
           assert pid == "2"
 
+      with subtest("podman logs can read compressed journal files"):
+          rootful.succeed(
+              "podman run --name=journald --log-driver=journald busybox echo podman-journald-test"
+          )
+          rootful.wait_until_succeeds(
+              "podman logs journald | grep podman-journald-test", timeout=30
+          )
+          rootful.succeed("podman rm journald")
+
       with subtest("aardvark-dns"):
           dns.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
           dns.succeed(
