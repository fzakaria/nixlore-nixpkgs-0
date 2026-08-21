From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs_2_4: 2.4.3 -> 2.4.4
Date: Fri, 21 Aug 2026 23:10:14 +0000
Message-ID: <555231.patch.787089672e6e@nixpkgs.nixlore.dev>
In-Reply-To: <555231@nixpkgs.nixlore.dev>
References: <555231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555231/commits/787089672e6e4f297e626c7802b8d6f212fed915
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.4.3...zfs-2.4.4

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.4.4
---
 pkgs/os-specific/linux/zfs/2_4.nix      | 22 ++++------------------
 pkgs/os-specific/linux/zfs/unstable.nix | 22 ++++------------------
 2 files changed, 8 insertions(+), 36 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index d51c121c7b9e..b3f4ea1291a5 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -3,7 +3,6 @@
   lib,
   nixosTests,
   stdenv,
-  fetchpatch,
   ...
 }@args:
 
@@ -13,26 +12,13 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_4";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.0";
+  kernelMaxSupportedMajorMinor = "7.2";
 
   # this package should point to the latest release.
-  version = "2.4.3";
+  version = "2.4.4";
 
   # if adding a patch here, check if it also needs to be applied to zfs_unstable
-  extraPatches = [
-    # https://github.com/openzfs/zfs/issues/18366
-    # dedup data corruption fix unreleased as of OpenZFS 2.4.3
-    (fetchpatch {
-      url = "https://github.com/openzfs/zfs/commit/6fb72fda0f60d9efb591e320f83f78b19ec451cc.patch?full_index=1";
-      hash = "sha256-UuSVmO61Ux5S3F+JAtRnHyeVS4EFobDTKBuD5s8PI+k=";
-    })
-    # backport kernel memory corruption fix
-    # https://github.com/openzfs/zfs/issues/18787
-    (fetchpatch {
-      url = "https://github.com/openzfs/zfs/commit/223b8bc446851e5e796e5446ac24d03bbf468f43.patch?full_index=1";
-      hash = "sha256-I29A+NLYLzy7cMC8FQpBdSYbjFu/kscgTW8mAauPVf4=";
-    })
-  ];
+  extraPatches = [ ];
 
   tests = {
     inherit (nixosTests.zfs) series_2_4;
@@ -46,5 +32,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-I1wLbstr0cFiGsyynP9kJ9ATRp/2b+fnnsdz0up+IzM=";
+  hash = "sha256-ZgfHTPsNoeDq6GKP4Xiti7Keis3vIZLDaTGQjgCItIc=";
 }
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 8cb42a2393a9..d599f75359e7 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -1,7 +1,6 @@
 {
   callPackage,
   nixosTests,
-  fetchpatch,
   ...
 }@args:
 
@@ -11,36 +10,23 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_unstable";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.0";
+  kernelMaxSupportedMajorMinor = "7.2";
 
   # this package should point to a version / git revision compatible with the latest kernel release
   # IMPORTANT: Always use a tagged release candidate or commits from the
   # zfs-<version>-staging branch, because this is tested by the OpenZFS
   # maintainers.
-  version = "2.4.3";
+  version = "2.4.4";
   # rev = "";
 
   # if adding a patch here, check if it also needs to be applied to the stable branches
-  extraPatches = [
-    # https://github.com/openzfs/zfs/issues/18366
-    # dedup data corruption fix unreleased as of OpenZFS 2.4.3
-    (fetchpatch {
-      url = "https://github.com/openzfs/zfs/commit/6fb72fda0f60d9efb591e320f83f78b19ec451cc.patch?full_index=1";
-      hash = "sha256-UuSVmO61Ux5S3F+JAtRnHyeVS4EFobDTKBuD5s8PI+k=";
-    })
-    # backport kernel memory corruption fix
-    # https://github.com/openzfs/zfs/issues/18787
-    (fetchpatch {
-      url = "https://github.com/openzfs/zfs/commit/223b8bc446851e5e796e5446ac24d03bbf468f43.patch?full_index=1";
-      hash = "sha256-I29A+NLYLzy7cMC8FQpBdSYbjFu/kscgTW8mAauPVf4=";
-    })
-  ];
+  extraPatches = [ ];
 
   tests = {
     inherit (nixosTests.zfs) unstable;
   };
 
-  hash = "sha256-I1wLbstr0cFiGsyynP9kJ9ATRp/2b+fnnsdz0up+IzM=";
+  hash = "sha256-ZgfHTPsNoeDq6GKP4Xiti7Keis3vIZLDaTGQjgCItIc=";
 
   extraLongDescription = ''
     This is "unstable" ZFS, and will usually be a pre-release version of ZFS.
