From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.flashinfer-python: fix trtllm-gen routing module with a read-only cubin dir
Date: Wed, 04 Nov 2026 23:26:28 +0000
Message-ID: <583378.patch.6d1c716487ea@nixpkgs.nixlore.dev>
In-Reply-To: <583378@nixpkgs.nixlore.dev>
References: <583378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583378/commits/6d1c716487ea89af4be4b797ec0cdb655c56ea40
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gen_trtllm_gen_routing_module() creates a header symlink inside FLASHINFER_CUBIN_DIR, which is
the read-only flashinfer-cubin package in the store:
  PermissionError: [Errno 13] Permission denied: '.../flashinfer_cubin/cubins/flashinfer'

Use FLASHINFER_GEN_SRC_DIR instead, like the other trtllm-gen modules. flashinfer-jit-cache builds
from the same source, so it applies flashinfer-python's patches too.
---
 .../flashinfer-jit-cache/default.nix          |  3 +++
 .../flashinfer-python/default.nix             |  8 ++++++++
 ...m-gen-routing-symlink-in-gen-src-dir.patch | 19 +++++++++++++++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/flashinfer-python/trtllm-gen-routing-symlink-in-gen-src-dir.patch

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index b479651d13a1..469121c5dd22 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   inherit (flashinfer-python) version src;
   pyproject = true;
 
+  # Same source as flashinfer-python: also apply its patches
+  inherit (flashinfer-python) patches;
+
   postPatch =
     # The FP4 KV dequantization module only supports SM >= 8.0, but is added unconditionally.
     # Building the sm75 provider fails with:
diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 4a7ab2efe044..ec5bd99508e8 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -60,6 +60,14 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-guOI+9MMisB/uvmLF5Gg7ZCJ8YLnGirJ867nz0AMnxo=";
   };
 
+  patches = [
+    # The trtllm-gen routing module creates a symlink inside FLASHINFER_CUBIN_DIR, which is the
+    # read-only `flashinfer-cubin` package when installed:
+    #   PermissionError: [Errno 13] Permission denied: '.../flashinfer_cubin/cubins/flashinfer'
+    # Use FLASHINFER_GEN_SRC_DIR instead, like the other trtllm-gen modules.
+    ./trtllm-gen-routing-symlink-in-gen-src-dir.patch
+  ];
+
   build-system = [
     apache-tvm-ffi
     packaging
diff --git a/pkgs/development/python-modules/flashinfer-python/trtllm-gen-routing-symlink-in-gen-src-dir.patch b/pkgs/development/python-modules/flashinfer-python/trtllm-gen-routing-symlink-in-gen-src-dir.patch
new file mode 100644
index 000000000000..e4707946674c
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-python/trtllm-gen-routing-symlink-in-gen-src-dir.patch
@@ -0,0 +1,19 @@
+--- a/flashinfer/jit/fused_moe.py
++++ b/flashinfer/jit/fused_moe.py
+@@ -486,7 +486,7 @@
+         h = get_artifact(f"{bmm_export_path}/{header}", get_meta_hash(checksum, header))
+         assert h, f"{header} not found"
+     symlink_path = (
+-        jit_env.FLASHINFER_CUBIN_DIR
++        jit_env.FLASHINFER_GEN_SRC_DIR
+         / "flashinfer"
+         / "trtllm"
+         / "batched_gemm"
+@@ -531,6 +531,7 @@
+             jit_env.FLASHINFER_CSRC_DIR,
+             jit_env.FLASHINFER_CSRC_DIR / "nv_internal",
+             jit_env.FLASHINFER_CSRC_DIR / "nv_internal/include",
++            jit_env.FLASHINFER_GEN_SRC_DIR,
+             jit_env.FLASHINFER_CUBIN_DIR,
+         ],
+     )
