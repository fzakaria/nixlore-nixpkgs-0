From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] nixos/kernel: guard hardware.deviceTree.package read with options check
Date: Tue, 07 Apr 2026 18:20:08 +0000
Message-ID: <507676.patch.2d3cbb28564a@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/2d3cbb28564acb70235dbd261315d21a0967c815
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the dtbs symlink step evaluate when device-tree.nix is not loaded.
When present, the real declared default is evaluated; when absent, the
symlink is not created.
---
 nixos/modules/system/boot/kernel.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 6a9ec9571391..d9a40c70f8f4 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -402,7 +403,7 @@ in
 
           ln -s ${kernelPath} $out/kernel
           ln -s ${config.system.modulesTree} $out/kernel-modules
-          ${optionalString (config.hardware.deviceTree.package != null) ''
+          ${optionalString (options ? hardware.deviceTree && config.hardware.deviceTree.package != null) ''
             ln -s ${config.hardware.deviceTree.package} $out/dtbs
           ''}
 
