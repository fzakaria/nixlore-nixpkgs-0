From: "Jacob Abel" <jacobabel@nullpo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] FIXME: llvm: Add patches to fix windows clang (gnu front) build
Date: Sun, 27 Sep 2026 22:46:18 +0000
Message-ID: <567686.patch.f752db53e8fc@nixpkgs.nixlore.dev>
In-Reply-To: <567686@nixpkgs.nixlore.dev>
References: <567686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567686/commits/f752db53e8fc5d34c048b68dbe80a94bb040b765
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: Replace patch URL with upstream URL after PR merge.

Currently some minor bugs in the cmake scripts cause gnu-frontend clang
to be misidentified as clang-cl resulting in improper option formats
being used breaking the build. These patches fix that.

Signed-off-by: Jacob Abel <jacobabel@nullpo.dev>
---
 .../llvm/common/compiler-rt/default.nix          |  5 +++++
 .../compilers/llvm/common/libc/default.nix       |  9 +++++++--
 .../compilers/llvm/common/libcxx/default.nix     | 16 ++++++++++++++++
 .../compilers/llvm/common/llvm/default.nix       |  8 ++++++++
 4 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 5589393b7e97..41db39a6c135 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -121,6 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
     hash = "sha256-Av6CN95XjdUagIKh3AAjD0UK8r01fDz0cD0BLjZ70dg=";
     relative = "compiler-rt";
+  })
+  ++ lib.optional (lib.strings.versionOlder version "23.1.0") (fetchpatch {
+    url = "https://github.com/llvm/llvm-project/commit/77b7183542f7f6b3b47a271324c2ac93feb8f811.patch";
+    hash = "sha256-AEVaejvvgmay6zAqCSPZ6w4LGtySUCzKRqEErm88pIM=";
+    relative = "compiler-rt";
   });
 
   nativeBuildInputs = [
diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 0fa1f243cbf8..cd0e7584617f 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -51,10 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
   # Linux removed `linux/scc.h`, which breaks building compiler-rt. Upstream LLVM has fixed it in LLVM 22 and 23.
   patches =
     patches
-    ++ lib.optional (lib.strings.versionOlder version "22.1.5") (fetchpatch {
+    ++ (lib.optional (lib.strings.versionOlder version "22.1.5") (fetchpatch {
       url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
       hash = "sha256-BJwFPeYCBO+PnUMMC/3GSYPgn0vczkkbdw5qcnURPbI=";
-    });
+    }))
+    ++ (lib.optional (lib.versionOlder version "23.1.0") (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/77b7183542f7f6b3b47a271324c2ac93feb8f811.patch";
+      hash = "sha256-fyvMLfDGJz5ViNFCpgAGhCODRccAbcBBfk98Jvq7brc=";
+      relative = "runtimes";
+    }));
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 93dbb6c4503b..8176c52091c2 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -157,6 +157,22 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs utils/cat_files.py
   '';
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/aaad35a3876eba9c336449cb9a0012978e45a00e.patch";
+      hash = "sha256-oHS4X1DkdIuiY0hxKrSKuk8/sOfScYx8QaaRv1Eu32I=";
+    })
+    (fetchpatch {
+      url = "https://github.com/llvm/llvm-project/commit/93b261436572e4caab9a7f162c8dc12527951670.patch";
+      hash = "sha256-4w4MqBhxxV5tY5GdEkQSWmd3N+ItEocSV7kKRcf8r3Q=";
+    })
+  ]
+  ++ lib.optional (lib.versionOlder version "23.1.0") (fetchpatch {
+    url = "https://github.com/llvm/llvm-project/commit/77b7183542f7f6b3b47a271324c2ac93feb8f811.patch";
+    hash = "sha256-XKC85UG3dMiH10rzsyjX143p6As1u7SQBRIJNPKZvrQ=";
+    includes = [ "runtimes/CMakeLists.txt" ];
+  });
+
   nativeBuildInputs = [
     cmake
     ninja
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index dd2d7a5def69..eb6b78e68ad7 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -139,6 +139,14 @@ stdenv.mkDerivation (
       # Originally based off https://reviews.llvm.org/D99484
       # Latest state: https://github.com/llvm/llvm-project/pull/125376
       [ (getVersionFile "llvm/gnu-install-dirs.patch") ]
+      ++ [
+        (fetchpatch {
+          url = "https://github.com/llvm/llvm-project/commit/93b261436572e4caab9a7f162c8dc12527951670.patch";
+          hash = "sha256-G5b+rzHJVV0j4W5GRfTvOb0PZkdGrguXsEusF0DX/CQ=";
+          relative = "llvm";
+        })
+      ]
+
       ++ [
         # Running the tests involves invoking binaries (like `opt`) that depend on
         # the LLVM dylibs and reference them by absolute install path (i.e. their
