From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lfortran: 0.68.0 -> 0.69.0
Date: Wed, 11 Nov 2026 14:45:11 +0000
Message-ID: <586755.patch.0b8618c79871@nixpkgs.nixlore.dev>
In-Reply-To: <586755@nixpkgs.nixlore.dev>
References: <586755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586755/commits/0b8618c79871f5a12aa5994c4b872777619be6e4
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to non-GNU libunwind on Linux; llvmPackages.libunwind exports
  __register_frame which clashed with LLVM JIT dynamic .eh_frame
  registrations during interactive evaluation tests.
- Switch to ctestCheckHook and disable Metal GPU and REPL tests on
  Darwin (sandbox lacks Metal GPU device and pseudo-terminal access).
- Drop obsolete --use-loop-variable-after-loop flag in tests/fpm.nix.

Changelog: https://github.com/lfortran/lfortran/releases/tag/v0.69.0

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/lf/lfortran/package.nix   | 22 +++++++++++++++++++---
 pkgs/by-name/lf/lfortran/tests/fpm.nix |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lf/lfortran/package.nix b/pkgs/by-name/lf/lfortran/package.nix
index 1cf9397cfa15..123b3f6a0ed5 100644
--- a/pkgs/by-name/lf/lfortran/package.nix
+++ b/pkgs/by-name/lf/lfortran/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
   python3,
   llvmPackages,
   pkg-config,
@@ -16,17 +17,18 @@
   callPackage,
   nix-update-script,
   testers,
+  libunwind,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lfortran";
-  version = "0.68.0";
+  version = "0.69.0";
 
   src = fetchFromGitHub {
     owner = "lfortran";
     repo = "lfortran";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hwHN/80plK72l3K+C4uI+q8gnu0OAnMLESU3HA4I8VQ=";
+    hash = "sha256-Wx/8u8kKQkXgR29wXTS6xtOR+w7c30ELrqGysx6koOc=";
   };
 
   strictDeps = true;
@@ -45,16 +47,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    ctestCheckHook
     python3.pkgs.tomli
   ];
 
+  dontUseNinjaCheck = true;
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Sandboxed builds lack access to Metal GPU devices
+    "test_gpu_launch_geometry_metal"
+    "test_gpu_metal_runtime"
+    "test_gpu_metal_memory"
+    # Sandboxed builds lack pseudo-terminal (PTY) access
+    "test_repl"
+  ];
+
   buildInputs = [
     llvmPackages.llvm
-    llvmPackages.libunwind
     zstd
     zlib
     # For the shebangs of the DWARF scripts that `lfortran -g` runs.
     python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libunwind
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/lf/lfortran/tests/fpm.nix b/pkgs/by-name/lf/lfortran/tests/fpm.nix
index 91f14ca9fdac..fb0ac1286008 100644
--- a/pkgs/by-name/lf/lfortran/tests/fpm.nix
+++ b/pkgs/by-name/lf/lfortran/tests/fpm.nix
@@ -13,7 +13,7 @@ runCommandCC "${lfortran.pname}-test-fpm"
   }
   ''
     # The same flags upstream uses for fpm in ci/test_third_party_codes.sh.
-    lfortran --cpp --realloc-lhs-arrays --use-loop-variable-after-loop \
+    lfortran --cpp --realloc-lhs-arrays \
       ${fortran-fpm.src} -o fpm 2>/dev/null
     ./fpm --version | grep -F "Version:     ${fortran-fpm.version}"
 
