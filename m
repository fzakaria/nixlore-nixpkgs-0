From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.cross.sanity: turn into attrset
Date: Sat, 26 Jul 2025 21:12:58 +0000
Message-ID: <428706.patch.81be30710dda@nixpkgs.nixlore.dev>
In-Reply-To: <428706@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706/commits/81be30710dda4005ae3f2ad2fb83e1e7f5224ff3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 74 ++++++++++++++++++-------------------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 7311c6695e49..a41573624f9c 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -176,43 +176,43 @@ let
   # so we can ask @ofborg to check it, yet should have good examples
   # of things that often break.  So, no buckshot `mapTestOnCross`
   # calls here.
-  sanity = [
-    mbuffer
-    #pkgs.pkgsCross.gnu64.bash # https://github.com/NixOS/nixpkgs/issues/243164
-    pkgs.gcc_multi.cc
-    pkgs.pkgsMusl.stdenv
-    pkgs.pkgsLLVM.stdenv
-    pkgs.pkgsStatic.bash
-    #pkgs.pkgsCross.gnu64_simplekernel.bash   # https://github.com/NixOS/nixpkgs/issues/264989
-    pkgs.pkgsCross.arm-embedded.stdenv
-    pkgs.pkgsCross.sheevaplug.stdenv # for armv5tel
-    pkgs.pkgsCross.raspberryPi.stdenv # for armv6l
-    pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv
-    pkgs.pkgsCross.m68k.stdenv
-    pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc
-    pkgs.pkgsCross.powernv.pkgsBuildTarget.gcc
-    pkgs.pkgsCross.s390.stdenv
-    pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
-    pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
-    pkgs.pkgsCross.mingwW64.stdenv
-    # Uses the expression that is used by the most cross-compil_ed_ GHCs
-    pkgs.pkgsCross.riscv64.haskell.compiler.native-bignum.ghc948
-
-  ]
-  ++ lib.optionals (with pkgs.stdenv.buildPlatform; isx86_64 && isLinux) [
-    # Musl-to-glibc cross on the same architecture tends to turn up
-    # lots of interesting corner cases.  Only expected to work for
-    # x86_64-linux buildPlatform.
-    pkgs.pkgsMusl.pkgsCross.gnu64.hello
-
-    # Two web browsers -- exercises almost the entire packageset
-    pkgs.pkgsCross.aarch64-multiplatform.qutebrowser-qt5
-    pkgs.pkgsCross.aarch64-multiplatform.firefox
-
-    # Uses pkgsCross.riscv64-embedded; see https://github.com/NixOS/nixpkgs/issues/267859
-    pkgs.spike
-  ];
-
+  sanity = lib.recurseIntoAttrs (
+    {
+      inherit mbuffer;
+      # gnu64-bash = pkgs.pkgsCross.gnu64.bash; # https://github.com/NixOS/nixpkgs/issues/243164
+      gcc_multi-cc = pkgs.gcc_multi.cc;
+      musl-stdenv = pkgs.pkgsMusl.stdenv;
+      llvm-stdenv = pkgs.pkgsLLVM.stdenv;
+      static-bash = pkgs.pkgsStatic.bash;
+      # gnu64_simplekernel-bash = pkgs.pkgsCross.gnu64_simplekernel.bash;   # https://github.com/NixOS/nixpkgs/issues/264989
+      arm-embedded-stdenv = pkgs.pkgsCross.arm-embedded.stdenv;
+      sheevaplug-stdenv = pkgs.pkgsCross.sheevaplug.stdenv; # for armv5tel
+      raspberrypi-stdenv = pkgs.pkgsCross.raspberryPi.stdenv; # for armv6l
+      armv7l-hf-multiplatform-stdenv = pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv;
+      m68k-stdenv = pkgs.pkgsCross.m68k.stdenv;
+      aarch64-multiplatform-build-target-gcc = pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc;
+      powernv-build-target-gcc = pkgs.pkgsCross.powernv.pkgsBuildTarget.gcc;
+      s390-stdenv = pkgs.pkgsCross.s390.stdenv;
+      mips64el-linux-gnuabi64-stdenv = pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv;
+      mips64el-linux-gnuabin32-stdenv = pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv;
+      mingwW64-stdenv = pkgs.pkgsCross.mingwW64.stdenv;
+      # Uses the expression that is used by the most cross-compil_ed_ GHCs
+      riscv64-ghc = pkgs.pkgsCross.riscv64.haskell.compiler.native-bignum.ghc948;
+    }
+    // lib.optionalAttrs (with pkgs.stdenv.buildPlatform; isx86_64 && isLinux) {
+      # Musl-to-glibc cross on the same architecture tends to turn up
+      # lots of interesting corner cases.  Only expected to work for
+      # x86_64-linux buildPlatform.
+      musl-gnu64-hello = pkgs.pkgsMusl.pkgsCross.gnu64.hello;
+
+      # Two web browsers -- exercises almost the entire packageset
+      aarch64-multiplatform-qutebrowser-qt5 = pkgs.pkgsCross.aarch64-multiplatform.qutebrowser-qt5;
+      aarch64-multiplatform-firefox = pkgs.pkgsCross.aarch64-multiplatform.firefox;
+
+      # Uses pkgsCross.riscv64-embedded; see https://github.com/NixOS/nixpkgs/issues/267859
+      inherit (pkgs) spike;
+    }
+  );
 in
 {
   gcc = lib.recurseIntoAttrs (
