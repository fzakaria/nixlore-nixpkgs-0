From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-image: add copyChannel option
Date: Wed, 14 Jan 2026 17:58:03 +0000
Message-ID: <480105.patch.65f3de3c298a@nixpkgs.nixlore.dev>
In-Reply-To: <480105@nixpkgs.nixlore.dev>
References: <480105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480105/commits/65f3de3c298a0d53852d252916ea70fce88fdede
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the `copyChannel` parameter from `make-disk-image.nix` as the
`oci.copyChannel` option.

This allows users to disable bundling the NixOS channel into OCI images,
reducing image size by ~300-400MB. This is particularly useful for
flake-based deployments where channels are not needed.

The option defaults to `true` for backwards compatibility.

Co-Authored-By: Claude Opus 4.5 <noreply@anthropic.com>
---
 nixos/modules/virtualisation/oci-image.nix   |  1 +
 nixos/modules/virtualisation/oci-options.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
index 1856b16f3d17..bdcbddd03de2 100644
--- a/nixos/modules/virtualisation/oci-image.nix
+++ b/nixos/modules/virtualisation/oci-image.nix
@@ -26,6 +26,7 @@ in
     system.build.OCIImage = import ../../lib/make-disk-image.nix {
       inherit config lib pkgs;
       inherit (config.virtualisation) diskSize;
+      inherit (cfg) copyChannel;
       name = "oci-image";
       baseName = config.image.baseName;
       configFile = ./oci-config-user.nix;
diff --git a/nixos/modules/virtualisation/oci-options.nix b/nixos/modules/virtualisation/oci-options.nix
index b8d66c0290b3..aa301d372f9e 100644
--- a/nixos/modules/virtualisation/oci-options.nix
+++ b/nixos/modules/virtualisation/oci-options.nix
@@ -27,6 +27,22 @@
           Whether the OCI instance is using EFI.
         '';
       };
+
+      copyChannel = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to copy the NixOS channel into the image.
+
+          When enabled, the nixpkgs source tree is bundled into the image at
+          `/nix/var/nix/profiles/per-user/root/channels/nixos`, allowing
+          `nix-channel`, `nixos-rebuild`, and `<nixpkgs>` to work without
+          network access.
+
+          Disable this to reduce image size by ~300-400MB, especially when
+          using flakes where channels are not needed.
+        '';
+      };
     };
   };
 }
