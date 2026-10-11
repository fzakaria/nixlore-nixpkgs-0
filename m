From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: fix riscv64-linux build
Date: Sun, 11 Oct 2026 14:16:21 +0000
Message-ID: <572828.patch.53875a1c78a0@nixpkgs.nixlore.dev>
In-Reply-To: <572828@nixpkgs.nixlore.dev>
References: <572828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572828/commits/53875a1c78a0785e30f2c86b855e2a2caf96d37e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index a68d80fd71e0..4cfa9dd46430 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -39,6 +39,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.OPENSSL_NO_VENDOR = true;
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  # test_infra has no riscv64 support
+  # TODO: remove with v54 https://github.com/cloud-hypervisor/cloud-hypervisor/pull/8877/changes/3708887b57eeea120b94d4dbf2a8e99541bfb233
+  cargoBuildFlags = lib.optionals stdenv.hostPlatform.isRiscV64 [
+    "--workspace"
+    "--exclude"
+    "test_infra"
+    "--exclude"
+    "performance-metrics"
+  ];
+
   cargoTestFlags = [
     "--workspace"
     "--exclude"
@@ -47,6 +57,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "net_util" # /dev/net/tun
     "--exclude"
     "vmm" # /dev/kvm
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+    "--exclude"
+    "test_infra"
+    "--exclude"
+    "performance-metrics"
+    "--exclude"
+    "cloud-hypervisor"
+  ]
+  ++ [
     "--"
     # io_uring syscalls are blocked by the Lix sandbox
     "--skip=formats"
