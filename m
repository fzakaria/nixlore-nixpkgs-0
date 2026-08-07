From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Fri, 07 Aug 2026 18:28:14 +0000
Message-ID: <550267.patch.8ea94e1db552@nixpkgs.nixlore.dev>
In-Reply-To: <550267@nixpkgs.nixlore.dev>
References: <550267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550267/commits/8ea94e1db552be12121a09d09bfd83eef4fd79b3
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cronet-go/cflags.patch | 77 +++++++++++++++-----------
 pkgs/by-name/cr/cronet-go/package.nix  | 12 +++-
 2 files changed, 55 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
index d7f0ba76ed5b..54e907946a72 100644
--- a/pkgs/by-name/cr/cronet-go/cflags.patch
+++ b/pkgs/by-name/cr/cronet-go/cflags.patch
@@ -1,40 +1,55 @@
 --- a/naiveproxy/src/build/config/compiler/BUILD.gn
 +++ b/naiveproxy/src/build/config/compiler/BUILD.gn
-@@ -631,9 +631,9 @@
-     # The performance improvement does not seem worth the risk. See
+@@ -580,7 +580,7 @@ config("compiler") {
+     # Flags for diagnostics.
+     cflags += [ "-fcolor-diagnostics" ]
+     if (!is_win) {
+-      cflags += [ "-fdiagnostics-show-inlining-chain" ]
++      cflags += [ ]
+     } else {
+       # Combine after https://github.com/llvm/llvm-project/pull/192241
+       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+@@ -619,7 +619,7 @@ config("compiler") {
      # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
      # for discussion.
--    if (!is_wasm && !is_apple) {
+     if (!is_wasm && !is_apple) {
 -      cflags += [ "-fno-lifetime-dse" ]
--    }
-+    # if (!is_wasm && !is_apple) {
-+    #   cflags += [ "-fno-lifetime-dse" ]
-+    # }
++      cflags += [ ]
+     }
  
      # TODO(hans): Remove this once Clang generates better optimized debug info
-     # by default. https://crbug.com/765793
-@@ -1950,13 +1950,13 @@
-       # sanitizer) is enabled, they then do expensive debug like operations. We
-       # want to suppress this behaviour since we want to keep performance costs
-       # as low as possible while having these checks.
--      "-fsanitize-ignore-for-ubsan-feature=array-bounds",
-+      # "-fsanitize-ignore-for-ubsan-feature=array-bounds",
- 
-       # Because we've enabled array-bounds sanitizing we also want to suppress
-       # the related warning about "unsafe-buffer-usage-in-static-sized-array",
-       # since we know that the array bounds sanitizing will catch any out-of-
-       # bounds accesses.
--      "-Wno-unsafe-buffer-usage-in-static-sized-array",
-+      # "-Wno-unsafe-buffer-usage-in-static-sized-array",
-     ]
-   }
+@@ -1601,7 +1601,7 @@ ubsan_hardening("c_array_bounds") {
+   # the related warning about "unsafe-buffer-usage-in-static-sized-array",
+   # since we know that the array bounds sanitizing will catch any out-of-
+   # bounds accesses.
+-  cflags = [ "-Wno-unsafe-buffer-usage-in-static-sized-array" ]
++  cflags = [ ]
  }
-@@ -1974,7 +1974,7 @@
-       # sanitizer) is enabled, they then do expensive debug like operations. We
-       # want to suppress this behaviour since we want to keep performance costs
-       # as low as possible while having these checks.
--      "-fsanitize-ignore-for-ubsan-feature=return",
-+      # "-fsanitize-ignore-for-ubsan-feature=return",
+ 
+ # Enable UBSan subset to ensure we always hit `return` statement in non-void
+@@ -1943,9 +1943,6 @@ config("default_warnings") {
+ 
+       # TODO(crbug.com/432275627): Fix and re-enable.
+       "-Wno-uninitialized-const-pointer",
+-
+-      # TODO(crbug.com/495753203): Fix and re-enable.
+-      "-Wno-unused-but-set-global",
      ]
-   }
- }
+ 
+     cflags_cc += [
+--- a/naiveproxy/src/build/config/sanitizers/sanitizers.gni
++++ b/naiveproxy/src/build/config/sanitizers/sanitizers.gni
+@@ -535,13 +535,6 @@ template("ubsan_hardening") {
+       cflags = [
+         "-fsanitize=${invoker.sanitizer}",
+         "-fsanitize-trap=${invoker.sanitizer}",
+-
+-        # Prevents `__has_feature(undefined_behavior_sanitizer)`
+-        # from evaluating true. Configs defined here are intended to
+-        # be usable even in release builds, i.e. as widely as possible.
+-        # It's important not to have full-on UBSan workarounds activate
+-        # just because we built support for a specific sanitizer.
+-        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
+       ]
+       if (defined(invoker.cflags)) {
+         cflags += invoker.cflags
diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
index 099206a3f26b..d80fdfad90cd 100644
--- a/pkgs/by-name/cr/cronet-go/package.nix
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -13,6 +13,7 @@
   symlinkJoin,
   xcbuild,
 }:
+
 let
   llvmCcAndBintools = symlinkJoin {
     name = "llvmCcAndBintools";
@@ -24,15 +25,16 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cronet-go";
-  version = "148.0.7778.96-1-unstable-2026-07-12";
+  version = "150.0.7871.63-1";
 
   # nixpkgs-update: no auto update
+
   src = fetchFromGitHub {
     owner = "SagerNet";
     repo = "cronet-go";
-    rev = "617d38f41f935b46a68f550d9add2e38abb3f168";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-UK7mv0TuhJX4y64DhH49t5mgZFGhMx4Viy/chulKD4s=";
+    hash = "sha256-dTKKl32saIIVt8ue105Xw643TBNEf09H38GbSdEcmKQ=";
   };
 
   patches = [
@@ -44,6 +46,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     }
   );
 
+  postPatch = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
+    patchShebangs naiveproxy/src/build/toolchain/apple/linker_driver.py
+  '';
+
   nativeBuildInputs = [
     buildPackages.rustc.llvmPackages.bintools
     ninja
