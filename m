From: "Kelsey Judson" <628170+kj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: support zfs-mount-generator
Date: Thu, 07 May 2026 15:34:26 +0000
Message-ID: <517731.patch.e54ae7be91e9@nixpkgs.nixlore.dev>
In-Reply-To: <517731@nixpkgs.nixlore.dev>
References: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731/commits/e54ae7be91e9149bb3a6e2d8eb5432e199dbfafb
X-GitHub-Login: kj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix |  3 ++
 nixos/tests/zfs.nix                     | 43 +++++++++++++++++++++++++
 pkgs/os-specific/linux/zfs/generic.nix  |  2 +-
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 91df1388a191..9785fe358d7c 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -843,10 +843,13 @@ in
           cfgZfs.package
           pkgs.coreutils
           pkgs.curl
+          pkgs.diffutils
+          pkgs.findutils
           pkgs.gawk
           pkgs.gnugrep
           pkgs.gnused
           pkgs.hostname-debian
+          pkgs.logger
           pkgs.util-linux
         ];
       };
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index fc5eb975226c..6c7672ae5dba 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -314,4 +314,47 @@ in
           exit(1)
       '';
   };
+
+  zfs-mount-generator = runTest {
+    name = "zfs-mount-generator";
+    nodes.machine =
+      { ... }:
+      {
+        boot.supportedFilesystems = [ "zfs" ];
+        networking.hostId = "00000000";
+        virtualisation = {
+          emptyDiskImages = [ 4096 ];
+        };
+      };
+
+    testScript = ''
+      from datetime import timedelta
+
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed(
+          "zpool create -O mountpoint=none test /dev/vdb",
+
+          # Enable list caching for the test pool.
+          "mkdir /etc/zfs/zfs-list.cache",
+          "touch /etc/zfs/zfs-list.cache/test",
+
+          # Trigger the zedlet.
+          "zfs create -o mountpoint=/tmp/foo test/foo",
+      )
+
+      # Wait for the zedlet to update the cache with the new dataset.
+      machine.wait_until_succeeds(
+          "grep -F test/foo /etc/zfs/zfs-list.cache/test",
+          timeout=timedelta(seconds=120)
+      )
+
+      machine.succeed(
+          # Rerun systemd generators.
+          "systemctl daemon-reload",
+          "systemctl cat tmp-foo.mount | grep zfs-mount-generator",
+          "systemctl is-active tmp-foo.mount",
+      )
+    '';
+  };
 }
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index ea017985f78e..fcde556436cc 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -205,7 +205,7 @@ let
         "--with-udevdir=$(out)/lib/udev"
         "--with-systemdunitdir=$(out)/etc/systemd/system"
         "--with-systemdpresetdir=$(out)/etc/systemd/system-preset"
-        "--with-systemdgeneratordir=$(out)/lib/systemd/system-generator"
+        "--with-systemdgeneratordir=$(out)/lib/systemd/system-generators"
         "--with-mounthelperdir=$(out)/bin"
         "--libexecdir=$(out)/libexec"
         "--sysconfdir=/etc"
