From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/machinectl: Remove virtiofs
Date: Mon, 13 Apr 2026 17:06:14 +0000
Message-ID: <509628.patch.ba6388e061ec@nixpkgs.nixlore.dev>
In-Reply-To: <509628@nixpkgs.nixlore.dev>
References: <509628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509628/commits/ba6388e061ecad59e714a2a945f6e1caaad3734b
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The virtiofs kernel module is provided by qemu-guest.
---
 nixos/tests/systemd-machinectl.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
index 493188e4683f..4b6c8febbb04 100644
--- a/nixos/tests/systemd-machinectl.nix
+++ b/nixos/tests/systemd-machinectl.nix
@@ -75,10 +75,6 @@ let
   # improvement: move following profile to ../modules/profiles/vmspawn-guest.nix
   profile-guest-vmspawn = {
     imports = [ ../modules/profiles/qemu-guest.nix ];
-    # improvement: move following configuration to qemu-guest.nix
-    boot.initrd.availableKernelModules = [
-      "virtiofs"
-    ];
 
     boot.initrd.systemd.enable = true;
     # root is defined by systemd-vmspawn
