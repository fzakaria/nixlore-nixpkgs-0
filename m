From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] qemu-vm and vz-vm: deduplicate erofs image creation
Date: Tue, 21 Jul 2026 11:33:54 +0000
Message-ID: <544193.patch.325e6b233175@nixpkgs.nixlore.dev>
In-Reply-To: <544193@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193/commits/325e6b23317592181bb966b7f082d3f6f797a7a4
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/erofs-store-image.nix          | 30 ++++++++++++++++++++++++
 nixos/modules/virtualisation/qemu-vm.nix | 25 ++++++--------------
 nixos/modules/virtualisation/vz-vm.nix   | 23 +++++-------------
 3 files changed, 43 insertions(+), 35 deletions(-)
 create mode 100644 nixos/lib/erofs-store-image.nix

diff --git a/nixos/lib/erofs-store-image.nix b/nixos/lib/erofs-store-image.nix
new file mode 100644
index 000000000000..bbd22c0c50a1
--- /dev/null
+++ b/nixos/lib/erofs-store-image.nix
@@ -0,0 +1,30 @@
+# Shell-script fragment that packs a Nix store closure into a read-only erofs
+# image, built on the host when the VM starts. Shared by the VM backends
+# `qemu-vm.nix` and `vz-vm.nix`
+{
+  hostPkgs,
+  # path to a file listing the store paths to pack, one per line
+  storePaths,
+  # filesystem label of the image
+  label,
+  # shell word the image is written to
+  destination,
+}:
+''
+  ${hostPkgs.gnutar}/bin/tar --create \
+    --absolute-names \
+    --verbatim-files-from \
+    --transform 'flags=rSh;s|/nix/store/||' \
+    --transform 'flags=rSh;s|~nix~case~hack~[[:digit:]]\+||g' \
+    --files-from ${storePaths} \
+    | ${hostPkgs.erofs-utils}/bin/mkfs.erofs \
+      --quiet \
+      --force-uid=0 \
+      --force-gid=0 \
+      -L ${label} \
+      -U eb176051-bd15-49b7-9e6b-462e0b467019 \
+      -T 0 \
+      --hard-dereference \
+      --tar=f \
+      ${destination}
+''
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 59645757575f..a269f6e1d115 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -172,30 +172,19 @@ let
     ${lib.optionalString (cfg.useNixStoreImage) ''
       echo "Creating Nix store image..."
 
-      ${hostPkgs.gnutar}/bin/tar --create \
-        --absolute-names \
-        --verbatim-files-from \
-        --transform 'flags=rSh;s|/nix/store/||' \
-        --transform 'flags=rSh;s|~nix~case~hack~[[:digit:]]\+||g' \
-        --files-from ${
+      ${import ../../lib/erofs-store-image.nix {
+        inherit hostPkgs;
+        storePaths = "${
           hostPkgs.closureInfo {
             rootPaths = [
               config.system.build.toplevel
               regInfo
             ];
           }
-        }/store-paths \
-        | ${hostPkgs.erofs-utils}/bin/mkfs.erofs \
-          --quiet \
-          --force-uid=0 \
-          --force-gid=0 \
-          -L ${nixStoreFilesystemLabel} \
-          -U eb176051-bd15-49b7-9e6b-462e0b467019 \
-          -T 0 \
-          --hard-dereference \
-          --tar=f \
-          "$TMPDIR"/store.img
-
+        }/store-paths";
+        label = nixStoreFilesystemLabel;
+        destination = ''"$TMPDIR"/store.img'';
+      }}
       echo "Created Nix store image."
     ''}
 
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index 61670d8f6bc4..5d1fa1a23ae2 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -323,23 +323,12 @@ in
                 # shellcheck disable=SC2064
                 trap "rm -f '$storeImageTmp'" EXIT
 
-                ${hostPkgs.gnutar}/bin/tar --create \
-                  --absolute-names \
-                  --verbatim-files-from \
-                  --transform 'flags=rSh;s|/nix/store/||' \
-                  --transform 'flags=rSh;s|~nix~case~hack~[[:digit:]]\+||g' \
-                  --files-from ${storeClosureInfo}/store-paths \
-                  | ${hostPkgs.erofs-utils}/bin/mkfs.erofs \
-                    --quiet \
-                    --force-uid=0 \
-                    --force-gid=0 \
-                    -L nix-store \
-                    -U eb176051-bd15-49b7-9e6b-462e0b467019 \
-                    -T 0 \
-                    --hard-dereference \
-                    --tar=f \
-                    "$storeImageTmp"
-
+                ${import ../../lib/erofs-store-image.nix {
+                  inherit hostPkgs;
+                  storePaths = "${storeClosureInfo}/store-paths";
+                  label = "nix-store";
+                  destination = ''"$storeImageTmp"'';
+                }}
                 mv "$storeImageTmp" "$storeImage"
                 trap - EXIT
 
