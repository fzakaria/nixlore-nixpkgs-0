From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vpp: fix build with GCC 16 and dpdk 26.07
Date: Fri, 06 Nov 2026 22:23:02 +0000
Message-ID: <584183.patch.7305036e5d2d@nixpkgs.nixlore.dev>
In-Reply-To: <584183@nixpkgs.nixlore.dev>
References: <584183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584183/commits/7305036e5d2de6d5e7cdcc5f8c750b5e779c9995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9ef79394cb20125c4f58ea7711d73d6e804486f)
---
 pkgs/by-name/vp/vpp/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index 4ce186d8d3ed..aeadd72b0226 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   nix-update-script,
   writeText,
 
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs scripts/
     substituteInPlace pkg/CMakeLists.txt \
       --replace-fail "/etc/os-release" "${osRelease}"
+    substituteInPlace plugins/dpdk/device/common.c \
+      --replace-fail "RTE_DEV_TO_PCI (info->device)" "RTE_BUS_DEVICE (info->device, struct rte_pci_device)"
   '';
 
   preConfigure = ''
@@ -78,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src";
 
   enableParallelBuilding = true;
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=maybe-uninitialized";
+
   cmakeFlags = [
     "-DVPP_PLATFORM=default"
     "-DVPP_LIBRARY_DIR=lib"
@@ -121,6 +126,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # VPP links to static RDMA/XDP by default
     ./use-dynamic-libs.patch
+    (fetchpatch2 {
+      name = "tap-include-limits.h.patch";
+      url = "https://github.com/FDio/vpp/commit/70a225d6b28222b03b8d46cf3f52512516ae6786.patch?full_index=1";
+      relative = "src";
+      hash = "sha256-KQDhvuJxGuovn9kgjOOR3wLmntOqkVkRjAejSBF5gGE=";
+    })
   ]
   ++ lib.optional enableAfXdpSkbMode ./xdp-skb-mode.patch;
 
