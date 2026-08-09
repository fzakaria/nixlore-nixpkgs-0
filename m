From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cronet-go: 148.0.7778.96-1-unstable-2026-07-12 -> 150.0.7871.63-1
Date: Sun, 09 Aug 2026 09:57:46 +0000
Message-ID: <550727.patch.66e8778bbf49@nixpkgs.nixlore.dev>
In-Reply-To: <550727@nixpkgs.nixlore.dev>
References: <550727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550727/commits/66e8778bbf49756c8d9d98c6fcefb034433550ee
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cronet-go/build-naive.patch |  8 ++--
 pkgs/by-name/cr/cronet-go/cflags.patch      | 47 +++++++++------------
 pkgs/by-name/cr/cronet-go/libresolv.patch   |  2 +-
 pkgs/by-name/cr/cronet-go/package.nix       | 29 ++++++++-----
 4 files changed, 45 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/cr/cronet-go/build-naive.patch b/pkgs/by-name/cr/cronet-go/build-naive.patch
index 0de12a17befe..d8c7ed84a4f9 100644
--- a/pkgs/by-name/cr/cronet-go/build-naive.patch
+++ b/pkgs/by-name/cr/cronet-go/build-naive.patch
@@ -1,6 +1,6 @@
 --- a/cmd/build-naive/cmd_build.go
 +++ b/cmd/build-naive/cmd_build.go
-@@ -211,7 +211,7 @@ func runGetClang(t Target) {
+@@ -228,7 +228,7 @@
  }
  
  func buildTarget(t Target) {
@@ -9,7 +9,7 @@
  
  	outputDirectory := getOutputDirectory(t)
  
-@@ -244,16 +244,15 @@ func buildTarget(t Target) {
+@@ -261,16 +261,15 @@
  		"optimize_for_size=true",
  		fmt.Sprintf("target_os=\"%s\"", t.OS),
  		fmt.Sprintf("target_cpu=\"%s\"", t.CPU),
@@ -29,7 +29,7 @@
  		if t.CPU == "x64" {
  			args = append(args, "use_cfi_icall=false", "is_cfi=false")
  		}
-@@ -316,7 +315,7 @@ func buildTarget(t Target) {
+@@ -331,7 +330,7 @@
  
  	gnArgs := strings.Join(args, " ")
  
@@ -40,7 +40,7 @@
  	}
 --- a/cmd/build-naive/cmd_package.go
 +++ b/cmd/build-naive/cmd_package.go
-@@ -386,7 +386,7 @@ const Version = "%s"
+@@ -394,7 +394,7 @@
  		// This allows the package to compile in purego mode (user must provide .so/.dylib)
  		generatePuregoStubFile(targetDirectory, packageName, chromiumVersion)
  
diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
index d7f0ba76ed5b..14d8ee267e4c 100644
--- a/pkgs/by-name/cr/cronet-go/cflags.patch
+++ b/pkgs/by-name/cr/cronet-go/cflags.patch
@@ -1,6 +1,15 @@
 --- a/naiveproxy/src/build/config/compiler/BUILD.gn
 +++ b/naiveproxy/src/build/config/compiler/BUILD.gn
-@@ -631,9 +631,9 @@
+@@ -580,7 +580,7 @@
+     # Flags for diagnostics.
+     cflags += [ "-fcolor-diagnostics" ]
+     if (!is_win) {
+-      cflags += [ "-fdiagnostics-show-inlining-chain" ]
++      # cflags += [ "-fdiagnostics-show-inlining-chain" ]
+     } else {
+       # Combine after https://github.com/llvm/llvm-project/pull/192241
+       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+@@ -618,9 +618,9 @@
      # The performance improvement does not seem worth the risk. See
      # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
      # for discussion.
@@ -13,28 +22,14 @@
  
      # TODO(hans): Remove this once Clang generates better optimized debug info
      # by default. https://crbug.com/765793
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
- }
-@@ -1974,7 +1974,7 @@
-       # sanitizer) is enabled, they then do expensive debug like operations. We
-       # want to suppress this behaviour since we want to keep performance costs
-       # as low as possible while having these checks.
--      "-fsanitize-ignore-for-ubsan-feature=return",
-+      # "-fsanitize-ignore-for-ubsan-feature=return",
-     ]
-   }
- }
+--- a/naiveproxy/src/build/config/sanitizers/sanitizers.gni
++++ b/naiveproxy/src/build/config/sanitizers/sanitizers.gni
+@@ -541,7 +541,7 @@
+         # be usable even in release builds, i.e. as widely as possible.
+         # It's important not to have full-on UBSan workarounds activate
+         # just because we built support for a specific sanitizer.
+-        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
++        # "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
+       ]
+       if (defined(invoker.cflags)) {
+         cflags += invoker.cflags
diff --git a/pkgs/by-name/cr/cronet-go/libresolv.patch b/pkgs/by-name/cr/cronet-go/libresolv.patch
index 2ecab176f017..13cdfdd7f5dc 100644
--- a/pkgs/by-name/cr/cronet-go/libresolv.patch
+++ b/pkgs/by-name/cr/cronet-go/libresolv.patch
@@ -1,6 +1,6 @@
 --- a/naiveproxy/src/build/config/mac/BUILD.gn
 +++ b/naiveproxy/src/build/config/mac/BUILD.gn
-@@ -14,7 +14,7 @@ import("//build/toolchain/siso.gni")
+@@ -14,7 +14,7 @@
  # is applied to all targets. It is here to separate out the logic.
  config("compiler") {
    # These flags are shared between the C compiler and linker.
diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
index 099206a3f26b..cef7ae619fb5 100644
--- a/pkgs/by-name/cr/cronet-go/package.nix
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -1,17 +1,21 @@
 {
-  apple-sdk_15,
+  lib,
   buildGoModule,
-  buildPackages,
-  darwin,
   fetchFromGitHub,
-  gn,
-  lib,
-  ninja,
-  python3,
   replaceVars,
   stdenvNoCC,
   symlinkJoin,
+
+  # nativeBuildInputs
+  buildPackages,
+  gn,
+  ninja,
+  python3,
   xcbuild,
+
+  # buildInputs
+  apple-sdk_15,
+  darwin,
 }:
 let
   llvmCcAndBintools = symlinkJoin {
@@ -24,15 +28,16 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cronet-go";
-  version = "148.0.7778.96-1-unstable-2026-07-12";
+  # NOTE: https://github.com/SagerNet/sing-box/blob/stable/.github/CRONET_GO_VERSION
+  version = "150.0.7871.63-1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "SagerNet";
     repo = "cronet-go";
-    rev = "617d38f41f935b46a68f550d9add2e38abb3f168";
+    rev = "7e27f60f7f04a1c762b6bb69b4a44d7b24cd7a5d";
     fetchSubmodules = true;
-    hash = "sha256-UK7mv0TuhJX4y64DhH49t5mgZFGhMx4Viy/chulKD4s=";
+    hash = "sha256-dTKKl32saIIVt8ue105Xw643TBNEf09H38GbSdEcmKQ=";
   };
 
   patches = [
@@ -44,6 +49,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     }
   );
 
+  postPatch = ''
+    patchShebangs --build naiveproxy/src/build/toolchain/apple/linker_driver.py
+  '';
+
   nativeBuildInputs = [
     buildPackages.rustc.llvmPackages.bintools
     ninja
