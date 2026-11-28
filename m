From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cronet-go: 150.0.7871.63-3 -> 154.0.8037.49-2
Date: Sat, 28 Nov 2026 07:41:48 +0000
Message-ID: <594466.patch.907b01982fb3@nixpkgs.nixlore.dev>
In-Reply-To: <594466@nixpkgs.nixlore.dev>
References: <594466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594466/commits/907b01982fb3af70acd80c1a829ebc18a5c632dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 1389775d1c3eb1f0514ceb77a839a447b03cdf37)
---
 pkgs/by-name/cr/cronet-go/cflags.patch | 20 ++++++++++----------
 pkgs/by-name/cr/cronet-go/package.nix  | 13 ++++++++-----
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
index 14d8ee267e4c..e875f7b51e6b 100644
--- a/pkgs/by-name/cr/cronet-go/cflags.patch
+++ b/pkgs/by-name/cr/cronet-go/cflags.patch
@@ -1,15 +1,15 @@
 --- a/naiveproxy/src/build/config/compiler/BUILD.gn
 +++ b/naiveproxy/src/build/config/compiler/BUILD.gn
-@@ -580,7 +580,7 @@
-     # Flags for diagnostics.
+@@ -593,7 +593,7 @@
      cflags += [ "-fcolor-diagnostics" ]
-     if (!is_win) {
--      cflags += [ "-fdiagnostics-show-inlining-chain" ]
-+      # cflags += [ "-fdiagnostics-show-inlining-chain" ]
-     } else {
-       # Combine after https://github.com/llvm/llvm-project/pull/192241
-       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
-@@ -618,9 +618,9 @@
+     if (!is_wasm) {
+       if (!is_win) {
+-        cflags += [ "-fdiagnostics-show-inlining-chain" ]
++        # cflags += [ "-fdiagnostics-show-inlining-chain" ]
+       } else {
+         # Combine after https://github.com/llvm/llvm-project/pull/192241
+         cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+@@ -632,9 +632,9 @@
      # The performance improvement does not seem worth the risk. See
      # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
      # for discussion.
@@ -24,7 +24,7 @@
      # by default. https://crbug.com/765793
 --- a/naiveproxy/src/build/config/sanitizers/sanitizers.gni
 +++ b/naiveproxy/src/build/config/sanitizers/sanitizers.gni
-@@ -541,7 +541,7 @@
+@@ -549,7 +549,7 @@
          # be usable even in release builds, i.e. as widely as possible.
          # It's important not to have full-on UBSan workarounds activate
          # just because we built support for a specific sanitizer.
diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
index 17478694f4d3..122184f18c1a 100644
--- a/pkgs/by-name/cr/cronet-go/package.nix
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -13,8 +13,10 @@
   python3,
   xcbuild,
 
+  # propagatedBuildInputs
+  apple-sdk_26,
+
   # buildInputs
-  apple-sdk_15,
   darwin,
 }:
 let
@@ -29,16 +31,16 @@ in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cronet-go";
   # NOTE: https://github.com/SagerNet/sing-box/blob/stable/.github/CRONET_GO_VERSION
-  version = "150.0.7871.63-3";
+  version = "154.0.8037.49-2";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "SagerNet";
     repo = "cronet-go";
     # NOTE: keep rev for easier overriding
-    rev = "049f2909701ca088c9569f6b303bba5376a2b2ff";
+    rev = "e265295f7be0bc2209ec36078028667e6b9c217e";
     fetchSubmodules = true;
-    hash = "sha256-705cctVHseRSJuEPFxlTRJJUWsNgZ4y5ZQ9nwhyTqFY=";
+    hash = "sha256-3rxR8bRsh0EJQJ6fqVOS/7E+OO001b9BvQM1Q7QdIyM=";
   };
 
   patches = [
@@ -71,7 +73,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenvNoCC.hostPlatform.isDarwin xcbuild;
 
-  buildInputs = lib.optional stdenvNoCC.hostPlatform.isDarwin apple-sdk_15;
+  # for statically linking to libcronet.a
+  propagatedBuildInputs = lib.optional stdenvNoCC.hostPlatform.isDarwin apple-sdk_26;
 
   buildPhase = ''
     runHook preBuild
