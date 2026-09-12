From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: restore 9p support for darwin
Date: Sat, 12 Sep 2026 01:40:54 +0000
Message-ID: <562444.patch.a11877ed8a7e@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444/commits/a11877ed8a7eabc7c26f8b05e7dce1f334f0c883
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep virtiofs for linux, but use 9p otherwise. This restores darwin
support - which is used both for `darwin.linux-builder` and `build-vm`
nixpkgs VMs.

This patch does not restore removed options: their utility is not
immediately clear to me, and restoring the options would complicate the
code for unclear gains. Hopefully, the reduced scope also makes it more
palatable for maintainers to accept this functionality back in.
---
 nixos/modules/virtualisation/qemu-vm.nix | 91 ++++++++++++++++--------
 1 file changed, 62 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5681165a4e15..61366c3ea75f 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -24,6 +24,8 @@ let
 
   hostPkgs = cfg.host.pkgs;
 
+  useVirtiofs = hostPkgs.stdenv.hostPlatform.isLinux;
+
   consoles = lib.concatMapStringsSep " " (c: "console=${c}") cfg.qemu.consoles;
 
   driveOptions =
@@ -324,23 +326,25 @@ let
         ''
     )}
 
-    echo "Starting virtiofs daemons..."
-    NIX_VIRTIOFS_DIR=$(mktemp -d)
-    ${lib.concatLines (
-      lib.mapAttrsToList (tag: share: ''
-        ${lib.getExe hostPkgs.virtiofsd} \
-          --socket-path="$NIX_VIRTIOFS_DIR"/"${tag}" \
-          --shared-dir="${share.source}" \
-          ${if share.writable then "--writeback" else "--readonly"} \
-          --sandbox=none \
-          --seccomp=none \
-          --cache=always \
-          --no-announce-submounts \
-          --translate-uid=host:65534:0:1 \
-          --translate-gid=host:65534:0:1 \
-          &
-      '') cfg.sharedDirectories
-    )}
+    ${lib.optionalString useVirtiofs ''
+      echo "Starting virtiofs daemons..."
+      NIX_VIRTIOFS_DIR=$(mktemp -d)
+      ${lib.concatLines (
+        lib.mapAttrsToList (tag: share: ''
+          ${lib.getExe hostPkgs.virtiofsd} \
+            --socket-path="$NIX_VIRTIOFS_DIR"/"${tag}" \
+            --shared-dir="${share.source}" \
+            ${if share.writable then "--writeback" else "--readonly"} \
+            --sandbox=none \
+            --seccomp=none \
+            --cache=always \
+            --no-announce-submounts \
+            --translate-uid=host:65534:0:1 \
+            --translate-gid=host:65534:0:1 \
+            &
+        '') cfg.sharedDirectories
+      )}
+    ''}
 
     # Start QEMU.
     exec ${
@@ -437,11 +441,11 @@ in
     (mkRemovedOptionModule [
       "virtualisation"
       "msize"
-    ] "9p was replaced with virtiofs and thus this option is obsolete.")
+    ] "The 9p msize is no longer configurable.")
     (mkRemovedOptionModule [
       "virtualisation"
       "nixStore9pCache"
-    ] "9p was replaced with virtiofs and thus this option is obsolete.")
+    ] "The 9p cache mode for the Nix store is no longer configurable.")
   ];
 
   options = {
@@ -592,8 +596,9 @@ in
       };
       description = ''
         An attributes set of directories that will be shared with the
-        virtual machine using VirtFS (9P filesystem over VirtIO).
-        The attribute name will be used as the 9P mount tag.
+        virtual machine using virtiofs on Linux hosts and VirtFS (9P filesystem
+        over VirtIO) on other hosts. The attribute name will be used as the
+        mount tag.
       '';
     };
 
@@ -1278,10 +1283,20 @@ in
         "-machine memory-backend=mem0"
       ])
       (lib.flatten (
-        lib.mapAttrsToList (tag: share: [
-          "-chardev socket,id=${tag},path=$NIX_VIRTIOFS_DIR/${tag}"
-          "-device vhost-user-fs-pci,chardev=${tag},tag=${tag}"
-        ]) cfg.sharedDirectories
+        lib.mapAttrsToList (
+          tag: share:
+          if useVirtiofs then
+            [
+              "-chardev socket,id=${tag},path=$NIX_VIRTIOFS_DIR/${tag}"
+              "-device vhost-user-fs-pci,chardev=${tag},tag=${tag}"
+            ]
+          else
+            [
+              "-virtfs local,path=${share.source},security_model=none,mount_tag=${tag}${
+                lib.optionalString (!share.writable) ",readonly=on"
+              }"
+            ]
+        ) cfg.sharedDirectories
       ))
       (
         let
@@ -1373,9 +1388,20 @@ in
         name = share.target;
         value = {
           device = tag;
-          fsType = "virtiofs";
+          fsType = if useVirtiofs then "virtiofs" else "9p";
           neededForBoot = true;
-          options = lib.mkIf (!share.writable) [ "ro" ];
+          options =
+            if useVirtiofs then
+              lib.mkIf (!share.writable) [ "ro" ]
+            else
+              [
+                "trans=virtio"
+                "version=9p2000.L"
+                "msize=16384"
+                "x-systemd.requires=modprobe@9pnet_virtio.service"
+              ]
+              ++ lib.optional (tag == "nix-store") "cache=loose"
+              ++ lib.optional (!share.writable) "ro";
         };
       }) cfg.sharedDirectories)
       {
@@ -1488,8 +1514,6 @@ in
         (isEnabled "VIRTIO_PCI")
         (isEnabled "VIRTIO_NET")
         (isEnabled "EXT4_FS")
-        (isEnabled "NET_9P_VIRTIO")
-        (isEnabled "9P_FS")
         (isYes "BLK_DEV")
         (isYes "PCI")
         (isYes "NETDEVICES")
@@ -1497,6 +1521,15 @@ in
         (isYes "INET")
         (isYes "NETWORK_FILESYSTEMS")
       ]
+      ++ (
+        if useVirtiofs then
+          [ (isEnabled "VIRTIO_FS") ]
+        else
+          [
+            (isEnabled "NET_9P_VIRTIO")
+            (isEnabled "9P_FS")
+          ]
+      )
       ++ optionals (!cfg.graphics) [
         (isYes "SERIAL_8250_CONSOLE")
         (isYes "SERIAL_8250")
