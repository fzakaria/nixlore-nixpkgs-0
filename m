From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/13]_openafs:_1.8.16.1_=E2=86=92_1.8.17?=
Date: Sun, 06 Dec 2026 22:05:09 +0000
Message-ID: <598486.patch.fb195b56f1d3@nixpkgs.nixlore.dev>
In-Reply-To: <598486@nixpkgs.nixlore.dev>
References: <598486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598486/commits/fb195b56f1d3c59e4e8e7d97b4fd6e0935fe2f8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 1c06d6d7ef5a1d5d3713a3a1bc321745445760ac)
---
 pkgs/by-name/op/openafs/module.nix | 36 ------------------------------
 pkgs/by-name/op/openafs/srcs.nix   |  6 ++---
 2 files changed, 3 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index d7ef8ea8465f..1764e8f2ab24 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   which,
   autoconf,
   automake,
@@ -27,41 +26,6 @@ stdenv.mkDerivation {
   version = "${version}-${kernel.modDirVersion}";
   inherit src;
 
-  patches = [
-    # LINUX: Disable osi_dnlc
-    (fetchpatch {
-      url = "https://github.com/openafs/openafs/commit/de32db0b657cf95ab65d5ae5b5ac639eb3caa7ab.patch";
-      hash = "sha256-q0AOGpWL1r2hMLQgowMBkfOcEvhXEhXVLe1A/tlawFo=";
-    })
-    # linux: replace strncpy with strscpy
-    (fetchpatch {
-      url = "https://github.com/openafs/openafs/commit/dd1dc35068587ac88bc24199a35878d83fa4113c.patch";
-      hash = "sha256-fwzRzS799Y68l29vlzIAmHLda57gToLippgNMKWfWaw=";
-    })
-    # afs: Introduce and use afs_UserScan()
-    (fetchpatch {
-      url = "https://github.com/openafs/openafs/commit/f8469c5694f297b4361520144611f4c8c37fd99f.patch";
-      hash = "sha256-+uN0Tc1S3cQD57YMiMTcAVXtaOS8yLPc2JW5lSTiAr8=";
-    })
-    # LINUX: Grab unixuser refs in osi_proc.c
-    (fetchpatch {
-      url = "https://github.com/openafs/openafs/commit/b52839f04d91d79b5716c2690ba7f76de990453e.patch";
-      hash = "sha256-sEPVyCUzlixoyyM53LGJE36zyiK4l7W1KBsJZLXxTZM=";
-    })
-    # Linux: Remove excl arg from inode_ops->create()
-    (fetchpatch {
-      url = "https://gerrit.openafs.org/changes/17049/revisions/fbd768a43885fb7211f0e39e2b1805a2ff572f93/patch";
-      decode = "base64 -d";
-      hash = "sha256-K/xrEtiClGuiTW/GQHzLK/WJihSfsGxTgGECoOr3fgw=";
-    })
-    # cf: Ensure BTF info is created in tests for Linux
-    (fetchpatch {
-      url = "https://gerrit.openafs.org/changes/17051/revisions/c2549fee44f3820f102b841ae378a873f8e67edd/patch";
-      decode = "base64 -d";
-      hash = "sha256-iO84BoCpUgUxgZi1F3f2wbjUFQNksXZVQiyjXziByro=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoconf
     automake
diff --git a/pkgs/by-name/op/openafs/srcs.nix b/pkgs/by-name/op/openafs/srcs.nix
index 0da779c8c6be..6d40e3d288a0 100644
--- a/pkgs/by-name/op/openafs/srcs.nix
+++ b/pkgs/by-name/op/openafs/srcs.nix
@@ -1,16 +1,16 @@
 { fetchurl }:
 rec {
-  version = "1.8.16.1";
+  version = "1.8.17";
   src = fetchurl {
     url = "https://www.openafs.org/dl/openafs/${version}/openafs-${version}-src.tar.bz2";
-    hash = "sha256-z1kGdYmilUcePxD2RPDyFlETNHzIsK0Pu0EjJZoq8KI=";
+    hash = "sha256-E15AZOhONSZyF7tQTS1OcFVBM0gpTBAMj9cshXKSAlk=";
   };
 
   srcs = [
     src
     (fetchurl {
       url = "https://www.openafs.org/dl/openafs/${version}/openafs-${version}-doc.tar.bz2";
-      hash = "sha256-kZhKpuF1VEZC4d2z10ROwibq57oTTTfAXfEPu4CNnjA=";
+      hash = "sha256-U4u8KrMMErpI/Y0qRaQNHJE1AAPFviiGLfTt75Mvrmw=";
     })
   ];
 }
