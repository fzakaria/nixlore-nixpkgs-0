From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rdma-core: remove unused build inputs
Date: Tue, 29 Jul 2025 00:12:22 +0000
Message-ID: <429225.patch.05a676a1b815@nixpkgs.nixlore.dev>
In-Reply-To: <429225@nixpkgs.nixlore.dev>
References: <429225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429225/commits/05a676a1b815b9acf1d3643758c00737ae84d3d4
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ethtool and iproute2 are listed in the "recommends" section
of upstream's [[packaging docs]]. they aren't actually used by
rdma-core, and don't appear in its runtime closure.
rather, these are packages which are useful to RDMA
developers (e.g. iproute2's `rdma` command).

[[packaging docs]]: https://github.com/linux-rdma/rdma-core/blob/f5442854eccd4cc9d1f20bf200171c26e6859381/debian/control#L32
---
 pkgs/by-name/rd/rdma-core/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 3e8044c08a59..b33b396003cc 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -6,8 +6,6 @@
   pkg-config,
   docutils,
   pandoc,
-  ethtool,
-  iproute2,
   libnl,
   udev,
   udevCheckHook,
@@ -44,8 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ethtool
-    iproute2
     libnl
     perl
     udev
