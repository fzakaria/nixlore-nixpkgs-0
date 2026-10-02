From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: bump python to 3.14
Date: Fri, 02 Oct 2026 02:13:18 +0000
Message-ID: <569264.patch.0a737e454c04@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264/commits/0a737e454c04a2fc66581c9dc0b037f780b78673
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dependency fails to build on Python 3.12, and bumping the version was already preliminarily tested.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/python-env.nix | 2 +-
 pkgs/by-name/ce/ceph/scope.nix      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/python-env.nix b/pkgs/by-name/ce/ceph/python-env.nix
index 78c5df5a17f2..1f666db28310 100644
--- a/pkgs/by-name/ce/ceph/python-env.nix
+++ b/pkgs/by-name/ce/ceph/python-env.nix
@@ -9,7 +9,7 @@ ceph-python.withPackages (
     ceph-python-common
 
     # build time
-    cython_0
+    cython
 
     # debian/control
     bcrypt
diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
index 6efdb5319cdf..563e9a2733a7 100644
--- a/pkgs/by-name/ce/ceph/scope.nix
+++ b/pkgs/by-name/ce/ceph/scope.nix
@@ -5,7 +5,7 @@ lib.makeScope pkgs.newScope (self: {
   ceph-rocksdb = self.callPackage ./rocksdb.nix { };
 
   # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
-  ceph-python = self.callPackage ({ python312 }: python312) { };
+  ceph-python = self.callPackage ({ python314 }: python314) { };
   ceph-python-common = self.callPackage ./python-common.nix { };
   ceph-python-env = self.callPackage ./python-env.nix { };
 
