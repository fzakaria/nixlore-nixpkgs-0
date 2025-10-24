From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ceph: Re-add comment, remove unnecessary rec
Date: Fri, 24 Oct 2025 09:48:35 +0000
Message-ID: <455186.patch.1bbcb16d61c7@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186/commits/1bbcb16d61c7c755529c4f2a3dd5449fa02d86e8
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index a468bc88985d..4f8371cd7d2b 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -31,6 +31,10 @@
   nixosTests,
 
   # Runtime dependencies
+
+  # Remove once Ceph supports arrow-cpp >= 20, see:
+  # * https://tracker.ceph.com/issues/71269
+  # * https://github.com/NixOS/nixpkgs/issues/406306
   ceph-arrow-cpp ? callPackage ./arrow-cpp-19.nix { },
   babeltrace,
   # Note when trying to upgrade boost:
@@ -373,7 +377,7 @@ let
     hash = "sha256-zlgp28C81SZbaFJ4yvQk4ZgYz4K/aZqtcISTO8LscSU=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ceph";
   inherit src version;
 
