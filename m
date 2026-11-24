From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus/virtual-machine: drop old qemuImage builder
Date: Tue, 24 Nov 2026 14:34:18 +0000
Message-ID: <592593.patch.deb8212f8458@nixpkgs.nixlore.dev>
In-Reply-To: <592593@nixpkgs.nixlore.dev>
References: <592593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592593/commits/deb8212f8458caeef6fc51753c78e2b6b66ef263
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/incus-virtual-machine.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index 9ef00f5d2c17..248297d7e107 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -20,17 +20,13 @@ in
     ./lxc-instance-common.nix
 
     ../profiles/qemu-guest.nix
+
+    (lib.mkRemovedOptionModule [ "system" "build" "qemuImage" ] ''
+      Use `system.build.repartImage` instead.
+    '') # Added 2026-11-24
   ];
 
   config = {
-    system.build.qemuImage = import ../../lib/make-disk-image.nix {
-      inherit pkgs lib config;
-
-      partitionTableType = "efi";
-      format = "qcow2-compressed";
-      copyChannel = config.system.installer.channel.enable;
-    };
-
     system.build.repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
       nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.qemu-utils ];
 
