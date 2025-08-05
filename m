From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.llvm: propagate `libxml2`
Date: Tue, 05 Aug 2025 18:53:55 +0000
Message-ID: <431240.patch.2a621ee3d821@nixpkgs.nixlore.dev>
In-Reply-To: <431240@nixpkgs.nixlore.dev>
References: <431240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431240/commits/2a621ee3d82190885a5352649128d358e6e601d8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems something changed about LLVM’s CMake dependency handling
in 21, and at least the bootstrap `ld64` now passes `-lxml2` during
the build.

Hopefully this also means static is also fixed, so I’ve
optimistically dropped that without testing.
---
 .../development/compilers/llvm/common/llvm/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 928ec4fab8bb..1ff74132892f 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -328,7 +328,6 @@ stdenv.mkDerivation (
     ];
 
     buildInputs = [
-      libxml2
       libffi
     ]
     ++ optional enablePFM libpfm; # exegesis
@@ -337,7 +336,10 @@ stdenv.mkDerivation (
       (lib.optional (
         lib.versionAtLeast release_version "14" || stdenv.buildPlatform == stdenv.hostPlatform
       ) ncurses)
-      ++ [ zlib ];
+      ++ [
+        zlib
+        libxml2
+      ];
 
     postPatch =
       optionalString stdenv.hostPlatform.isDarwin (
@@ -627,10 +629,6 @@ stdenv.mkDerivation (
         (lib.cmakeBool "LLVM_ENABLE_PIC" false)
         (lib.cmakeBool "CMAKE_SKIP_INSTALL_RPATH" true)
         (lib.cmakeBool "LLVM_BUILD_STATIC" true)
-        # libxml2 needs to be disabled because the LLVM build system ignores its .la
-        # file and doesn't link zlib as well.
-        # https://github.com/ClangBuiltLinux/tc-build/issues/150#issuecomment-845418812
-        (lib.cmakeBool "LLVM_ENABLE_LIBXML2" false)
       ]
       ++ optionals enableManpages [
         (lib.cmakeBool "LLVM_BUILD_DOCS" true)
