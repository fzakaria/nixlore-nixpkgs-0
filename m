From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc, glibc: fix HPPA cross-compilation
Date: Wed, 15 Apr 2026 03:18:54 +0000
Message-ID: <510161.patch.1da60b03c94e@nixpkgs.nixlore.dev>
In-Reply-To: <510161@nixpkgs.nixlore.dev>
References: <510161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510161/commits/1da60b03c94e0bce2961ad1913984aacaac33f65
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libgcc_s.so.4 (major version 4, not 1)
- No crti.S/crtn.S (same as LoongArch64/S390/Alpha)
- Disable -fstack-clash-protection (upward-growing stack)
- Remove stale glibc PIE_UNSUPPORTED workaround (binutils <2.38 bug)

Assisted-by: Pi (gpt-6.2-sol)
---
 .../compilers/gcc/common/libgcc-buildstuff.nix            | 5 ++++-
 pkgs/development/compilers/gcc/common/libgcc.nix          | 8 +++++++-
 pkgs/development/compilers/gcc/default.nix                | 2 ++
 pkgs/development/libraries/glibc/common.nix               | 7 +++++++
 4 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix b/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
index 1c969946ca1e..3175b955d32f 100644
--- a/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
@@ -49,7 +49,10 @@ in
 # 'parsed.cpu.family' won't be correct for every platform.
 + (lib.optionalString
   (
-    stdenv.targetPlatform.isLoongArch64 || stdenv.targetPlatform.isS390 || stdenv.targetPlatform.isAlpha
+    stdenv.targetPlatform.isLoongArch64
+    || stdenv.targetPlatform.isS390
+    || stdenv.targetPlatform.isAlpha
+    || stdenv.targetPlatform.isHppa
   )
   ''
     touch libgcc/config/${stdenv.targetPlatform.parsed.cpu.family}/crt{i,n}.S
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index d937775d54f0..4466db156bab 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -57,7 +57,13 @@ lib.pipe drv
 
         # For some reason libgcc_s.so has major-version "2" on m68k but
         # "1" everywhere else.  Might be worth changing this to "*".
-        libgcc_s-version-major = if targetPlatform.isM68k then "2" else "1";
+        libgcc_s-version-major =
+          if targetPlatform.isM68k then
+            "2"
+          else if targetPlatform.isHppa then
+            "4"
+          else
+            "1";
 
       in
       [
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index db707c392269..543f327a46e0 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -410,6 +410,8 @@ pipe
             !(targetPlatform.isLinux && targetPlatform.isx86_64 && targetPlatform.libc == "glibc")
           ) "shadowstack"
           ++ optional (!(targetPlatform.isLinux && targetPlatform.isAarch64)) "pacret"
+          # HPPA has an upward-growing stack, so -fstack-clash-protection is not supported
+          ++ optional targetPlatform.isHppa "stackclashprotection"
           ++ optionals langFortran [
             "fortify"
             "format"
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 39e6512bf9d6..288900e171d8 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -317,6 +317,13 @@ stdenv.mkDerivation (
         libc_cv_c_cleanup=yes
         libc_cv_gnu89_inline=yes
         EOF
+      ''
+      # PIE_UNSUPPORTED was set due to a binutils bug
+      # (https://sourceware.org/bugzilla/show_bug.cgi?id=28672) fixed in 2.38.
+      + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isHppa) ''
+        sed -i 's/#define PIE_UNSUPPORTED 1//' ../sysdeps/hppa/configure
+      ''
+      + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
 
         # ./configure has logic like
         #
