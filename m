From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd/shutdown: stricter sandboxing
Date: Sun, 12 Oct 2025 14:10:43 +0000
Message-ID: <451355.patch.b9d0fd8be46d@nixpkgs.nixlore.dev>
In-Reply-To: <451355@nixpkgs.nixlore.dev>
References: <451355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451355/commits/b9d0fd8be46d7a6ce24c13899ba07d5c3526f688
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied the config from archlinux's mkinitcpio:
https://github.com/archlinux/mkinitcpio/blob/318ae30f6a72dc5d256edbe23101fcffdba959ef/systemd/mkinitcpio-generate-shutdown-ramfs.service
---
 nixos/modules/system/boot/systemd/shutdown.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
index b42aaf5a0d32..ef2491a2d7ca 100644
--- a/nixos/modules/system/boot/systemd/shutdown.nix
+++ b/nixos/modules/system/boot/systemd/shutdown.nix
@@ -71,9 +71,21 @@ in
 
       serviceConfig = {
         Type = "oneshot";
+        ExecStart = "${pkgs.makeInitrdNGTool}/bin/make-initrd-ng ${ramfsContents} /run/initramfs";
+
+        # Sandboxing
         ProtectSystem = "strict";
         ReadWritePaths = "/run/initramfs";
-        ExecStart = "${pkgs.makeInitrdNGTool}/bin/make-initrd-ng ${ramfsContents} /run/initramfs";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        PrivateNetwork = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
       };
     };
   };
