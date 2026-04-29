From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Wed, 29 Apr 2026 23:35:31 +0000
Message-ID: <514892.patch.3fa9e6e9cc23@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892/commits/3fa9e6e9cc23086723b0d7b8761ebdcfd01ff6e8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC's host binaries (notably the gcc driver) are linked as fixed-address
EXEC by default, with the lowest LOAD segment at 0x10000. On systems
where vm.mmap_min_addr is higher than that — including the RISE RISC-V
Runners (https://riseproject.dev/2026/03/24/announcing-the-rise-risc-v-runners-free-native-risc-v-ci-on-github/),
which run as Kubernetes pods on Scaleway EM-RV1 boards — the kernel
refuses the fixed mmap and the bootstrap cc segfaults on the very first
\`expand-response-params\` compile. The whole stdenv bootstrap then dies
with cascading 'C compiler cannot create executables' errors.

GCC 14 introduced --enable-host-pie, which links the host gcc binaries
as PIE so the kernel can load them anywhere. Wire that flag through and
turn it on when building bootGCC for stdenv bootstrap-tools.

Original diagnosis on a DC ROMA II laptop: https://tristanxr.com/post/dc-roma-ii-nix/
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 4 ++++
 pkgs/development/compilers/gcc/default.nix                | 2 ++
 pkgs/stdenv/linux/make-bootstrap-tools.nix                | 1 +
 3 files changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index e2c735c0751f..043d0cc9c9cf 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -21,6 +21,7 @@
   disableGdbPlugin ? !enablePlugin,
   enableShared,
   enableDefaultPie,
+  enableHostPie ? false,
   targetPrefix,
 
   langC,
@@ -286,6 +287,9 @@ let
     ++ lib.optionals enableDefaultPie [
       "--enable-default-pie"
     ]
+    ++ lib.optionals enableHostPie [
+      "--enable-host-pie"
+    ]
     ++ lib.optionals langJit [
       "--enable-host-shared"
     ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..8fb6125709ef 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -20,6 +20,7 @@
   staticCompiler ? false,
   enableShared ? stdenv.targetPlatform.hasSharedLibraries,
   enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
+  enableHostPie ? false,
   enableLTO ? stdenv.hostPlatform.hasSharedLibraries,
   texinfo ? null,
   perl ? null, # optional, for texi2pod (then pod2man)
@@ -141,6 +142,7 @@ let
       disableBootstrap
       disableGdbPlugin
       enableDefaultPie
+      enableHostPie
       enableLTO
       enableMultilib
       enablePlugin
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 6a1507df734d..7f5e63983e2f 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -50,6 +50,7 @@ rec {
   bootGCC = pkgs.gcc.cc.override {
     enableLTO = false;
     isl = null;
+    enableHostPie = pkgs.lib.versionAtLeast pkgs.gcc.cc.version "14";
   };
 
   bootBinutils = pkgs.binutils.bintools.override {
