From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: make shared directory writeback caching opt-in
Date: Tue, 13 Oct 2026 13:30:43 +0000
Message-ID: <573600.patch.8fa4304e3093@nixpkgs.nixlore.dev>
In-Reply-To: <573600@nixpkgs.nixlore.dev>
References: <573600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573600/commits/8fa4304e309354f0cd6e9dfacbbfa992e4668684
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With writeback caching, the guest ignores changes to file size and
modification time made on the host, so files edited on the host appear
truncated or stale in the guest.
---
 nixos/modules/virtualisation/qemu-vm.nix      | 21 +++++++++++++++++--
 .../run_virtiofsd_qemu/__init__.py            |  2 +-
 nixos/tests/qemu-vm-shared-directories.nix    |  5 +++--
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e62202c57065..e083d074e047 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -340,7 +340,14 @@ let
         lib.concatStringsSep " " (
           lib.mapAttrsToList (
             tag: share:
-            "${tag}:${share.source}:${share.cache}:${if share.writable then "writeback" else "readonly"}"
+            "${tag}:${share.source}:${share.cache}:${
+              if !share.writable then
+                "readonly"
+              else if share.writeback then
+                "writeback"
+              else
+                "readwrite"
+            }"
           ) cfg.sharedDirectories
         )
       } \
@@ -594,6 +601,17 @@ in
           options.writable = lib.mkEnableOption "" // {
             description = "Whether the directory is writable on the host and guest.";
           };
+          options.writeback = lib.mkEnableOption "" // {
+            description = ''
+              Whether to enable writeback caching for a writable directory.
+
+              This speeds up writes from the guest, but makes the guest trust its own cached file size and modification time over the host's.
+              Changes made on the host may then appear truncated or stale in the guest, and appends from the guest may overwrite them.
+              Only enable it if the guest is the only one writing to the directory.
+
+              Effective on Linux hosts only.
+            '';
+          };
           options.cache = mkOption {
             type = types.enum [
               "auto"
@@ -608,7 +626,6 @@ in
               For details refer to the [virtiofsd documentation](https://virtio-fs.gitlab.io/virtiofsd/doc/virtiofsd/passthrough/enum.CachePolicy.html).
 
               Effective on Linux hosts only.
-              Ignored when using VirtFS (9P) (the default on non-Linux hosts).
             '';
           };
         }
diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 1ecb3b2dece5..ab6724c8066a 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -22,7 +22,7 @@ async def virtiofsd(virtiofs_dir: Path, tag: str, source: Path, cache: str, flag
         "@virtiofsd@",
         f"--socket-path={socket_path}",
         f"--shared-dir={source.resolve()}",
-        f"--{flag}",
+        *([] if flag == "readwrite" else [f"--{flag}"]),
         "--sandbox=none",
         "--seccomp=none",
         f"--cache={cache}",
diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix
index e4286f3d95bb..58c8357a132f 100644
--- a/nixos/tests/qemu-vm-shared-directories.nix
+++ b/nixos/tests/qemu-vm-shared-directories.nix
@@ -46,11 +46,12 @@
     }]:
         with subtest(f"cache={policy} propagates host file changes to the guest as expected"):
             machine.succeed("grep before /mnt/test/hello.txt")
+            # Growing the file reveals a guest holding on to a stale size.
             with open(f"/tmp/{policy}/hello.txt", "w") as f:
-                f.write("after")
+                f.write("after, and longer than before")
             if policy == "always":
                 always.succeed("grep before /mnt/test/hello.txt")
             else:
-                machine.succeed("grep after /mnt/test/hello.txt")
+                machine.succeed("grep 'after, and longer than before' /mnt/test/hello.txt")
   '';
 }
