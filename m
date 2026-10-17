From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_llvmPackages:_fix_benchmark_builds_with_Clang_23_fo?= =?utf-8?q?r_LLVM_18=E2=80=9321?=
Date: Sat, 17 Oct 2026 08:28:05 +0000
Message-ID: <575179.patch.1e5719986e9f@nixpkgs.nixlore.dev>
In-Reply-To: <575179@nixpkgs.nixlore.dev>
References: <575179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575179/commits/1e5719986e9f361137fe7c35ff82e8a91fb4cdea
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/llvm/default.nix     | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index e2fcbc6b19d0..b7b84cbba1c7 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -43,6 +43,16 @@
 let
   inherit (lib) optional optionals optionalString;
 
+  # Backport the benchmark __COUNTER__ warning fix to LLVM 18–21.
+  # This warning is fatal due to -pedantic-errors
+  benchmarkCounterPatch = fetchpatch {
+    name = "benchmark-counter-warning.patch";
+    url = "https://llvm.googlesource.com/llvm-project/+diff/ef9ff15587cd0aa2676553b64ec3b11e36ebfd02..7fb92cdf5fa69423b4b99259057eb8de813c1344/third-party/benchmark/include/benchmark/benchmark.h?format=TEXT";
+    decode = "base64 -d";
+    relative = "third-party/benchmark";
+    hash = "sha256-pB40K+ZCxG0JGKFz57rtExyJc1jsQn8VVCLy7s4dDrs=";
+  };
+
   # Is there a better way to do this? Darwin wants to disable tests in the first
   # LLVM rebuild, but overriding doesn’t work when building libc++, libc++abi,
   # and libunwind. It also wants to disable LTO in the first rebuild.
@@ -331,7 +341,13 @@ stdenv.mkDerivation (
     strictDeps = true;
 
     postPatch =
-      optionalString stdenv.hostPlatform.isDarwin (
+      # The unpack phase only makes llvm/ writable,
+      # leaving third-party/benchmark/ read-only
+      optionalString (lib.versionOlder release_version "22") ''
+        chmod -R u+w ../third-party/benchmark/include/benchmark
+        patch -p1 -d ../third-party/benchmark -i ${benchmarkCounterPatch}
+      ''
+      + optionalString stdenv.hostPlatform.isDarwin (
         ''
           substituteInPlace cmake/modules/AddLLVM.cmake \
             --replace-fail 'set(_install_name_dir INSTALL_NAME_DIR "@rpath")' "set(_install_name_dir)"
