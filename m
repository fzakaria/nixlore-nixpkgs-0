From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glibc: add passthru.tests.withCheck derivation running tests
Date: Mon, 21 Sep 2026 13:51:32 +0000
Message-ID: <565558.patch.3b9037f9f831@nixpkgs.nixlore.dev>
In-Reply-To: <565558@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558/commits/3b9037f9f83157ade65c9680c4aefc144d524988
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a passthru.tests.withCheck derivation that runs the glibc tests.
---
 pkgs/development/libraries/glibc/default.nix  | 126 +++++++++++++++++-
 .../glibc/fix-libidn2-path-tests.patch        |  24 ++++
 .../fix-tst-ptrguard-static-dlopen.patch      |  11 ++
 3 files changed, 160 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/glibc/fix-libidn2-path-tests.patch
 create mode 100644 pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch

diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 4fea97b7408d..00934efedcee 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -10,6 +10,9 @@
   enableCETRuntimeDefault ? false,
   pkgsBuildBuild,
   libgcc,
+  coreutils,
+  replaceVars,
+  libidn2,
 }:
 
 let
@@ -33,7 +36,7 @@ in
     + lib.optionalString withGd "-gd"
     + lib.optionalString (stdenv.cc.isGNU && libgcc == null) "-nolibgcc";
 }).overrideAttrs
-  (previousAttrs: {
+  (finalAttrs: previousAttrs: {
 
     # Note:
     # Things you write here override, and do not add to,
@@ -212,6 +215,127 @@ in
       (previousAttrs.passthru or { })
       // lib.optionalAttrs (libgcc != null) {
         inherit libgcc;
+      }
+      // {
+        tests.withCheck = finalAttrs.finalPackage.overrideAttrs (attrs: {
+          doInstallCheck = true;
+
+          env = attrs.env // {
+            NIX_CFLAGS_COMPILE =
+              (attrs.env.NIX_CFLAGS_COMPILE or "") + lib.optionalString stdenv.cc.isGNU " -Wno-attributes";
+
+            BASH_SHELL = "";
+          };
+
+          patches = (attrs.patches or [ ]) ++ [
+            # Match common.nix patch to libidn2
+            (replaceVars ./fix-libidn2-path-tests.patch { libidn2 = lib.getLib libidn2; })
+            # elf/Makefile is missing the LD_LIBRARY_PATH environment needed for tst-ptrguard-static-dlopen
+            ./fix-tst-ptrguard-static-dlopen.patch
+          ];
+
+          installCheckInputs = (attrs.installCheckInputs or [ ]) ++ lib.optionals (libgcc != null) [ libgcc ];
+
+          installCheckFlags = [
+            # Tests fail to build with:
+            # msgfmt: Cannot convert from "ISO-8859-1" to "UTF-8". msgfmt relies on iconv(), and iconv() does not support this conversion.
+            # This allows tests to build but tests relying on message catalogs need to be disabled
+            "MSGFMT=:"
+
+            # Disable tests incompatible with the build sandbox
+            (
+              "tests-unsupported += "
+              + builtins.concatStringsSep " " [
+                # Fail to build with
+                # copy relocation against non-copyable protected symbol  ...
+                "tst-protected1a"
+                "tst-protected1b"
+                "vismain"
+
+                # Issue with message catalogs
+                "tst-strerror"
+                "tst-strsignal"
+
+                # Mismatch between sandbox /dev mount-layout and test assumptions
+                "tst-support_descriptors"
+
+                # Requires suid
+                "tst-setuid3"
+                "tst-chmod"
+                "tst-spawn4"
+                "tst-spawn4-compat"
+                "tst-spawn4-pidfd"
+
+                # Test is too resource heavy and might timeout
+                "tst-malloc-too-large-malloc-hugetlb2"
+
+                # Flaky tests (can't reproduce failure in a consistent manner to debug)
+                "tst-sched_setattr"
+                "tst-sched_setattr-thread"
+                "tst-sched1"
+
+                # Depend on /etc/ld.so.cache which is removed from the packaging
+                "tst-tunconf1"
+                "tst-rtld-dash-dash"
+                "tst-rtld-does-not-exist"
+              ]
+            )
+
+            # Skip all tests-container
+            # Rely on building and testing a chroot environment with /etc/ld.so.cache, which is removed from this packaging
+            "tests-container="
+          ];
+
+          preInstallCheck = ''
+            patchShebangs ../scripts ../iconv
+
+            # Un-hiding __nss_files_fopen in common.nix makes its internal callers reach it through
+            # the PLT, which the elf/check-localplt test flags as an "Extra PLT
+            # reference". Whitelist it as optional in expected PLT data so the test
+            # still passes.
+            find ../sysdeps -name localplt.data -exec \
+              sed -i -e '$a\libc.so: __nss_files_fopen ?' {} +
+
+            # cat (coreutils)
+            substituteInPlace \
+              ../stdio-common/test-popen.c \
+              ../stdio-common/tstscanf.c \
+              ../stdio-common/xbug.c \
+              --replace-fail "/bin/cat" "${lib.getExe' coreutils "cat"}"
+
+            # pwd (coreutils)
+            substituteInPlace \
+              ../posix/tst-spawn-chdir.c \
+              --replace-fail "/bin/pwd" "${lib.getExe' coreutils "pwd"}"
+
+            # Check Nix store instead of non-existing /usr directory (just basic directory permission checks)
+            substituteInPlace \
+              ../posix/tst-execveat.c \
+              --replace-fail '"/usr"' "\"$NIX_STORE\""
+
+            # check-abi-libc diffs the static reference abilist (sysdeps/**/libc.abilist)
+            # against this build's real symbols. _nl_default_dirname is set to LOCALEDIR.
+            # Upstream's abilist assumes a short FHS path (e.g. "/usr/lib64/locale", sizeof 0x12),
+            # but Nix store paths are much longer, so the compiled array's size differs here.
+            # Patch every arch's abilist to the real size for this build , i.e. `$out/share/locale`
+            localedirSuffix="/share/locale"
+            localedirSize=$(( ''${#out} + ''${#localedirSuffix} + 1 ))
+            localedirHex=$(printf '0x%x' "$localedirSize")
+            find ../sysdeps -name 'libc.abilist' -exec \
+              sed -i -E "s/(_nl_default_dirname D )0x[0-9a-fA-F]+/\1$localedirHex/" {} +
+
+            # Hack to disable "format" hardening only for building tests
+            local oldHardeningFlags="$NIX_HARDENING_ENABLE"
+            export NIX_HARDENING_ENABLE="$(echo "$NIX_HARDENING_ENABLE" | sed -e 's/\bformat\b//')"
+          '';
+
+          postInstallCheck = ''
+            # Restore the original hardening flags after the install check
+            export NIX_HARDENING_ENABLE="$oldHardeningFlags"
+          '';
+
+          installCheckTarget = "check";
+        });
       };
 
     meta = (previousAttrs.meta or { }) // {
diff --git a/pkgs/development/libraries/glibc/fix-libidn2-path-tests.patch b/pkgs/development/libraries/glibc/fix-libidn2-path-tests.patch
new file mode 100644
index 000000000000..504419fc0634
--- /dev/null
+++ b/pkgs/development/libraries/glibc/fix-libidn2-path-tests.patch
@@ -0,0 +1,24 @@
+diff -ubr a/resolv/Makefile b/resolv/Makefile
+--- a/resolv/Makefile	2026-10-08 16:24:35.292512811 +0100
++++ b/resolv/Makefile	2026-10-08 16:29:25.943174532 +0100
+@@ -154,7 +154,7 @@
+ # providing any functions in libidn2.so.0).
+ modules-names += tst-no-libidn2
+ extra-test-objs += tst-no-libidn2.os
+-LDFLAGS-tst-no-libidn2.so = -Wl,-soname,libidn2.so.0
++LDFLAGS-tst-no-libidn2.so = -Wl,-soname,@libidn2@/lib/libidn2.so.0
+ 
+ endif # $(build-shared)
+ 
+diff -ubr a/resolv/tst-resolv-ai_idn-common.c b/resolv/tst-resolv-ai_idn-common.c
+--- a/resolv/tst-resolv-ai_idn-common.c	2026-10-08 16:24:48.866252244 +0100
++++ b/resolv/tst-resolv-ai_idn-common.c	2026-10-08 16:29:25.943226272 +0100
+@@ -29,7 +29,7 @@
+ #include <support/support.h>
+ 
+ /* Name of the shared object for libidn2.  */
+-#define LIBIDN2_SONAME "libidn2.so.0"
++#define LIBIDN2_SONAME "@libidn2@/lib/libidn2.so.0"
+ 
+ #if TEST_USE_UTF8
+ /* UTF-8 encoding of "nämchen" (German for “namelet”).  */
diff --git a/pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch b/pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch
new file mode 100644
index 000000000000..d5cb4754cbef
--- /dev/null
+++ b/pkgs/development/libraries/glibc/fix-tst-ptrguard-static-dlopen.patch
@@ -0,0 +1,11 @@
+diff -ubr a/elf/Makefile b/elf/Makefile
+--- a/elf/Makefile	2026-10-14 21:26:27.744173355 +0100
++++ b/elf/Makefile	2026-10-14 21:26:55.922866628 +0100
+@@ -3240,6 +3240,7 @@
+ 
+ $(objpfx)tst-ptrguard-static-dlopen.out: \
+   $(objpfx)tst-ptrguard-static-dlopen-mod.so
++tst-ptrguard-static-dlopen-ENV = $(static-dlopen-environment)
+ 
+ $(objpfx)tst-dlmopen-gethostbyname.out: $(objpfx)tst-dlmopen-gethostbyname-mod.so
+ 
