From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] nixos/stage-1: use 'or [ ]' for config.swapDevices read
Date: Tue, 07 Apr 2026 18:19:57 +0000
Message-ID: <507676.patch.bafc31650cd5@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/bafc31650cd58445f7fa22689f2ee3fa64e8feb1
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.swapDevices is defined in config/swap.nix. Guard the read in
the resume-device filter so stage-1 works without swap.nix loaded —
e.g. for container/appliance systems that never swap.
---
 nixos/modules/system/boot/stage-1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 9b409e8c1d86..7c1a66e45bfe 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -333,7 +333,7 @@ let
           && !sd.randomEncryption.enable
           # Don't include zram devices
           && !(hasPrefix "/dev/zram" sd.device)
-        ) config.swapDevices
+        ) (config.swapDevices or [ ])
       );
 
       fsInfo =
