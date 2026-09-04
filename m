From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libpcap: enable RDMA for all supported platforms"
Date: Fri, 04 Sep 2026 11:26:05 +0000
Message-ID: <559864.patch.7aa1880a2f59@nixpkgs.nixlore.dev>
In-Reply-To: <559864@nixpkgs.nixlore.dev>
References: <559864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559864/commits/7aa1880a2f59078164678077be5900d8cf9318e5
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 57a48d81f4739e7545cc0994af6a704fb4bc5ec6.

The rdma-core package pulls in perl, which makes it really annoying on
perlless and minimal systems. The old behaviour of having RDMA disabled
by default makes the most sense to me, since most users probably never
need libpcap with RDMA.
---
 pkgs/by-name/li/libpcap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 5abab91f1a89..fefde4c82aa9 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -12,7 +12,7 @@
   pkg-config,
   rdma-core,
   withBluez ? false,
-  withRdma ? lib.meta.availableOn stdenv.hostPlatform rdma-core,
+  withRdma ? false,
   withRemote ? false,
 
   # for passthru.tests
