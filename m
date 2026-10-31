From: "Thomas Deutschmann" <whissi@whissi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmware-guest: use fuse3 for vmblock mount
Date: Sat, 31 Oct 2026 04:28:00 +0000
Message-ID: <581265.patch.32838d7c5e59@nixpkgs.nixlore.dev>
In-Reply-To: <581265@nixpkgs.nixlore.dev>
References: <581265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581265/commits/32838d7c5e5970533d894d6ef2954ab0a89d3759
X-GitHub-Login: Whissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal of FUSE 2 from the NixOS base profile removed mount.fuse,
causing the VMware vmblock mount to fail during boot and nixos-rebuild
switch.

Use Type=fuse3 to invoke the available mount.fuse3 helper.

Tested on an x86_64-linux VMware guest with a manual mount and a
successful nixos-rebuild switch using the patched module.
---
 nixos/modules/virtualisation/vmware-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 2281de15b79a..e36a2d17365d 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -77,7 +77,7 @@ in
         unitConfig.ConditionVirtualization = "vmware";
         what = getExe' cfg.package "vmware-vmblock-fuse";
         where = "/run/vmblock-fuse";
-        type = "fuse";
+        type = "fuse3";
         options = "subtype=vmware-vmblock,default_permissions,allow_other";
         wantedBy = [ "multi-user.target" ];
       }
