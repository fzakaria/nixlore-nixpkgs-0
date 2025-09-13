From: "Ethan P." <eth-p+git@hidden.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-center: add GPU drivers to LD_LIBRARY_PATH
Date: Sat, 13 Sep 2025 01:40:44 +0000
Message-ID: <442525.patch.ddcde1fa9a72@nixpkgs.nixlore.dev>
In-Reply-To: <442525@nixpkgs.nixlore.dev>
References: <442525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442525/commits/ddcde1fa9a72a67505f1005fc9043a44abc73989
X-GitHub-Login: eth-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where NVIDIA cards will not show up on NixOS.

Under the hood, missioncenter-magpie executable uses nvtop to read
information for and stats about GPU devices. nvtop uses `dlopen` to
load vendor-specific libraries at runtime. For NVIDIA cards, this
requires having the appropriate version of `libnvidia-ml.so` available
under the LD_LIBRARY_PATH or RUNPATH.

Ideally, we would use `addDriverRunpath` directly to edit the
`missioncenter-magpie` RUNPATH. We instead have to wrap it with an
updated LD_LIBRARY_PATH to include the path which `addDriverRunpath`
would have added, as `$out/bin/missioncenter-magpie` is actually an
executable wrapper created by the `wrapGAppsHook4` hook.
---
 pkgs/by-name/mi/mission-center/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index 032229f82a60..d854f28325e1 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -39,6 +39,7 @@
   wayland,
 
   # magpie wrapper
+  addDriverRunpath,
   libGL,
   vulkan-loader,
 
@@ -128,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    addDriverRunpath
     blueprint-compiler
     cargo
     libxml2
@@ -178,6 +180,10 @@ stdenv.mkDerivation (finalAttrs: {
           libGL
           libdrm
           vulkan-loader
+
+          # NVIDIA support requires linking libnvidia-ml.so at runtime:
+          # https://github.com/Syllo/nvtop/blob/3.2.0/src/extract_gpuinfo_nvidia.c#L274-L276
+          addDriverRunpath.driverLink
         ]
       }"
   '';
