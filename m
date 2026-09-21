From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 21 Sep 2026 19:47:44 +0000
Message-ID: <565635.patch.ce6138c4c541@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635/commits/ce6138c4c541a22a0b8acb328af9a38f6397a72d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 16 +++++++++-------
 pkgs/development/compilers/go/1.27.nix | 16 +++++++++-------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 74efd4d9e954..2f98863206d8 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -66,7 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
+    # These control the architectures we're building the toolchain itself for in make.bash.
+    # Go's "target architecture" is our host.
+    inherit (stdenv.hostPlatform.go) GOOS GOARCH GOARM;
     # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
     # Go will nevertheless build a for host system that we will copy over in
     # the install phase.
@@ -92,10 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
   }
   // lib.optionalAttrs isCross {
-    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
-    # to be different from CC/CXX
-    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
-    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
+    # Go's "target architecture" is our host, so these variables are the compilers for
+    # building the toolchain for hostPlatform (passed as GOOS/GOARCH above)
+    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
   };
 
   buildPhase = ''
@@ -108,8 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     export PATH=$(pwd)/bin:$PATH
 
     ${lib.optionalString isCross ''
-      # Independent from host/target, CC should produce code for the building system.
-      # We only set it when cross-compiling.
+      # "Command line to run to compile C code for GOHOSTARCH."
+      # Go's "host" is our buildPlatform.
       export CC=${buildPackages.stdenv.cc}/bin/cc
       # Prefer external linker for cross when CGO is supported, since
       # we haven't taught go's internal linker to pick the correct ELF
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 05d99837fecd..2ff13d4aa7e9 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -66,7 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
+    # These control the architectures we're building the toolchain itself for in make.bash.
+    # Go's "target architecture" is our host.
+    inherit (stdenv.hostPlatform.go) GOOS GOARCH GOARM;
     # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
     # Go will nevertheless build a for host system that we will copy over in
     # the install phase.
@@ -92,10 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
   }
   // lib.optionalAttrs isCross {
-    # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
-    # to be different from CC/CXX
-    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
-    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
+    # Go's "target architecture" is our host, so these variables are the compilers for
+    # building the toolchain for hostPlatform (passed as GOOS/GOARCH above)
+    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
   };
 
   buildPhase = ''
@@ -108,8 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     export PATH=$(pwd)/bin:$PATH
 
     ${lib.optionalString isCross ''
-      # Independent from host/target, CC should produce code for the building system.
-      # We only set it when cross-compiling.
+      # "Command line to run to compile C code for GOHOSTARCH."
+      # Go's "host" is our buildPlatform.
       export CC=${buildPackages.stdenv.cc}/bin/cc
       # Prefer external linker for cross when CGO is supported, since
       # we haven't taught go's internal linker to pick the correct ELF
