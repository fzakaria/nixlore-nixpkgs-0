From: "Jules Lamur" <contact@juleslamur.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/qemu-vm: expose only the store closure in VMs with nix-substore
Date: Wed, 03 Jun 2026 21:51:08 +0000
Message-ID: <527752.patch.0de4d3c0a15e@nixpkgs.nixlore.dev>
In-Reply-To: <527752@nixpkgs.nixlore.dev>
References: <527752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527752/commits/0de4d3c0a15e69bfeba076436e8532098c33f742
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a new `virtualisation.mountHostNixStoreClosureOnly` boolean
option.

This option makes use of `nix-substore` to bind-mount, at runtime, the
closure of the VM in a user and mount namespace.

It is a great security / privacy improvement as a VM built this way can
no longer access the host's store.

In the future, NixOS containers could also use `nix-substore` in the same
way to improve their security.
---
 nixos/modules/virtualisation/qemu-vm.nix | 38 +++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 895c503bf558..e3681f25de80 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -339,7 +339,30 @@ let
 
     # Start virtiofsd workers.
     # Note: using --sandboxing namespace would break permissions.
-    ${lib.concatLines (lib.mapAttrsToList (tag: share: ''
+    # TODO: Use "--nix-store ${builtins.storeDir}" once its implemented
+    ${lib.concatLines (lib.mapAttrsToList (tag: share:
+    if (tag == "nix-store" && cfg.mountHostNixStoreClosureOnly) then ''
+      # For the nix-store, we use unshare to create a user namespace. That
+      # makes the store owned by nobody:nogroup (65534:65534).
+      # Some services fail to start and Nix would certainly fail at some point
+      # if we left the store that way.
+      # We use virtiofsd to translate nobody:nogroup to 0:0, so that the store
+      # files are owned by root in the guest.
+      unshare -U -m -r -- \
+        ${pkgs.nix-substore}/bin/nix-substore \
+          --mount-path "$TMPDIR/nix-substore" \
+          --closure-file "${regInfo}/store-paths" -- \
+          ${pkgs.virtiofsd}/bin/virtiofsd \
+            --socket-path "$TMPDIR/virtiofsd-${tag}.sock" \
+            --shared-dir "$TMPDIR/nix-substore" \
+            --thread-pool-size "$(nproc)" \
+            --translate-uid "host:65534:0:1" \
+            --translate-gid "host:65534:0:1" \
+            --sandbox none \
+            ${lib.optionalString share.readOnly "--readonly"} \
+            --no-announce-submounts \
+              &
+    '' else ''
       ${pkgs.virtiofsd}/bin/virtiofsd \
         --socket-path "$TMPDIR/virtiofsd-${tag}.sock" \
         --shared-dir "${share.source}" \
@@ -900,6 +923,19 @@ in
       defaultText = literalExpression "!cfg.useNixStoreImage && !cfg.useBootLoader";
       description = ''
         Mount the host Nix store as a virtiofsd mount.
+
+        Enable the option {option}`virtualisation.mountHostNixStoreClosureOnly`
+        to mount only the closure used by the VM.
+      '';
+    };
+
+    virtualisation.mountHostNixStoreClosureOnly = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Expose only the closure referenced by the VM in the Nix store mounted
+        from the host.
+        This avoids exposing store paths unrelated to the VM inside the guest.
       '';
     };
 
