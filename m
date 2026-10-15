From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/42] linuxPackages.zfs_*: fix kernel module Make flag propagation
Date: Thu, 15 Oct 2026 11:29:39 +0000
Message-ID: <574418.patch.0f0c651dbfc3@nixpkgs.nixlore.dev>
In-Reply-To: <574418@nixpkgs.nixlore.dev>
References: <574418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574418/commits/0f0c651dbfc3da2d71ef73d76b3c9e2842530e38
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 83c01d226727..f5ac85472a36 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -221,6 +221,10 @@ let
         ++ map (f: "KERNEL_${f}") kernelModuleMakeFlags
       );
 
+      # Ensure that all of the kernel module Make flags propagate
+      # through to the recursive Make kernel module build.
+      makeFlags = optionals buildKernel kernelModuleMakeFlags;
+
       enableParallelBuilding = true;
 
       doInstallCheck = true;
