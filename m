From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.systems: Internally translate -gnuabielfv<1,2> to -gnu + gcc.abi
Date: Sun, 22 Feb 2026 18:28:03 +0000
Message-ID: <493090.patch.c8ad50772a46@nixpkgs.nixlore.dev>
In-Reply-To: <493090@nixpkgs.nixlore.dev>
References: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090/commits/c8ad50772a460d9b4f296742badad3ce6c2c5658
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While GCC supports the powerpc64-unknown-linux-gnuabielfv1 & powerpc64-unknown-linux-gnuabielfv2 triplets, Clang does not.
So using these triplets while configuring compilers and other tools that build upon them leads to issues and hacks.

Instead, set the name that should be used for -gnuabielfv<1,2> to just -gnu, with an annotation of the actual ABI for
GCC / the cc-wrapper. This still allows isAbiElfv<1,2> inspections to work without resulting in triplets that are
unknown to Clang & rustc.
---
 lib/systems/examples.nix  |  6 ++++--
 lib/systems/parse.nix     |  3 +++
 lib/systems/platforms.nix | 33 +++++++++++++++++++++++----------
 3 files changed, 30 insertions(+), 12 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 64f329f2a3db..376af5701065 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -22,10 +22,12 @@ rec {
   };
 
   ppc64-elfv1 = {
-    config = "powerpc64-unknown-linux-gnuabielfv1";
+    # system instead of config, need environment to get parsed during pkgsCross
+    system = "powerpc64-unknown-linux-gnuabielfv1";
   };
   ppc64-elfv2 = {
-    config = "powerpc64-unknown-linux-gnuabielfv2";
+    # system instead of config, need environment to get parsed during pkgsCross
+    system = "powerpc64-unknown-linux-gnuabielfv2";
   };
   ppc64 = ppc64-elfv2;
   ppc64-musl = {
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 86f8c169d901..b18d9fdc1e40 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -727,10 +727,13 @@ rec {
       abi = "n32";
     };
 
+    # Clang does not understand these, ABI set via <platform>.gcc.abi & cc-wrapper
     gnuabielfv2 = {
+      name = "gnu";
       abi = "elfv2";
     };
     gnuabielfv1 = {
+      name = "gnu";
       abi = "elfv1";
     };
 
diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index d34eed4c38b9..070c555bc6af 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -6,6 +6,21 @@
 # optional fields; currently these are: linux-kernel, gcc, and rustc.
 
 { lib }:
+let
+  ppc64ForAbi = abi: {
+    linux-kernel = {
+      name = "powerpc64";
+
+      baseConfig = "ppc64_defconfig";
+      target = "vmlinux";
+      autoModules = true;
+    };
+
+    gcc = {
+      inherit abi;
+    };
+  };
+in
 rec {
   pc = {
     linux-kernel = {
@@ -36,15 +51,8 @@ rec {
     };
   };
 
-  ppc64 = {
-    linux-kernel = {
-      name = "powerpc64";
-
-      baseConfig = "ppc64_defconfig";
-      target = "vmlinux";
-      autoModules = true;
-    };
-  };
+  ppc64-elfv1 = ppc64ForAbi "elfv1";
+  ppc64-elfv2 = ppc64ForAbi "elfv2";
 
   ##
   ## ARM
@@ -630,7 +638,12 @@ rec {
       (import ./examples.nix { inherit lib; }).mipsel-linux-gnu
 
     else if platform.isPower64 then
-      if platform.isLittleEndian then powernv else ppc64
+      if platform.isLittleEndian then
+        powernv
+      else if platform.isAbiElfv2 then
+        ppc64-elfv2
+      else
+        ppc64-elfv1
 
     else if platform.isLoongArch64 then
       loongarch64-multiplatform
