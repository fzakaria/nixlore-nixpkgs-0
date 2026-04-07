From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/48] nixos/filesystems: use 'or [ ]' for config.swapDevices read
Date: Tue, 07 Apr 2026 21:43:34 +0000
Message-ID: <507740.patch.cbcd977c65cc@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/cbcd977c65cce268a55a46296b3225ba82f42cf5
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.swapDevices is defined in config/swap.nix. Guard the reads
that generate fstab swap entries so filesystems.nix works without
swap.nix loaded.
---
 nixos/modules/tasks/filesystems.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 4e32667c4385..7ae93f84a22a 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -518,8 +518,10 @@ in
         # Filesystems.
         ${makeFstabEntries fileSystems { }}
 
-        ${optionalString (config.swapDevices != [ ]) "# Swap devices."}
-        ${flip concatMapStrings config.swapDevices (sw: "${sw.realDevice} none swap ${swapOptions sw}\n")}
+        ${optionalString ((config.swapDevices or [ ]) != [ ]) "# Swap devices."}
+        ${flip concatMapStrings (config.swapDevices or [ ]) (
+          sw: "${sw.realDevice} none swap ${swapOptions sw}\n"
+        )}
       '';
 
     boot.initrd.systemd.storePaths = [ initrdFstab ];
