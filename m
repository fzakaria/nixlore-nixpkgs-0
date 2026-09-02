From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] optee-os: add Allwinner A64 and Rockchip RK3399/RK3588 instances
Date: Wed, 02 Sep 2026 23:15:29 +0000
Message-ID: <559318.patch.5cb33dae4504@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/5cb33dae4504babeb90cd62866928572bea64074
X-GitHub-Login: raducu427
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
index f9d41e084ad6..4f1373ce339b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5181,8 +5181,11 @@ with pkgs;
 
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
