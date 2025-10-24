From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs/ceph: self-contained package
Date: Fri, 24 Oct 2025 09:48:32 +0000
Message-ID: <455186.patch.f04ab690484f@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186/commits/f04ab690484f926070423431e1bb5b1a63ad96b2
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving all of the custom dependency magic into the package allows us to move it to the by-name hierarchy a lot easier.

This however also means breaking any overrides used downstream for the affected dependencies:

- fmt
- lua
- arrow-cpp

The last one is now also exposed via passthru for overriding purposes.
All expressions evaluate to the same values though.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/tools/filesystems/ceph/default.nix | 21 ++++++++++++++-------
 pkgs/top-level/all-packages.nix         | 17 +----------------
 2 files changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 5e8bc57366ed..1aea3ea3b5ff 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -6,13 +6,19 @@
   fetchFromGitHub,
   fetchPypi,
   fetchpatch2,
+  callPackage,
 
   # Build time
   autoconf,
   automake,
   cmake,
   ensureNewerSourcesHook,
-  fmt,
+  # To see which `fmt` version Ceph upstream recommends, check its `src/fmt` submodule.
+  #
+  # Ceph does not currently build with `fmt_10`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
+  # If we want to switch for that before upstream fixes it, use this patch:
+  # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
+  fmt_9,
   git,
   libtool,
   makeWrapper,
@@ -25,7 +31,7 @@
   nixosTests,
 
   # Runtime dependencies
-  arrow-cpp,
+  ceph-arrow-cpp ? callPackage ./arrow-cpp-19.nix { },
   babeltrace,
   # Note when trying to upgrade boost:
   # * When upgrading Ceph, it's recommended to check which boost version Ceph uses on Fedora,
@@ -55,7 +61,8 @@
   libxml2,
   lmdb,
   lttng-ust,
-  lua,
+  # Ceph currently requires >= 5.3
+  lua5_4,
   lvm2,
   lz4,
   oath-toolkit,
@@ -105,7 +112,6 @@
   libxfs ? null,
   liburing ? null,
   zfs ? null,
-  ...
 }:
 
 # We must have one crypto library
@@ -398,7 +404,7 @@ rec {
       autoconf # `autoreconf` is called, e.g. for `qatlib_ext`
       automake # `aclocal` is called, e.g. for `qatlib_ext`
       cmake
-      fmt
+      fmt_9
       git
       makeWrapper
       libtool # used e.g. for `qatlib_ext`
@@ -417,7 +423,7 @@ rec {
     buildInputs =
       cryptoLibsMap.${cryptoStr}
       ++ [
-        arrow-cpp
+        ceph-arrow-cpp
         babeltrace
         boost'
         bzip2
@@ -437,7 +443,7 @@ rec {
         libxml2
         lmdb
         lttng-ust
-        lua
+        lua5_4
         lvm2 # according to `debian/control` file, e.g. `pvs` command used by `src/ceph-volume/ceph_volume/api/lvm.py`
         lz4
         malloc
@@ -594,6 +600,7 @@ rec {
     passthru = {
       inherit version;
       inherit python; # to be able to test our overridden packages above individually with `nix-build -A`
+      arrow-cpp = ceph-arrow-cpp;
       tests = {
         inherit (nixosTests)
           ceph-multi-node
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e885b3756794..6409aa7e6003 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2346,22 +2346,7 @@ with pkgs;
   cemu-ti = qt5.callPackage ../applications/science/math/cemu-ti { };
 
   libceph = ceph.lib;
-  inherit
-    (callPackages ../tools/filesystems/ceph {
-      lua = lua5_4; # Ceph currently requires >= 5.3
-
-      # To see which `fmt` version Ceph upstream recommends, check its `src/fmt` submodule.
-      #
-      # Ceph does not currently build with `fmt_11`; see https://github.com/NixOS/nixpkgs/issues/281027#issuecomment-1899128557
-      # If we want to switch for that before upstream fixes it, use this patch:
-      # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
-      fmt = fmt_9;
-
-      # Remove once Ceph supports arrow-cpp >= 20, see:
-      # * https://tracker.ceph.com/issues/71269
-      # * https://github.com/NixOS/nixpkgs/issues/406306
-      arrow-cpp = callPackage ../tools/filesystems/ceph/arrow-cpp-19.nix { };
-    })
+  inherit (callPackages ../tools/filesystems/ceph { })
     ceph
     ceph-client
     ;
