From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/machinectl: Remove virtiofs
Date: Wed, 15 Apr 2026 09:36:12 +0000
Message-ID: <510241.patch.39bb28cac5e1@nixpkgs.nixlore.dev>
In-Reply-To: <510241@nixpkgs.nixlore.dev>
References: <510241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510241/commits/39bb28cac5e1d55dc7e764f7b53a4e8e1c10a428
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
