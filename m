From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus/virtual-machine: add qemuImage dummy option
Date: Thu, 26 Nov 2026 10:56:14 +0000
Message-ID: <593558.patch.7d253eadc7af@nixpkgs.nixlore.dev>
In-Reply-To: <593558@nixpkgs.nixlore.dev>
References: <593558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593558/commits/7d253eadc7afa1ab295e7be5239149fb56b11334
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise existing incus VMs can't upgrade.

The problem was introduced in deb8212f8458caeef6fc51753c78e2b6b66ef263.

(cherry picked from commit 2170a0c4488b978dd05f3a9a9052ce27fddf16c8)
---
 nixos/modules/virtualisation/incus-virtual-machine.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index 248297d7e107..19a5cef45b87 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -20,12 +20,13 @@ in
     ./lxc-instance-common.nix
 
     ../profiles/qemu-guest.nix
-
-    (lib.mkRemovedOptionModule [ "system" "build" "qemuImage" ] ''
-      Use `system.build.repartImage` instead.
-    '') # Added 2026-11-24
   ];
 
+  options.system.build.qemuImage = lib.mkOption {
+    default = null;
+    description = "dummy option for backwards compatibilty. Use `system.build.repartImage` instead.";
+  }; # Added 2026-11-26
+
   config = {
     system.build.repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
       nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.qemu-utils ];
