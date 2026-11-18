From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig_0_13: drop
Date: Wed, 18 Nov 2026 14:20:17 +0000
Message-ID: <589933.patch.670a7e817eda@nixpkgs.nixlore.dev>
In-Reply-To: <589933@nixpkgs.nixlore.dev>
References: <589933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589933/commits/670a7e817eda5ee3dbdb7ed72d82b4f7d81f6c96
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zig 0.13 depends on the rather old and unmaintained llvm 18, which is
soon to be removed from nixpkgs. it was released in june 2024, and we
have all newer versions. it's time for it to go.
---
 pkgs/development/compilers/zig/default.nix |  4 ---
 pkgs/development/compilers/zig/generic.nix | 30 +++++-----------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 --
 4 files changed, 8 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index a2e3764cc857..7c92eb9b8a72 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -10,10 +10,6 @@
 }:
 let
   versions = {
-    "0.13.0" = {
-      llvmPackages = llvmPackages_18;
-      hash = "sha256-5qSiTq+UWGOwjDVZMIrAt2cDKHkyNPBSAEjpRQUByFM=";
-    };
     "0.14.1" = {
       llvmPackages = llvmPackages_19;
       hash = "sha256-DhVJIY/z12PJZdb5j4dnCRb7k1CmeQVOnayYRP8azDI=";
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index a377293128fb..d300608b5d15 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -84,37 +84,21 @@ stdenv.mkDerivation (finalAttrs: {
     export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache";
   '';
 
-  postPatch =
-    # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
-    # work in Nix's sandbox. Use env from our coreutils instead.
-    ''
-      substituteInPlace lib/std/zig/system.zig \
-        --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
-    ''
-    # Zig tries to access xcrun and xcode-select at the absolute system path to query the macOS SDK
-    # location, which does not work in the darwin sandbox.
-    # Upstream issue: https://github.com/ziglang/zig/issues/22600
-    # Note that while this fix is already merged upstream and will be included in 0.14+,
-    # we can't fetchpatch the upstream commit as it won't cleanly apply on older versions,
-    # so we substitute the paths instead.
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "0.14") ''
-      substituteInPlace lib/std/zig/system/darwin.zig \
-        --replace-fail /usr/bin/xcrun xcrun \
-        --replace-fail /usr/bin/xcode-select xcode-select
-    '';
+  # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
+  # work in Nix's sandbox. Use env from our coreutils instead.
+  postPatch = ''
+    substituteInPlace lib/std/zig/system.zig \
+      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
+  '';
 
   postBuild =
     if lib.versionAtLeast finalAttrs.version "0.17" then
       ''
         ZIG_LIB_DIR=$(pwd)/stage3/lib/zig stage3/bin/zig build langref -Dversion-string=${finalAttrs.version}
       ''
-    else if lib.versionAtLeast finalAttrs.version "0.14" then
-      ''
-        stage3/bin/zig build langref --zig-lib-dir $(pwd)/stage3/lib/zig
-      ''
     else
       ''
-        stage3/bin/zig build langref
+        stage3/bin/zig build langref --zig-lib-dir $(pwd)/stage3/lib/zig
       '';
 
   postInstall = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 78513f76a073..ac80564dd2dc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3376,6 +3376,7 @@ mapAliases {
   zfsStable = throw "'zfsStable' has been renamed to/replaced by 'zfs'"; # Converted to throw 2025-10-27
   zfsUnstable = throw "'zfsUnstable' has been renamed to/replaced by 'zfs_unstable'"; # Converted to throw 2025-10-27
   zig_0_12 = throw "zig 0.12 has been removed, upgrade to a newer version instead"; # Added 2025-08-18
+  zig_0_13 = throw "zig 0.13 has been removed, upgrade to a newer version instead"; # Added 2026-11-18
   zigbee2mqtt_1 = throw "Zigbee2MQTT 1.x has been removed, upgrade to the unversioned attribute."; # Added 2025-08-11
   zigbee2mqtt_2 = zigbee2mqtt; # Added 2025-08-11
   zinc = throw "'zinc' has been renamed to/replaced by 'zincsearch'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3caa339be39c..9dee0b7c8b65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6286,14 +6286,12 @@ with pkgs;
     (rec {
       zigPackages = recurseIntoAttrs (callPackage ../development/compilers/zig { });
 
-      zig_0_13 = zigPackages."0.13";
       zig_0_14 = zigPackages."0.14";
       zig_0_15 = zigPackages."0.15";
       zig_0_16 = zigPackages."0.16";
       zig_0_17 = zigPackages."0.17";
     })
     zigPackages
-    zig_0_13
     zig_0_14
     zig_0_15
     zig_0_16
