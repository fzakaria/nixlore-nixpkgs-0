From: "DavHau" <d.hauer.it@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardware.enableAllHardware: add vmd driver for nvme
Date: Mon, 23 Feb 2026 14:04:04 +0000
Message-ID: <493334.patch.3d9b8e41588f@nixpkgs.nixlore.dev>
In-Reply-To: <493334@nixpkgs.nixlore.dev>
References: <493334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493334/commits/3d9b8e41588f466b76e0bd2c047aff0988c47073
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some laptops require the `vmd` (Volume Management Device) driver to be
available in order to boot from nvme.
---
 nixos/modules/hardware/all-hardware.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 7e67cd7d43fe..f9a9031aac6d 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -87,6 +87,8 @@ in
 
       # NVMe drives
       "nvme"
+      # Volume Management Device driver needed for some notebook's nvme
+      "vmd"
 
       # Firewire support.  Not tested.
       "ohci1394"
