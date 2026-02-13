From: "Narrator" <dethereal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nvidia-open: fix 580.126.09 build on linux 6.19
Date: Fri, 13 Feb 2026 14:20:06 +0000
Message-ID: <490123.patch.6d1a9a26e00b@nixpkgs.nixlore.dev>
In-Reply-To: <490123@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123/commits/6d1a9a26e00b23a87ba90c54a478cd5c10fec84c
X-GitHub-Login: TheNarratorsFrevor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 270 ++++++++++--------
 .../nvidia-x11/kernel-6.19-580.126.09.patch   |  35 +++
 2 files changed, 181 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 2084739545f4..7ddc7823b60e 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -1,68 +1,67 @@
-{
-  version,
-  url ? null,
-  sha256_32bit ? null,
-  sha256_64bit,
-  sha256_aarch64 ? null,
-  openSha256 ? null,
-  settingsSha256 ? null,
-  settingsVersion ? null,
-  persistencedSha256 ? null,
-  persistencedVersion ? null,
-  fabricmanagerSha256 ? null,
-  fabricmanagerVersion ? null,
-  useGLVND ? true,
-  useProfiles ? true,
-  preferGtk2 ? false,
-  settings32Bit ? false,
-  useSettings ? true,
-  usePersistenced ? true,
-  useFabricmanager ? false,
-  ibtSupport ? false,
-
-  prePatch ? null,
-  postPatch ? null,
-  patchFlags ? null,
-  patches ? [ ],
-  patchesOpen ? [ ],
-  preInstall ? null,
-  postInstall ? null,
-  broken ? false,
-  brokenOpen ? broken,
+{ version
+, url ? null
+, sha256_32bit ? null
+, sha256_64bit
+, sha256_aarch64 ? null
+, openSha256 ? null
+, settingsSha256 ? null
+, settingsVersion ? null
+, persistencedSha256 ? null
+, persistencedVersion ? null
+, fabricmanagerSha256 ? null
+, fabricmanagerVersion ? null
+, useGLVND ? true
+, useProfiles ? true
+, preferGtk2 ? false
+, settings32Bit ? false
+, useSettings ? true
+, usePersistenced ? true
+, useFabricmanager ? false
+, ibtSupport ? false
+, prePatch ? null
+, postPatch ? null
+, patchFlags ? null
+, patches ? [ ]
+, patchesOpen ? [ ]
+, preInstall ? null
+, postInstall ? null
+, broken ? false
+, brokenOpen ? broken
+,
 }@args:
 
-{
-  lib,
-  stdenv,
-  runCommandLocal,
-  patchutils,
-  callPackage,
-  pkgs,
-  pkgsi686Linux,
-  fetchurl,
-  fetchzip,
-  kernel ? null,
-  kernelModuleMakeFlags ? [ ],
-  perl,
-  nukeReferences,
-  which,
-  libarchive,
-  jq,
-  # Whether to build the libraries only (i.e. not the kernel module or
+{ lib
+, stdenv
+, runCommandLocal
+, patchutils
+, callPackage
+, pkgs
+, pkgsi686Linux
+, fetchurl
+, fetchzip
+, kernel ? null
+, kernelModuleMakeFlags ? [ ]
+, perl
+, nukeReferences
+, which
+, libarchive
+, jq
+, # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
   # Linux.
-  libsOnly ? false,
-  # don't include the bundled 32-bit libraries on 64-bit platforms,
+  libsOnly ? false
+, # don't include the bundled 32-bit libraries on 64-bit platforms,
   # even if it’s in downloaded binary
-  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux",
-  # 32 bit libs only version of this package
-  lib32 ? null,
-  # Whether to extract the GSP firmware, datacenter drivers needs to extract the
+  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux"
+, # 32 bit libs only version of this package
+  lib32 ? null
+, # Whether to extract the GSP firmware, datacenter drivers needs to extract the
   # firmware
-  firmware ? openSha256 != null || useFabricmanager,
-  # Whether the user accepts the NVIDIA Software License
-  config,
-  acceptLicense ? config.nvidia.acceptLicense or false,
+  firmware ? openSha256 != null || useFabricmanager
+, # Whether the user accepts the NVIDIA Software License
+  config
+, acceptLicense ? config.nvidia.acceptLicense or false
+,
 }:
 
 assert !libsOnly -> kernel != null;
@@ -151,41 +150,44 @@ stdenv.mkDerivation (finalAttrs: {
     if !acceptLicense && (openSha256 == null) then
       throwLicense
     else if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        urls =
-          if args ? url then
-            [ args.url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_64bit;
-      }
+      fetchurl
+        {
+          urls =
+            if args ? url then
+              [ args.url ]
+            else
+              [
+                "https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
+                "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
+              ];
+          sha256 = sha256_64bit;
+        }
     else if stdenv.hostPlatform.system == "i686-linux" then
-      fetchurl {
-        urls =
-          if args ? url then
-            [ args.url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_32bit;
-      }
+      fetchurl
+        {
+          urls =
+            if args ? url then
+              [ args.url ]
+            else
+              [
+                "https://us.download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
+                "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
+              ];
+          sha256 = sha256_32bit;
+        }
     else if stdenv.hostPlatform.system == "aarch64-linux" && sha256_aarch64 != null then
-      fetchurl {
-        urls =
-          if args ? url then
-            [ args.url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_aarch64;
-      }
+      fetchurl
+        {
+          urls =
+            if args ? url then
+              [ args.url ]
+            else
+              [
+                "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+                "https://download.nvidia.com/XFree86/Linux-aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+              ];
+          sha256 = sha256_aarch64;
+        }
     else
       throw "nvidia-x11 does not support platform ${stdenv.hostPlatform.system}";
 
@@ -245,11 +247,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru =
     let
       fetchFromGithubOrNvidia =
-        {
-          owner,
-          repo,
-          rev,
-          ...
+        { owner
+        , repo
+        , rev
+        , ...
         }@args:
         let
           args' = removeAttrs args [
@@ -273,24 +274,41 @@ stdenv.mkDerivation (finalAttrs: {
         );
     in
     {
-      open = lib.mapNullable (
-        hash:
-        callPackage ./open.nix {
-          inherit hash;
-          nvidia_x11 = finalAttrs.finalPackage;
-          patches =
-            (map (rewritePatch {
-              from = "kernel";
-              to = "kernel-open";
-            }) patches)
-            ++ patchesOpen
-            ++ lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.19") [
-              # THIS PATCH SHOULD BE REMOVED IF THIS IS EVER MERGED INTO MAINLINE NVIDIA-OPEN
-              ./kernel-6.19.patch
-            ];
-          broken = brokenOpen;
-        }
-      ) openSha256;
+      open = lib.mapNullable
+        (
+          hash:
+          callPackage ./open.nix {
+            inherit hash;
+            nvidia_x11 = finalAttrs.finalPackage;
+            patches =
+              (map
+                (rewritePatch {
+                  from = "kernel";
+                  to = "kernel-open";
+                })
+                patches)
+              ++ patchesOpen
+              ++ lib.optionals
+                (
+                  lib.versionAtLeast kernel.modDirVersion "6.19"
+                  && lib.versionOlder kernel.modDirVersion "6.20"
+                  && version == "580.126.09"
+                ) [
+                ./kernel-6.19-580.126.09.patch
+              ]
+              ++ lib.optionals
+                (
+                  lib.versionAtLeast kernel.modDirVersion "6.19"
+                  && lib.versionOlder kernel.modDirVersion "6.20"
+                  && version == "590.48.01"
+                ) [
+                ./kernel-6.19.patch
+              ];
+
+            broken = brokenOpen;
+          }
+        )
+        openSha256;
       settings =
         if useSettings then
           (if settings32Bit then pkgsi686Linux.callPackage else callPackage)
@@ -304,19 +322,23 @@ stdenv.mkDerivation (finalAttrs: {
           { };
       persistenced =
         if usePersistenced then
-          lib.mapNullable (
-            hash:
-            callPackage (import ./persistenced.nix finalAttrs.finalPackage hash) {
-              fetchFromGitHub = fetchFromGithubOrNvidia;
-            }
-          ) persistencedSha256
+          lib.mapNullable
+            (
+              hash:
+              callPackage (import ./persistenced.nix finalAttrs.finalPackage hash) {
+                fetchFromGitHub = fetchFromGithubOrNvidia;
+              }
+            )
+            persistencedSha256
         else
           { };
       fabricmanager =
         if useFabricmanager then
-          lib.mapNullable (
-            hash: callPackage (import ./fabricmanager.nix finalAttrs.finalPackage hash) { }
-          ) fabricmanagerSha256
+          lib.mapNullable
+            (
+              hash: callPackage (import ./fabricmanager.nix finalAttrs.finalPackage hash) { }
+            )
+            fabricmanagerSha256
         else
           { };
       settingsVersion = if settingsVersion != null then settingsVersion else finalAttrs.version;
diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch b/pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch
new file mode 100644
index 000000000000..2a0de54bdd4b
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-6.19-580.126.09.patch
@@ -0,0 +1,35 @@
+--- a/kernel-open/nvidia-uvm/uvm_hmm.c	1970-01-01 01:00:01.000000000 +0100
++++ b/kernel-open/nvidia-uvm/uvm_hmm.c	2026-02-14 22:47:12.157977258 +0100
+@@ -56,6 +56,7 @@
+ #include <linux/userfaultfd_k.h>
+ #include <linux/memremap.h>
+ #include <linux/wait.h>
++#include <linux/version.h>
+ 
+ #include "uvm_common.h"
+ #include "uvm_gpu.h"
+@@ -78,12 +79,22 @@
+ // Pass 0 as the order, when actual large order support is added this
+ // function will need to be revisited
+ //
++
+ #if defined(NV_ZONE_DEVICE_PAGE_INIT_HAS_ORDER_ARG)
+-#define ZONE_DEVICE_PAGE_INIT(page)   zone_device_page_init(page, 0)
++# if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 19, 0)
++#  define ZONE_DEVICE_PAGE_INIT(page) zone_device_page_init(page, page_pgmap(page), 0)
++# else
++#  define ZONE_DEVICE_PAGE_INIT(page) zone_device_page_init(page, 0)
++# endif
+ #else
+-#define ZONE_DEVICE_PAGE_INIT(page)   zone_device_page_init(page)
++# if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 19, 0)
++#  define ZONE_DEVICE_PAGE_INIT(page) zone_device_page_init(page, page_pgmap(page), 0)
++# else
++#  define ZONE_DEVICE_PAGE_INIT(page) zone_device_page_init(page)
++# endif
+ #endif
+ 
++
+ // The function nv_PageSwapCache() wraps the check for page swap cache flag in
+ // order to support a wide variety of kernel versions.
+ // The function PageSwapCache() is removed after 32f51ead3d77 ("mm: remove
