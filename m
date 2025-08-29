From: "Val Packett" <val@invisiblethingslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sommelier: add no-dmabuf-fixup patch to fix GPU support
Date: Fri, 29 Aug 2025 03:52:04 +0000
Message-ID: <438115.patch.8c1683402692@nixpkgs.nixlore.dev>
In-Reply-To: <438115@nixpkgs.nixlore.dev>
References: <438115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438115/commits/8c16834026924b8e32e2c0316cff59b6b4f98d99
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/sommelier/no-dmabuf-fixup.patch        | 32 +++++++++++++++++++
 pkgs/by-name/so/sommelier/package.nix         |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/so/sommelier/no-dmabuf-fixup.patch

diff --git a/pkgs/by-name/so/sommelier/no-dmabuf-fixup.patch b/pkgs/by-name/so/sommelier/no-dmabuf-fixup.patch
new file mode 100644
index 000000000000..596173101d0b
--- /dev/null
+++ b/pkgs/by-name/so/sommelier/no-dmabuf-fixup.patch
@@ -0,0 +1,32 @@
+From f4e07c57e29bed05acc89cb028a693317b5e1b31 Mon Sep 17 00:00:00 2001
+From: Val Packett <val@invisiblethingslab.com>
+Date: Thu, 28 Aug 2025 03:46:26 -0300
+Subject: [PATCH] vm_tools: sommelier: avoid broken dmabuf "fixup" that depends
+ on CrOS kernel
+
+Reported as https://issuetracker.google.com/u/2/issues/441537635
+---
+ vm_tools/sommelier/compositor/sommelier-linux-dmabuf.cc | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/vm_tools/sommelier/compositor/sommelier-linux-dmabuf.cc b/vm_tools/sommelier/compositor/sommelier-linux-dmabuf.cc
+index 964c71643ec6..26bd06912403 100644
+--- a/compositor/sommelier-linux-dmabuf.cc
++++ b/compositor/sommelier-linux-dmabuf.cc
+@@ -176,11 +176,13 @@ bool sl_linux_dmabuf_fixup_plane0_params(gbm_device* gbm,
+     // Correct stride if we are able to get proper resource info.
+     if (!ret) {
+       is_virtgpu_buffer = true;
++#ifdef __THIS_SILENTLY_BREAKS_EVERYTHIHNG_ON_UPSTREAM_KERNELS__
+       if (info_arg.stride) {
+         *out_stride = info_arg.stride;
+         *out_modifier_hi = info_arg.format_modifier >> 32;
+         *out_modifier_lo = info_arg.format_modifier & 0xFFFFFFFF;
+       }
++#endif
+     }
+ 
+     // Always close the handle we imported.
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/so/sommelier/package.nix b/pkgs/by-name/so/sommelier/package.nix
index 08ad5a6c5655..4698b84c5e27 100644
--- a/pkgs/by-name/so/sommelier/package.nix
+++ b/pkgs/by-name/so/sommelier/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation {
     xorg.libxcb
   ];
 
+  patches = [
+    ./no-dmabuf-fixup.patch
+  ];
+
   preConfigure = ''
     patchShebangs gen-shim.py
   '';
