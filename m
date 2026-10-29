From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] linux: fix unknown type name `__u128` on aarch64
Date: Thu, 29 Oct 2026 06:09:06 +0000
Message-ID: <580394.patch.cba4a701ff62@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/cba4a701ff62b2709557912cd51c420c9f7f09b6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.3 started using `__u128` in its arm64 `sigcontext.h` UAPI
header [1], which is pulled in by glibc's `signal.h`.

`tools/` in the kernel source vendors its own `include/linux/types.h`,
but that defines `__u128` only since Linux 7.3, causing kernel builds
for Linux <7.3, e.g. 6.18, to fail [2].

[1] https://github.com/torvalds/linux/commit/d4bf9e08d412289ae7c9072378bed238c0274c55
[2] https://hydra.nixos.org/build/351646338
---
 pkgs/os-specific/linux/kernel/patches.nix | 9 +++++++++
 pkgs/top-level/linux-kernels.nix          | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 12cf001b6503..d2271a4a1e9f 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -32,4 +32,13 @@
     name = "c23-compat-libbpf";
     patch = ./C23-compat-6.1.patch;
   };
+
+  tools_128bit_types = rec {
+    name = "tools-add-128-bit-integer-types-for-aarch64";
+    patch = fetchpatch {
+      name = name + ".patch";
+      url = "https://github.com/torvalds/linux/commit/10a47fb67340bca274276faf855d7d460afd9a7a.patch";
+      hash = "sha256-w6ZnvodW2kS3bqtZVvVN5qDt1Zc7fJvnywki3MBsER0=";
+    };
+  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..60f9ad96f1ef 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -49,6 +49,7 @@ in
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
             kernelPatches.libbpf_C23_compat
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -57,6 +58,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -65,6 +67,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -73,6 +76,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -81,6 +85,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -115,6 +120,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
 
@@ -126,6 +132,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
         linux_xanmod_stable = xanmodKernels {
@@ -133,6 +140,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
         linux_xanmod_latest = xanmodKernels {
@@ -140,6 +148,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.tools_128bit_types
           ];
         };
       }
