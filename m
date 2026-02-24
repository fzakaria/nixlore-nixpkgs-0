From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs_2_3: 2.3.5 -> 2.3.6
Date: Tue, 24 Feb 2026 23:22:15 +0000
Message-ID: <493840.patch.cb30c2123422@nixpkgs.nixlore.dev>
In-Reply-To: <493840@nixpkgs.nixlore.dev>
References: <493840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493840/commits/cb30c21234224d378885ba2ed9ee4f595b395183
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openzfs/zfs/compare/zfs-2.3.5...zfs-2.3.6

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.3.6
(cherry picked from commit 3b4016d7385d154286c8ae49a193980f06861501)
---
 pkgs/os-specific/linux/zfs/2_3.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index 95ffd61de20b..8c26a68b877e 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -13,18 +13,10 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_3";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "6.17";
+  kernelMaxSupportedMajorMinor = "6.19";
 
   # this package should point to the latest release.
-  version = "2.3.5";
-
-  extraPatches = [
-    (fetchpatch {
-      name = "fix_llvm-21_-wuninitialized-const-pointer_warning.patch";
-      url = "https://github.com/openzfs/zfs/commit/9acedbaceec362d08a33ebfe7c4c7efcee81d094.patch";
-      hash = "sha256-bjMRuT8gsMuwCnrS5PfG9vYthRvcFaWCCfQbCTVZdpw=";
-    })
-  ];
+  version = "2.3.6";
 
   tests = {
     inherit (nixosTests.zfs) series_2_3;
@@ -38,5 +30,5 @@ callPackage ./generic.nix args {
     amarshall
   ];
 
-  hash = "sha256-zTDdoQWbguKeWjQH5+FOTDhxfs3e7UPFnUX8ZugHQy4=";
+  hash = "sha256-5p9UbOQ0WY+XeAO+btDyJ04nRnOQuEuwszduEV7cbso=";
 }
