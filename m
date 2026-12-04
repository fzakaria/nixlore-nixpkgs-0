From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] llvmPackages.clang: fix Darwin stdenv definition
Date: Fri, 04 Dec 2026 15:37:17 +0000
Message-ID: <597544.patch.abb21d62d957@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/abb21d62d95712e101561135642a1d3a2d42ba8e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the FIXME. It’s needed to cross-compile compiler-rt from
Darwin.
---
 pkgs/development/compilers/llvm/common/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 43d99dcc1c47..8dfd106ceb38 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -319,10 +319,8 @@ makeScopeWithSplicing' {
       clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
         cc = self.clang-unwrapped;
         # This is used to build compiler-rt. Make sure to use the system libc++ on Darwin.
-        #
-        # FIXME: This should almost certainly use
-        # `stdenv.targetPlatform` and `targetPackages.darwin.libcxx`.
-        libcxx = if stdenv.hostPlatform.isDarwin then darwin.libcxx else targetLlvmPackages.libcxx;
+        libcxx =
+          if stdenv.targetPlatform.isDarwin then targetPackages.darwin.libcxx else targetLlvmPackages.libcxx;
         bintools = bintools';
         extraPackages = [
           targetLlvmPackages.compiler-rt-no-libc
