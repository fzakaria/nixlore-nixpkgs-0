From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] systemd: add a NixOS test for nsresourced and mountfsd
Date: Sat, 03 Oct 2026 14:24:44 +0000
Message-ID: <569853.patch.7d634a56d8db@nixpkgs.nixlore.dev>
In-Reply-To: <569853@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853/commits/7d634a56d8dbb242db59e97f3c821ab073da574f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot a VM with the default (kernel-BTF-backed) systemd and verify that the
BPF LSM is active, both sockets come up, nsresourced delegates a user
namespace, and mountfsd mounts a DDI via systemd-dissect. This is the runtime
counterpart to compiling the userns-restrict/restrict-fsaccess BPF programs
against the kernel's vmlinux.h.
---
 nixos/tests/all-tests.nix                    |  1 +
 nixos/tests/systemd-nsresourced-mountfsd.nix | 68 ++++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix   |  1 +
 3 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/systemd-nsresourced-mountfsd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8349e5fd6d7a..e424ec40be68 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1862,6 +1862,7 @@ in
   systemd-no-tainted = runTest ./systemd-no-tainted.nix;
   systemd-nspawn = runTest ./systemd-nspawn.nix;
   systemd-nspawn-configfile = runTest ./systemd-nspawn-configfile.nix;
+  systemd-nsresourced-mountfsd = runTest ./systemd-nsresourced-mountfsd.nix;
   systemd-oomd = runTest ./systemd-oomd.nix;
   systemd-portabled = runTest ./systemd-portabled.nix;
   systemd-pstore = runTest ./systemd-pstore.nix;
diff --git a/nixos/tests/systemd-nsresourced-mountfsd.nix b/nixos/tests/systemd-nsresourced-mountfsd.nix
new file mode 100644
index 000000000000..e8afb3aced17
--- /dev/null
+++ b/nixos/tests/systemd-nsresourced-mountfsd.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "systemd-nsresourced-mountfsd";
+
+  meta.maintainers = with lib.maintainers; [ raitobezarius ];
+
+  nodes.machine = { config, ... }: {
+    # Currently, kernel BTF enabled systemd is not the default yet.
+    systemd.package = config.boot.kernelPackages.systemd;
+    systemd.additionalUpstreamSystemUnits = [
+      "systemd-nsresourced.socket"
+      "systemd-nsresourced.service"
+      "systemd-mountfsd.socket"
+      "systemd-mountfsd.service"
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("BPF LSM is active"):
+        lsm = machine.succeed("cat /sys/kernel/security/lsm")
+        assert "bpf" in lsm, f"BPF LSM is not active: {lsm}"
+
+    with subtest("nsresourced and mountfsd sockets are available"):
+        machine.systemctl("start systemd-nsresourced.socket systemd-mountfsd.socket")
+        machine.wait_for_unit("systemd-nsresourced.socket")
+        machine.wait_for_unit("systemd-mountfsd.socket")
+
+    with subtest("nsresourced serves its varlink interface and delegates a user namespace"):
+        machine.succeed("varlinkctl introspect /run/systemd/userdb/io.systemd.NamespaceResource")
+        machine.succeed(
+            "unshare --user varlinkctl --exec call "
+            "--push-fd=/proc/self/ns/user "
+            "/run/systemd/userdb/io.systemd.NamespaceResource "
+            "io.systemd.NamespaceResource.AllocateUserRange "
+            "'{\"name\":\"nixos-test\",\"size\":65536,\"userNamespaceFileDescriptor\":0}' "
+            "-- cat /proc/self/uid_map"
+        )
+
+    with subtest("mountfsd serves its varlink interface"):
+        machine.succeed("varlinkctl introspect /run/systemd/io.systemd.MountFileSystem")
+
+    with subtest("mountfsd mounts a DDI on behalf of a client"):
+        machine.succeed("mkdir -p /tmp/ddi-defs")
+        machine.succeed("echo '[Partition]' > /tmp/ddi-defs/10-root.conf")
+        machine.succeed("echo 'Type=root' >> /tmp/ddi-defs/10-root.conf")
+        machine.succeed("echo 'Format=ext4' >> /tmp/ddi-defs/10-root.conf")
+        machine.succeed(
+            "PATH=${pkgs.e2fsprogs}/bin:$PATH "
+            "systemd-repart --empty=create --size=64M "
+            "--definitions=/tmp/ddi-defs --offline=yes /var/tmp/ddi.raw"
+        )
+        # SYSTEMD_USE_MOUNTFSD forces systemd-dissect to go through
+        # systemd-mountfsd (and systemd-nsresourced) instead of mounting the
+        # image locally.
+        # NOTE: image-policy should be restricted but I failed to do so.
+        machine.succeed(
+            "SYSTEMD_USE_MOUNTFSD=1 systemd-dissect "
+            "--image-policy='*' --mtree /var/tmp/ddi.raw"
+        )
+  '';
+}
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4f52e3cf5e67..16b3be82a8f0 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -822,6 +822,7 @@ stdenv.mkDerivation (finalAttrs: {
           systemd
           systemd-analyze
           systemd-bpf
+          systemd-nsresourced-mountfsd
           systemd-confinement
           systemd-coredump
           systemd-cryptenroll
