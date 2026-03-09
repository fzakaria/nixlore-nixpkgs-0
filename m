From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdma-core: remove unused build inputs
Date: Mon, 09 Mar 2026 17:28:30 +0000
Message-ID: <498294.patch.5e0c9d14adf8@nixpkgs.nixlore.dev>
In-Reply-To: <498294@nixpkgs.nixlore.dev>
References: <498294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498294/commits/5e0c9d14adf852a06cc3353df536f57dfadb402b
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ethtool and iproute2 are listed in the "recommends" section
of upstream's [packaging docs]. they aren't actually used by
rdma-core, and don't appear in its runtime closure. it's better
read as "if you find rdma-core useful, you should also check out
{iproute2,ethtool,...}".

[packaging docs]: https://github.com/linux-rdma/rdma-core/blob/f5442854eccd4cc9d1f20bf200171c26e6859381/debian/control#L32
---
 pkgs/by-name/rd/rdma-core/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index d7ea22a79621..13f3382329bf 100644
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
