From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] linux_6_1: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:26 +0000
Message-ID: <566094.patch.12773d25e799@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/12773d25e799cb948d94f198392036ba41fafaf2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344163800

The full commit[1] doesn't apply on 6.1, so I ported the only relevant
portion to it.

Backport is currently pending[2] (as I've noticed after hand-rolling
this patch), so for now we're only applying what we actually need.

[1] https://lore.kernel.org/r/20251206092825.1471385-1-mikhail.v.gavrilov@gmail.com
[2] https://lore.kernel.org/all/2026051315-engorge-agreed-39cb@gregkh/
---
 pkgs/os-specific/linux/kernel/C23-compat-6.1.patch | 13 +++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix          |  5 +++++
 pkgs/top-level/linux-kernels.nix                   |  1 +
 3 files changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/C23-compat-6.1.patch

diff --git a/pkgs/os-specific/linux/kernel/C23-compat-6.1.patch b/pkgs/os-specific/linux/kernel/C23-compat-6.1.patch
new file mode 100644
index 000000000000..73c268b8b615
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/C23-compat-6.1.patch
@@ -0,0 +1,13 @@
+diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
+index 7bd6aff6e260..33b214a91338 100644
+--- a/tools/lib/bpf/libbpf.c
++++ b/tools/lib/bpf/libbpf.c
+@@ -10748,7 +10748,7 @@ static int resolve_full_path(const char *file, char *result, size_t result_sz)
+ 		if (!search_paths[i])
+ 			continue;
+ 		for (s = search_paths[i]; s != NULL; s = strchr(s, ':')) {
+-			char *next_path;
++			const char *next_path;
+ 			int seg_len;
+ 
+ 			if (s[0] == ':')
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index db617c867064..12cf001b6503 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -27,4 +27,9 @@
     name = "request-key-helper";
     patch = ./request-key-helper.patch;
   };
+
+  libbpf_C23_compat = {
+    name = "c23-compat-libbpf";
+    patch = ./C23-compat-6.1.patch;
+  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d3fa965d9516..3baabf4a14b5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -65,6 +65,7 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
+            kernelPatches.libbpf_C23_compat
           ];
         };
 
