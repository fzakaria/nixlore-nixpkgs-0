From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] nixos/xen-dom0: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:49 +0000
Message-ID: <573038.patch.995c74b92f83@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/995c74b92f83dc880ab01c58e158ae420e775a5e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/xen-dom0.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 373effc66d82..86afe32c0bd7 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -682,13 +682,6 @@ in
           || config.boot.loader.limine.enable;
         message = "Xen only supports booting on systemd-boot, Lanzaboote or Limine.";
       }
-      {
-        assertion = config.boot.initrd.systemd.enable;
-        message = ''
-          Xen does not support the legacy script-based stage 1 initial ramdisk.
-          Please set 'boot.initrd.systemd.enable' to 'true'.
-        '';
-      }
       {
         assertion = cfg.dom0Resources.maxMemory >= cfg.dom0Resources.memory;
         message = ''
