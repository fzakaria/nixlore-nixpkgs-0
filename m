From: "Fabian Haas" <29468630+hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Wed, 22 Oct 2025 08:24:25 +0000
Message-ID: <454484.patch.ef0a11d03e5e@nixpkgs.nixlore.dev>
In-Reply-To: <454484@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484/commits/ef0a11d03e5e334db130f5f2032403e497a28aa3
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos-containers module requires the filesystem of the Nix store to
support `idmap` via systemd when private user namespaces are used.
Currently, systemd does not support `idmap` on OverlayFS mounts.

Making the Nix store read-only inside the VM yields a raw 9p mount of
the host's Nix store, but 9p also does not support idmap. Therefore,
when private user namespaces are configured for nixos-containers,
fall back to utilizing a read-only store image.

Because creating store images increases VM startup times and consumes
considerably more disk space, do not apply this workaround if private
user namespaces are not used.

Fixes https://github.com/NixOS/nixpkgs/issues/451167
---
 .../virtualisation/nixos-containers.nix       | 30 ++++++++++++++++++-
 nixos/modules/virtualisation/qemu-vm.nix      |  3 ++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index a4e14288fbde..5a91fa14423c 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -202,7 +202,11 @@ let
       --notify-ready=yes \
       --kill-signal=SIGRTMIN+3 \
       --bind-ro=/nix/store:/nix/store$NIX_BIND_OPT \
-      ${optionalString config.nix.enable "--bind-ro=/nix/var/nix/db:/nix/var/nix/db$NIX_BIND_OPT"} \
+      ${
+        optionalString (
+          config.virtualisation.writableStore or true && config.nix.enable
+        ) "--bind-ro=/nix/var/nix/db:/nix/var/nix/db$NIX_BIND_OPT"
+      } \
       ${
         optionalString (
           config.nix.enable && config.nix.daemon.enable
@@ -1253,6 +1257,30 @@ in
           "tap"
           "tun"
         ];
+
+        # Ensure that the filesystem of the Nix store mounted inside the VM
+        # supports idmap via systemd.
+        # See https://github.com/NixOS/nixpkgs/issues/451167
+        virtualisation.vmVariant.virtualisation =
+          let
+            privateUserNamespaces = (
+              lib.any (
+                container:
+                !(lib.elem container.privateUsers [
+                  0
+                  "no"
+                  "identity"
+                ])
+              ) (lib.attrValues config.containers)
+            );
+          in
+          lib.mkIf privateUserNamespaces {
+            # systemd seems unable to apply idmap to OverlayFS
+            # See https://github.com/systemd/systemd/issues/25886
+            writableStore = false;
+            # 9p mounts do not support idmap
+            useNixStoreImage = true;
+          };
       }
     ))
   ];
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 40f9db9b7107..fb121c512985 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -742,6 +742,9 @@ in
         store.
 
         By default, this is enabled if you mount a host Nix store.
+        However, if a NixOS container inside the VM is configured
+        to use a private user namespace, it is disabled due to
+        filesystem limitations.
       '';
     };
 
