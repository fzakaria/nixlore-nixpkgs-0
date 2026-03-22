From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kernelPatches: add fix_iommu patch to fix IO_PAGE_FAULT errors
Date: Sun, 22 Mar 2026 16:46:48 +0000
Message-ID: <502245.patch.6c4c3c3700d1@nixpkgs.nixlore.dev>
In-Reply-To: <502245@nixpkgs.nixlore.dev>
References: <502245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502245/commits/6c4c3c3700d183eb30c4dde1d8be4b1afc772da4
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix | 8 ++++++++
 pkgs/top-level/linux-kernels.nix          | 1 +
 2 files changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index b3850d086880..b50de61051fd 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -28,6 +28,14 @@
     patch = ./request-key-helper.patch;
   };
 
+  fix_iommu = {
+    name = "fix-iommu";
+    patch = fetchpatch {
+      url = "https://lore.kernel.org/linux-iommu/20260227080638.208693-1-lkml@antheas.dev/raw";
+      hash = "sha256-AnV6jRyUbHFjYwQzF6qb7k59OpyKiFZDzMcHmLUWTLo=";
+    };
+  };
+
   hardened =
     let
       mkPatch =
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 68824bbc5eb8..c364ceee21dd 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -209,6 +209,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.fix_iommu
           ];
         };
 
