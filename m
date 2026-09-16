From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 14:23:18 +0000
Message-ID: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
In-Reply-To: <563922@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922/commits/159ea64de6409c3ad9032c8854775383a207e396
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also sets the caching default to "auto", since this is probably what we want.
---
 nixos/modules/virtualisation/qemu-vm.nix   | 20 +++++++-
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/qemu-vm-shared-directories.nix | 56 ++++++++++++++++++++++
 3 files changed, 76 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/qemu-vm-shared-directories.nix

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3afe34f0a2a7..8446861a4ea4 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -337,7 +337,7 @@ let
             ${if share.writable then "--writeback" else "--readonly"} \
             --sandbox=none \
             --seccomp=none \
-            --cache=always \
+            --cache=${share.cache} \
             --no-announce-submounts \
             --translate-uid=host:65534:0:1 \
             --translate-gid=host:65534:0:1 \
@@ -585,6 +585,23 @@ in
           options.writable = lib.mkEnableOption "" // {
             description = "Whether the directory is writable on the host and guest.";
           };
+          options.cache = mkOption {
+            type = types.enum [
+              "auto"
+              "always"
+              "metadata"
+              "never"
+            ];
+            default = "auto";
+            description = ''
+              Cache policy for the virtiofs daemon.
+
+              For details refer to the [virtiofsd documentation](https://virtio-fs.gitlab.io/virtiofsd/doc/virtiofsd/passthrough/enum.CachePolicy.html).
+
+              Effective on Linux hosts only.
+              Ignored when using VirtFS (9P) (the default on non-Linux hosts).
+            '';
+          };
         }
       );
       default = { };
@@ -1227,6 +1244,7 @@ in
         # Always mount this to /nix/.ro-store because we never want to actually
         # write to the host Nix Store.
         target = "/nix/.ro-store";
+        cache = mkIf useVirtiofs "always";
       };
       xchg = {
         source = ''"$TMPDIR"/xchg'';
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7935904ddb11..15131bd4513e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1578,6 +1578,7 @@ in
   qemu-firmware = runTestOn [ "x86_64-linux" ] ./qemu-firmware.nix;
   qemu-vm-external-disk-image = runTest ./qemu-vm-external-disk-image.nix;
   qemu-vm-restrictnetwork = handleTest ./qemu-vm-restrictnetwork.nix { };
+  qemu-vm-shared-directories = runTest ./qemu-vm-shared-directories.nix;
   qemu-vm-store = runTest ./qemu-vm-store.nix;
   qemu-vm-volatile-root = runTest ./qemu-vm-volatile-root.nix;
   qgis = handleTest ./qgis.nix { package = pkgs.qgis; };
diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix
new file mode 100644
index 000000000000..e4286f3d95bb
--- /dev/null
+++ b/nixos/tests/qemu-vm-shared-directories.nix
@@ -0,0 +1,56 @@
+{
+  config,
+  lib,
+  ...
+}:
+{
+  name = "qemu-vm-shared-directories";
+
+  meta.maintainers = with lib.maintainers; [
+    fricklerhandwerk
+  ];
+
+  meta.platforms = lib.platforms.linux;
+
+  nodes = lib.listToAttrs (
+    map
+      (policy: {
+        name = policy;
+        value.virtualisation.sharedDirectories.test = {
+          source = "/tmp/${policy}";
+          target = "/mnt/test";
+          cache = policy;
+          writable = true;
+        };
+      })
+      [
+        "never"
+        "metadata"
+        "auto"
+        "always"
+      ]
+  );
+
+  testScript = ''
+    import os
+
+    for policy in ${with builtins; toJSON (attrNames config.nodes)}:
+        os.makedirs(f"/tmp/{policy}", exist_ok=True)
+        with open(f"/tmp/{policy}/hello.txt", "w") as f:
+            f.write("before")
+
+    start_all()
+
+    for machine, policy in [${
+      lib.concatMapStringsSep ", " (p: ''(${p}, "${p}")'') (builtins.attrNames config.nodes)
+    }]:
+        with subtest(f"cache={policy} propagates host file changes to the guest as expected"):
+            machine.succeed("grep before /mnt/test/hello.txt")
+            with open(f"/tmp/{policy}/hello.txt", "w") as f:
+                f.write("after")
+            if policy == "always":
+                always.succeed("grep before /mnt/test/hello.txt")
+            else:
+                machine.succeed("grep after /mnt/test/hello.txt")
+  '';
+}
