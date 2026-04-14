From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: add C-SKY (csky) cross-compilation support
Date: Tue, 14 Apr 2026 21:17:45 +0000
Message-ID: <510104.patch.678b35583df6@nixpkgs.nixlore.dev>
In-Reply-To: <510104@nixpkgs.nixlore.dev>
References: <510104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510104/commits/678b35583df6db2b6869eae95c2b7f507241cf88
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 lib/platforms/generate.nix                            |  2 ++
 lib/platforms/generated.json                          |  8 ++++++++
 lib/systems/examples.nix                              |  4 ++++
 lib/systems/inspect.nix                               |  6 ++++++
 lib/systems/parse.nix                                 | 11 +++++++++++
 .../compilers/gcc/common/platform-flags.nix           |  2 +-
 6 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index b4a95441c39e..e6a79eed91c4 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -46,6 +46,7 @@ let
     "armv6l-linux"
     "armv7a-linux"
     "armv7l-linux"
+    "csky-linux"
     "i686-linux"
     "loongarch64-linux"
     "m68k-linux"
@@ -153,6 +154,7 @@ in
   x86 = filterDoubles predicates.isx86;
   i686 = filterDoubles predicates.isi686;
   x86_64 = filterDoubles predicates.isx86_64;
+  csky = filterDoubles predicates.isCsky;
   microblaze = filterDoubles predicates.isMicroBlaze;
   mips = filterDoubles predicates.isMips;
   mmix = filterDoubles predicates.isMmix;
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index fdd1007f1a89..cc45ab67cf19 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -51,6 +51,7 @@
     "armv6l-linux",
     "armv7a-linux",
     "armv7l-linux",
+    "csky-linux",
     "i686-linux",
     "loongarch64-linux",
     "m68k-linux",
@@ -156,6 +157,9 @@
     "s390-none",
     "s390x-none"
   ],
+  "csky": [
+    "csky-linux"
+  ],
   "cygwin": [
     "i686-cygwin",
     "x86_64-cygwin"
@@ -201,6 +205,7 @@
     "x86_64-linux",
     "aarch64-linux",
     "arc-linux",
+    "csky-linux",
     "i686-linux",
     "loongarch64-linux",
     "m68k-linux",
@@ -247,6 +252,7 @@
     "armv6l-linux",
     "armv7a-linux",
     "armv7l-linux",
+    "csky-linux",
     "i686-linux",
     "loongarch64-linux",
     "m68k-linux",
@@ -284,6 +290,7 @@
     "armv6l-linux",
     "armv7a-linux",
     "armv7l-linux",
+    "csky-linux",
     "i686-linux",
     "loongarch64-linux",
     "sh4-linux",
@@ -437,6 +444,7 @@
     "armv6l-linux",
     "armv7a-linux",
     "armv7l-linux",
+    "csky-linux",
     "i686-linux",
     "loongarch64-linux",
     "m68k-linux",
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 727007bc13c7..9d72efb49c92 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -221,6 +221,10 @@ rec {
     config = "or1k-elf";
   };
 
+  csky = {
+    config = "csky-unknown-linux-gnuabiv2";
+  };
+
   m68k = {
     config = "m68k-unknown-linux-gnu";
   };
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d5307dc7fa8d..4ae79734b543 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -156,6 +156,11 @@ rec {
         family = "arm";
       };
     };
+    isCsky = {
+      cpu = {
+        family = "csky";
+      };
+    };
     isMicroBlaze = {
       cpu = {
         family = "microblaze";
@@ -430,6 +435,7 @@ rec {
         gnueabihf
         gnuabielfv1
         gnuabielfv2
+        gnuabiv2
       ];
     isMusl =
       with abis;
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0b0bfea69adb..9749706eeb27 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -220,6 +220,12 @@ rec {
         arch = "armv8-a";
       };
 
+      csky = {
+        bits = 32;
+        significantByte = littleEndian;
+        family = "csky";
+      };
+
       i386 = {
         bits = 32;
         significantByte = littleEndian;
@@ -740,6 +746,10 @@ rec {
     gnuabielfv1 = {
       abi = "elfv1";
     };
+    # C-SKY ABIv2, unrelated to PowerPC64 ELFv2 (gnuabielfv2).
+    gnuabiv2 = {
+      abi = "v2";
+    };
 
     musleabi = {
       float = "soft";
@@ -1034,6 +1044,7 @@ rec {
               gnuabi64 = abis.muslabi64;
               gnuabielfv2 = abis.musl;
               gnuabielfv1 = abis.musl;
+              gnuabiv2 = abis.musl;
               # The following entries ensure that this function is idempotent.
               musleabi = abis.musleabi;
               musleabihf = abis.musleabihf;
diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index 7c1a04435076..1deb80719d30 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -13,7 +13,7 @@ lib.concatLists [
   (lib.optional (
     with targetPlatform; !isLoongArch64 && !isMips && !isRiscV && !isS390 && !isAarch64Darwin && p ? cpu
   ) "--with-cpu=${p.cpu}")
-  (lib.optional (p ? abi) "--with-abi=${p.abi}")
+  (lib.optional (!targetPlatform.isCsky && p ? abi) "--with-abi=${p.abi}")
   (lib.optional (p ? fpu) "--with-fpu=${p.fpu}")
   (lib.optional (p ? float) "--with-float=${p.float}")
   (lib.optional (p ? mode) "--with-mode=${p.mode}")
