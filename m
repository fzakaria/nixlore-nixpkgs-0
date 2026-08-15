From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] llvmPackages.libc: avoid using substituteAll
Date: Sat, 15 Aug 2026 20:48:34 +0000
Message-ID: <553112.patch.466c6dc40eda@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/466c6dc40edadf48b66f280489e0fac34f447a2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work with structuredAttrs
---
 pkgs/development/compilers/llvm/common/libc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 554035d13992..c6e29c5a4ed3 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -71,7 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall =
     lib.optionalString (!isFullBuild) ''
-      substituteAll ${./libc-shim.tpl} $out/lib/libc.so
+      substitute ${./libc-shim.tpl} $out/lib/libc.so \
+        --replace-fail "@out@" "$out" \
+        --replace-fail "@libc@" "${stdenv.cc.libc}"
     ''
     # LLVM libc doesn't recognize static vs dynamic yet.
     # Treat LLVM libc as a static libc, requires this symlink until upstream fixes it.
@@ -79,8 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
       ln $out/lib/crt1.o $out/lib/Scrt1.o
     '';
 
-  libc = if (!isFullBuild) then stdenv.cc.libc else null;
-
   cmakeFlags = [
     (lib.cmakeBool "LLVM_LIBC_FULL_BUILD" isFullBuild)
     (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc;compiler-rt")
