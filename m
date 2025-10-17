From: "Thore Sommer" <thore.sommer@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable CDEV and NOIOMMU for VFIO
Date: Fri, 17 Oct 2025 14:47:33 +0000
Message-ID: <452951.patch.44cb0800c869@nixpkgs.nixlore.dev>
In-Reply-To: <452951@nixpkgs.nixlore.dev>
References: <452951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452951/commits/44cb0800c8694c6a74a1a73fb0d9b716bac012f8
X-GitHub-Login: THS-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 9fe615ccf5e4..15914d94400d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -988,6 +988,11 @@ let
 
       # Enable device detection on virtio-mmio hypervisors
       VIRTIO_MMIO_CMDLINE_DEVICES = yes;
+
+      # Enable CDEV and NOIOMMU support for VFIO, which is useful for
+      # passthrough.
+      VFIO_DEVICE_CDEV = yes;
+      VFIO_NOIOMMU = yes;
     };
 
     media = {
