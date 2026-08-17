From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] optee-os: add Allwinner A64 and Rockchip RK3399/RK3588 instances
Date: Mon, 17 Aug 2026 13:22:51 +0000
Message-ID: <553657.patch.2236ef14f821@nixpkgs.nixlore.dev>
In-Reply-To: <553657@nixpkgs.nixlore.dev>
References: <553657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553657/commits/2236ef14f8210f29e7413247266411179057cf9b
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sunxi and rockchip platforms are in-tree in the pinned 4.7.0
release, and pair with the existing armTrustedFirmware and u-boot
instances for the same SoCs. All three build natively for aarch64.

Assisted-by: Claude Code with DeepSeek v4 Pro
---
 pkgs/misc/optee-os/default.nix  | 23 ++++++++++++++++++++++-
 pkgs/top-level/all-packages.nix |  5 ++++-
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index c5670f9fd285..e3ae0d25a8d8 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -112,7 +112,10 @@ let
           homepage = "https://github.com/OP-TEE/optee_os";
           changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
           license = lib.licenses.bsd2;
-          maintainers = [ lib.maintainers.jmbaur ];
+          maintainers = [
+            lib.maintainers.jmbaur
+            lib.maintainers.tomfitzhenry
+          ];
         }
         // extraMeta;
       }
@@ -134,4 +137,22 @@ in
     extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_armv8a" ];
     extraMeta.platforms = [ "aarch64-linux" ];
   };
+
+  opteeAllwinnerA64 = buildOptee {
+    platform = "sunxi";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=sun50i_a64" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeRockchipRK3399 = buildOptee {
+    platform = "rockchip";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rk3399" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeRockchipRK3588 = buildOptee {
+    platform = "rockchip";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rk3588" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d03c83e532f2..57215192bad4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5183,8 +5183,11 @@ with pkgs;
 
   inherit (callPackage ../misc/optee-os { })
     buildOptee
-    opteeQemuArm
+    opteeAllwinnerA64
     opteeQemuAarch64
+    opteeQemuArm
+    opteeRockchipRK3399
+    opteeRockchipRK3588
     ;
 
   patchelf = callPackage ../development/tools/misc/patchelf { };
