From: "sophur" <48314599+sophuric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] symengine: add llvm as dependency
Date: Fri, 06 Nov 2026 12:20:05 +0000
Message-ID: <583992.patch.33fe6a994a6b@nixpkgs.nixlore.dev>
In-Reply-To: <583992@nixpkgs.nixlore.dev>
References: <583992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583992/commits/33fe6a994a6bf6accaaac3a2f367bd3342af79ec
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symengine/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
index 5b55cbe4a867..1e848b5b51ff 100644
--- a/pkgs/by-name/sy/symengine/package.nix
+++ b/pkgs/by-name/sy/symengine/package.nix
@@ -8,6 +8,7 @@
   flint,
   mpfr,
   libmpc,
+  libllvm,
   withShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     flint
     mpfr
     libmpc
+    libllvm
   ];
 
   cmakeFlags = [
@@ -53,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "INTEGER_CLASS" "flint")
     (lib.cmakeBool "WITH_SYMENGINE_THREAD_SAFE" true)
     (lib.cmakeBool "WITH_MPC" true)
+    (lib.cmakeBool "WITH_LLVM" true)
     (lib.cmakeBool "BUILD_FOR_DISTRIBUTION" true)
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_SHARED_LIBS" withShared)
