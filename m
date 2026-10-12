From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/61] nixos/ifstate: Remove redundant udhcpc setting
Date: Mon, 12 Oct 2026 01:05:12 +0000
Message-ID: <573038.patch.2a11322e49a5@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/2a11322e49a5554f11e393b0f59b16b51eaae8d9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is for scripted initrd, which the ifstate module doesn't
support.
---
 nixos/modules/services/networking/ifstate.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index 2c7e15726b27..e25521ad825e 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -226,8 +226,6 @@ in
       };
 
       boot.initrd = {
-        network.udhcpc.enable = lib.mkDefault false;
-
         # automatic configuration of kernel modules of virtual interface types
         availableKernelModules =
           let
