From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpcap: allow building with RDMA protocol support
Date: Mon, 09 Mar 2026 17:53:41 +0000
Message-ID: <498298.patch.8abcd1fb0447@nixpkgs.nixlore.dev>
In-Reply-To: <498298@nixpkgs.nixlore.dev>
References: <498298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498298/commits/8abcd1fb0447850aabb2aaf7e882b76abafdaf38
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabled by default for a couple reasons:
1. enabling would cause a mass-rebuild.
2. libpcap is an indirect input to rdma-core, hence a circular
   dependency. but rdma-core doesn't actually use libpcap: this loop
   will be removed by <https://github.com/NixOS/nixpkgs/pull/498294>.
---
 pkgs/by-name/li/libpcap/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 057d3e08e4dc..fefde4c82aa9 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -10,7 +10,9 @@
   libnl,
   libxcrypt,
   pkg-config,
+  rdma-core,
   withBluez ? false,
+  withRdma ? false,
   withRemote ? false,
 
   # for passthru.tests
@@ -46,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     bash
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libnl ]
+  ++ lib.optionals withRdma [ rdma-core ]
   ++ lib.optionals withRemote [ libxcrypt ]
   ++ lib.optionals withBluez [ bluez ];
 
@@ -63,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--disable-universal"
   ]
+  ++ lib.optionals withRdma [
+    "--enable-rdma"
+  ]
   ++ lib.optionals withRemote [
     "--enable-remote"
   ]
