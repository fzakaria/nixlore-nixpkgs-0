From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpp: 26.02 -> 26.10
Date: Thu, 29 Oct 2026 18:15:42 +0000
Message-ID: <580622.patch.6588361ab451@nixpkgs.nixlore.dev>
In-Reply-To: <580622@nixpkgs.nixlore.dev>
References: <580622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580622/commits/6588361ab4515b109babb8b1de71386e78ce5e22
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpp/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index aeadd72b0226..97e83f518017 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -51,21 +51,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpp";
-  version = "26.02";
+  version = "26.10";
 
   src = fetchFromGitHub {
     owner = "FDio";
     repo = "vpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9yh1ZMP28SSzHNBdO7UnvVqsIqtXUcwYZUH1UdBUB0=";
+    hash = "sha256-00z2J6bR09KyZGlwoPxXGCjJJ4ksi4CyfuSTZ9sixi4=";
   };
 
   postPatch = ''
     patchShebangs scripts/
     substituteInPlace pkg/CMakeLists.txt \
       --replace-fail "/etc/os-release" "${osRelease}"
-    substituteInPlace plugins/dpdk/device/common.c \
-      --replace-fail "RTE_DEV_TO_PCI (info->device)" "RTE_BUS_DEVICE (info->device, struct rte_pci_device)"
   '';
 
   preConfigure = ''
@@ -81,7 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src";
 
   enableParallelBuilding = true;
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=maybe-uninitialized";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=discarded-qualifiers"
+    "-Wno-error=maybe-uninitialized"
+  ];
 
   cmakeFlags = [
     "-DVPP_PLATFORM=default"
@@ -126,12 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # VPP links to static RDMA/XDP by default
     ./use-dynamic-libs.patch
-    (fetchpatch2 {
-      name = "tap-include-limits.h.patch";
-      url = "https://github.com/FDio/vpp/commit/70a225d6b28222b03b8d46cf3f52512516ae6786.patch?full_index=1";
-      relative = "src";
-      hash = "sha256-KQDhvuJxGuovn9kgjOOR3wLmntOqkVkRjAejSBF5gGE=";
-    })
   ]
   ++ lib.optional enableAfXdpSkbMode ./xdp-skb-mode.patch;
 
