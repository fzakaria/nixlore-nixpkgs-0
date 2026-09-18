From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: fix flang linking and machine flag handling
Date: Fri, 18 Sep 2026 08:49:06 +0000
Message-ID: <564489.patch.f15db39ed49f@nixpkgs.nixlore.dev>
In-Reply-To: <564489@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489/commits/f15db39ed49f9e0e4f47d2e46f859338e728359e
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.5.16 in VSCode 1.333.0

The cc-wrapper's add-flags.sh populates NIX_CFLAGS_COMPILE (and
NIX_CFLAGS_COMPILE_BEFORE) with wrapper-generated flags such as -B
paths for crt files, --gcc-toolchain, and -resource-dir.  However,
when isFlang=true (as set by the LLVM flang wrapper), the cc-wrapper
script reads from NIX_FFLAGS_COMPILE instead -- which is never
populated from the nix-support flag files.  As a result, flang
never receives the -B paths needed to resolve crt objects
(Scrt1.o, crti.o, crtbeginS.o) and fails to link any executable:

  ld.bfd: Scrt1.o: No such file or directory

gfortran avoids this by not setting isFlang and reading from
NIX_CFLAGS_COMPILE directly (GCC's gfortran driver accepts all C
flags).  Fix add-flags.sh to mirror NIX_CFLAGS_COMPILE into
NIX_FFLAGS_COMPILE (and NIX_CFLAGS_COMPILE_BEFORE into
NIX_FFLAGS_COMPILE_BEFORE) when isFlang is set, following the same
pattern as the existing gnat-cflags handling for the Ada compiler.

Additionally, add-clang-cc-cflags-before.sh unconditionally
injects @machineFlags@ (e.g. -mtls-dialect=gnu2 on x86-64 Linux)
into extraBefore for all clang-based wrappers including flang.
Flang does not understand -mtls-dialect and fails.  Filter out
C/C++-only machine flags for the Fortran compiler.
---
 .../cc-wrapper/add-clang-cc-cflags-before.sh    | 17 ++++++++++++++++-
 pkgs/build-support/cc-wrapper/add-flags.sh      | 15 +++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index d5515604c0bc..3a6443b60a94 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -29,7 +29,22 @@ done
 if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]] && (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
     echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
 elif [[ $0 != *cpp ]]; then
-    extraBefore+=(-target @defaultTarget@ @machineFlags@)
+    extraBefore+=(-target @defaultTarget@)
+
+    # Add machine flags.  Flang does not understand all C/C++ machine flags
+    # (e.g. -mtls-dialect), so filter those out for the Fortran compiler.
+    if [ "@isFlang@" != 1 ]; then
+        for f in @machineFlags@; do
+            extraBefore+=("$f")
+        done
+    else
+        for f in @machineFlags@; do
+            case "$f" in
+                -mtls-dialect*) ;; # skip: C/C++ TLS descriptor flag, not supported by flang
+                *) extraBefore+=("$f") ;;
+            esac
+        done
+    fi
 
     if [[ "@explicitAbiValue@" != "" ]]; then
         extraBefore+=(-mabi=@explicitAbiValue@)
diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 4b9f71af4eab..66cfb9d1ef67 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -59,6 +59,18 @@ if [ -e @out@/nix-support/libc-crt1-cflags ]; then
     NIX_CFLAGS_COMPILE_@suffixSalt@="$(< @out@/nix-support/libc-crt1-cflags) $NIX_CFLAGS_COMPILE_@suffixSalt@"
 fi
 
+# Flang reads its flags from NIX_FFLAGS_COMPILE instead of NIX_CFLAGS_COMPILE
+# (see the isFlang branch in cc-wrapper.sh).  The generic wrapper-generated
+# flags above (-B paths for crt files, --gcc-toolchain, -resource-dir, etc.)
+# are needed by all frontends, so mirror them into NIX_FFLAGS_COMPILE when
+# isFlang is set.  Without this, flang cannot link because it never receives
+# the -B paths needed to resolve crt objects (Scrt1.o, crti.o, crtbeginS.o).
+# gfortran avoids this by not setting isFlang and reading from
+# NIX_CFLAGS_COMPILE directly.
+if [ "@isFlang@" = 1 ]; then
+    NIX_FFLAGS_COMPILE_@suffixSalt@="$NIX_CFLAGS_COMPILE_@suffixSalt@ $NIX_FFLAGS_COMPILE_@suffixSalt@"
+fi
+
 if [ -e @out@/nix-support/libcxx-cxxflags ]; then
     NIX_CXXSTDLIB_COMPILE_@suffixSalt@+=" $(< @out@/nix-support/libcxx-cxxflags)"
 fi
@@ -77,6 +89,9 @@ fi
 
 if [ -e @out@/nix-support/cc-cflags-before ]; then
     NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@="$(< @out@/nix-support/cc-cflags-before) $NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@"
+    if [ "@isFlang@" = 1 ]; then
+        NIX_FFLAGS_COMPILE_BEFORE_@suffixSalt@="$NIX_CFLAGS_COMPILE_BEFORE_@suffixSalt@ $NIX_FFLAGS_COMPILE_BEFORE_@suffixSalt@"
+    fi
 fi
 
 # Only add darwin min version flag if a default darwin min version is set,
