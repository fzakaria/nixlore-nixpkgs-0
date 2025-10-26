From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ceph: rocksdb: Pin Ceph's rocksdb version
Date: Sun, 26 Oct 2025 14:46:17 +0000
Message-ID: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889/commits/e73414dce1b45db6119eb6c25ab4760734f6e0fe
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/package.nix             | 18 +++++++++++++++++-
 pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix |  8 +++++---
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index ef136a07888b..842b972acce8 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -130,7 +130,21 @@ let
   optLibxfs = shouldUsePkg libxfs;
   optZfs = shouldUsePkg zfs;
 
-  # Downgrade rocksdb, 7.10 breaks ceph
+  # Downgrade RocksDB to the version that Ceph pins
+  # in its `src/rocksdb` submodule.
+  # RocksDB is integral to Ceph's default BlueStore storage,
+  # so we don't risk using any other version than the one
+  # pinned by Ceph.
+  # (As of writing, rocksdb 7.10 also breaks Ceph's build.)
+  # If nixpkgs doesn't have that version because it's too
+  # old, we revive it here, e.g. by copying the package
+  # definition from an older nixpkgs, and pinning the RocksDB
+  # commit as `src` that is chosen by the `src/rocksdb`
+  # submodule in Ceph.
+  # Examples of why this can be necessary:
+  # * https://github.com/ceph/rocksdb/commit/473534bffa129e8f49e25c75020b0190d528572d
+  #   Which introduces additional forward compat for RocksDB in a Ceph upgrade:
+  #   * http://tracker.ceph.com/issues/25146
   rocksdb = callPackage ./rocksdb_7_9 { };
 
   hasRadosgw = optExpat != null && optCurl != null && optLibedit != null;
@@ -183,6 +197,8 @@ let
 
   python = python312;
 
+  # If you change this, make sure to update:
+  # * The pinned RocksDB version commit, see comment on `rocksdb` in this file.
   version = "19.2.3";
 
   src = fetchurl {
diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
index b424e2280cae..fdf50af92dfc 100644
--- a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
+++ b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
@@ -22,10 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
   version = "7.9.2";
 
   src = fetchFromGitHub {
-    owner = "facebook";
+    owner = "ceph"; # note this is a fork, not the upstream `facebook`
     repo = finalAttrs.pname;
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
+    # Version pinned by Ceph `src/rocksdb` submodule, last update from:
+    #     https://github.com/ceph/ceph/tree/v19.2.3/src
+    rev = "9fa4990159853479a222244574ca41202e4c95c1";
+    sha256 = "sha256-JJXtN8mk8fRsGzyimw4e7tN2/c1RJ4Ei6YioVIMhvl0=";
     fetchSubmodules = true;
   };
 
