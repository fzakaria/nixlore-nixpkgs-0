From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] nixos/systemd: use 'or false' for boot.isContainer reads
Date: Tue, 07 Apr 2026 18:19:44 +0000
Message-ID: <507676.patch.459e1184698b@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/459e1184698b8cd47b8055bfd235d33fc1f5695d
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/system/boot/systemd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index acfb213b98e0..3020e9d62199 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -68,7 +68,7 @@ let
     "systemd-udevd-varlink.socket"
     "systemd-udevd.service"
   ]
-  ++ (optional (!config.boot.isContainer) "systemd-udev-trigger.service")
+  ++ (optional (!(config.boot.isContainer or false)) "systemd-udev-trigger.service")
   ++ [
     # hwdb.bin is managed by NixOS
     # "systemd-hwdb-update.service"
@@ -100,7 +100,7 @@ let
     "dev-mqueue.mount"
     "sys-fs-fuse-connections.mount"
   ]
-  ++ (optional (!config.boot.isContainer) "sys-kernel-config.mount")
+  ++ (optional (!(config.boot.isContainer or false)) "sys-kernel-config.mount")
   ++ [
     "sys-kernel-debug.mount"
     "sys-kernel-tracing.mount"
