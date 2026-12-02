From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-media-driver{,-free}: allow disabling unfree code, fix license
Date: Wed, 02 Dec 2026 20:50:38 +0000
Message-ID: <596800.patch.9c0ce6e9826e@nixpkgs.nixlore.dev>
In-Reply-To: <596800@nixpkgs.nixlore.dev>
References: <596800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596800/commits/9c0ce6e9826e80d3ab708c377b0a879ab8d5cd11
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be read in the upstream README (https://github.com/intel/media-driver#build-options),
nonfree kernels are enabled by default. This makes it an option for the
nix package, also enabled by default.
We could also consider adding BUILD_KERNELS=ON to actually build these
free kernels.

(cherry picked from commit eee88faf27bf4621627ecfc77cc732649fa34372)
---
 pkgs/by-name/in/intel-media-driver/package.nix | 14 ++++++++++----
 pkgs/top-level/all-packages.nix                |  4 ++++
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index 9af214ca6476..c3ce1aabaa3f 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -9,6 +9,7 @@
   libpciaccess,
   intel-gmmlib,
   libdrm,
+  enableUnfree ? true,
   enableX11 ? stdenv.hostPlatform.isLinux,
   libx11,
   nix-update-script,
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DINSTALL_DRIVER_SYSCONF=OFF"
     "-DLIBVA_DRIVERS_PATH=${placeholder "out"}/lib/dri"
+    (lib.cmakeBool "ENABLE_NONFREE_KERNELS" enableUnfree)
     # Works only on hosts with suitable CPUs.
     "-DMEDIA_RUN_TEST_SUITE=OFF"
     "-DMEDIA_BUILD_FATAL_WARNINGS=OFF"
@@ -93,10 +95,14 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/intel/media-driver";
     changelog = "https://github.com/intel/media-driver/releases/tag/intel-media-${finalAttrs.version}";
-    license = with lib.licenses; [
-      bsd3
-      mit
-    ];
+    license =
+      with lib.licenses;
+      [
+        bsd3
+        mit
+      ]
+      # See upstream README on unfree components; we use this license to keep things working
+      ++ lib.optionals enableUnfree [ unfreeRedistributableFirmware ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20fb45424cf4..acdbc7fd4333 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5425,6 +5425,10 @@ with pkgs;
     callPackages ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { }
   );
 
+  intel-media-driver-free = intel-media-driver.override {
+    enableUnfree = false;
+  };
+
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix { };
 
   iso-flags-png-320x240 = iso-flags.overrideAttrs (oldAttrs: {
