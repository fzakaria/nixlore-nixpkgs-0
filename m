From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.kernels.linux_zen: 6.18.13-zen1 -> 6.19.9-zen1
Date: Wed, 25 Mar 2026 13:06:10 +0000
Message-ID: <503367.patch.4ceb3f35581a@nixpkgs.nixlore.dev>
In-Reply-To: <503367@nixpkgs.nixlore.dev>
References: <503367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503367/commits/4ceb3f35581a8ed908a21284105617d32ac59505
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added PREEMPT_LAZY=n to make the config work
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 54cef6142e23..79d2f3a5c700 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "6.18.13";
+    version = "6.19.9";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "0x6s3pa7c6zlvr3w2fv6i15v54cy1pschvgk7b4vrzx1bcrjdxf7";
+      sha256 = "09wlnd8ndm4r75ywk2sanmkc0v788rz9faa61hcfschw5pq5yzx6";
     };
 
     # This is based on the following source:
@@ -46,6 +46,7 @@ buildLinux (
       # Preempt (low-latency)
       PREEMPT = mkKernelOverride yes;
       PREEMPT_VOLUNTARY = mkKernelOverride no;
+      PREEMPT_LAZY = mkKernelOverride no;
 
       # Preemptible tree-based hierarchical RCU
       TREE_RCU = yes;
