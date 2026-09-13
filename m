From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ispc: fix riscv64-linux build
Date: Sun, 13 Sep 2026 05:45:21 +0000
Message-ID: <562779.patch.d32c9139f3fc@nixpkgs.nixlore.dev>
In-Reply-To: <562779@nixpkgs.nixlore.dev>
References: <562779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562779/commits/d32c9139f3fcea6cedf1c0df7a74825892670139
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix             |  8 ++++++++
 pkgs/by-name/is/ispc/run-tests-riscv64.patch | 12 ++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/is/ispc/run-tests-riscv64.patch

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index c9f80cad5f78..56ccceaec1f6 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -15,6 +15,8 @@
   testedTargets ?
     if stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32 then
       [ "neon-i32x4" ]
+    else if stdenv.hostPlatform.isRiscV64 then
+      [ "rvv-x4" ]
     else
       [ "sse2-i32x4" ],
 }:
@@ -58,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   inherit testedTargets;
 
+  # run_tests.py does not know riscv64 hosts and defaults to x86 targets
+  patches = lib.optionals stdenv.hostPlatform.isRiscV64 [
+    ./run-tests-riscv64.patch
+  ];
+
   doCheck = true;
 
   # the compiler enforces -Werror, and -fno-strict-overflow makes it mad.
@@ -93,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "X86_ENABLED" (
       if stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isx86_32 then "TRUE" else "FALSE"
     ))
+    (lib.cmakeFeature "RISCV_ENABLED" (if stdenv.hostPlatform.isRiscV64 then "TRUE" else "FALSE"))
   ];
 
   meta = {
diff --git a/pkgs/by-name/is/ispc/run-tests-riscv64.patch b/pkgs/by-name/is/ispc/run-tests-riscv64.patch
new file mode 100644
index 000000000000..d00240c4ce64
--- /dev/null
+++ b/pkgs/by-name/is/ispc/run-tests-riscv64.patch
@@ -0,0 +1,12 @@
+--- a/scripts/run_tests.py
++++ b/scripts/run_tests.py
+@@ -1368,6 +1368,9 @@
+ elif platform.machine() == "ppc64le":
+     default_target = "generic-i32x4"
+     default_arch = "ppc64le"
++elif platform.machine() == "riscv64":
++    default_target = "rvv-x4"
++    default_arch = "riscv64"
+ elif "86" in platform.machine() or platform.machine() == "AMD64":
+     # Some variant of x86: x86_64, i386, i486, i586, i686
+     # Windows reports platform as AMD64
