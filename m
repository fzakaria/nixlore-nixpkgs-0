From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] go: restore GO_EXTLINK_ENABLED env variable to be gated on build != target
Date: Mon, 21 Sep 2026 19:47:48 +0000
Message-ID: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635/commits/fee211b582c36f8634e20f68d82565c56e71885b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 20 ++++++++++++++------
 pkgs/development/compilers/go/1.27.nix | 20 ++++++++++++++------
 2 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 7fece112cbfb..3efd0ed9a2ba 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -91,6 +91,20 @@ stdenv.mkDerivation (finalAttrs: {
     # building the toolchain for hostPlatform (passed as GOOS/GOARCH above)
     CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
     CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
+  }
+  // lib.optionalAttrs (!lib.systems.equals stdenv.buildPlatform stdenv.targetPlatform) {
+    # Prefer external linker for cross when CGO is supported, since
+    # we haven't taught go's internal linker to pick the correct ELF
+    # interpreter for cross
+    # When CGO is not supported we rely on static binaries being built
+    # since they don't need an ELF interpreter
+
+    # Without an equivalent, pkgsStatic builds fail. See for some extra context
+    # https://github.com/NixOS/nixpkgs/issues/582185
+
+    # TODO: Clean this up. Out-of-tree users should almost never be hitting this case,
+    # except through buildGoModule, so we have relative freedom in doing so.
+    GO_EXTLINK_ENABLED = finalAttrs.env.CGO_ENABLED;
   };
 
   buildPhase = ''
@@ -106,12 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
       # "Command line to run to compile C code for GOHOSTARCH."
       # Go's "host" is our buildPlatform.
       export CC=${buildPackages.stdenv.cc}/bin/cc
-      # Prefer external linker for cross when CGO is supported, since
-      # we haven't taught go's internal linker to pick the correct ELF
-      # interpreter for cross
-      # When CGO is not supported we rely on static binaries being built
-      # since they don't need an ELF interpreter
-      export GO_EXTLINK_ENABLED=${toString finalAttrs.env.CGO_ENABLED}
     ''}
     ulimit -a
 
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 0560cb881775..04d0346b8fe7 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -91,6 +91,20 @@ stdenv.mkDerivation (finalAttrs: {
     # building the toolchain for hostPlatform (passed as GOOS/GOARCH above)
     CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
     CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
+  }
+  // lib.optionalAttrs (!lib.systems.equals stdenv.buildPlatform stdenv.targetPlatform) {
+    # Prefer external linker for cross when CGO is supported, since
+    # we haven't taught go's internal linker to pick the correct ELF
+    # interpreter for cross
+    # When CGO is not supported we rely on static binaries being built
+    # since they don't need an ELF interpreter
+
+    # Without an equivalent, pkgsStatic builds fail. See for some extra context
+    # https://github.com/NixOS/nixpkgs/issues/582185
+
+    # TODO: Clean this up. Out-of-tree users should almost never be hitting this case,
+    # except through buildGoModule, so we have relative freedom in doing so.
+    GO_EXTLINK_ENABLED = finalAttrs.env.CGO_ENABLED;
   };
 
   buildPhase = ''
@@ -106,12 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
       # "Command line to run to compile C code for GOHOSTARCH."
       # Go's "host" is our buildPlatform.
       export CC=${buildPackages.stdenv.cc}/bin/cc
-      # Prefer external linker for cross when CGO is supported, since
-      # we haven't taught go's internal linker to pick the correct ELF
-      # interpreter for cross
-      # When CGO is not supported we rely on static binaries being built
-      # since they don't need an ELF interpreter
-      export GO_EXTLINK_ENABLED=${toString finalAttrs.env.CGO_ENABLED}
     ''}
     ulimit -a
 
