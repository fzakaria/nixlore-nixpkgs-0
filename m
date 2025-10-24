From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/42] linux/common-config: only enable VFIO opts for 6.6 and later
Date: Fri, 24 Oct 2025 11:31:37 +0000
Message-ID: <455209.patch.bc693cf4b908@nixpkgs.nixlore.dev>
In-Reply-To: <455209@nixpkgs.nixlore.dev>
References: <455209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455209/commits/bc693cf4b9083d97d49f4b398fe454e177ab6776
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For older kernels (<=6.1) I get

    error: unused option: VFIO_DEVICE_CDEV

while building `linux-config`.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 03a8b930bc92..4fa16a094bdc 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1003,8 +1003,8 @@ let
 
       # Enable CDEV and NOIOMMU support for VFIO, which is useful for
       # passthrough.
-      VFIO_DEVICE_CDEV = yes;
-      VFIO_NOIOMMU = yes;
+      VFIO_DEVICE_CDEV = whenAtLeast "6.6" yes;
+      VFIO_NOIOMMU = whenAtLeast "6.6" yes;
     };
 
     media = {
