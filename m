From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_swift:_don=E2=80=99t_build_LLVM_tools?=
Date: Mon, 15 Sep 2025 21:46:53 +0000
Message-ID: <443273.patch.f7a051004792@nixpkgs.nixlore.dev>
In-Reply-To: <443273@nixpkgs.nixlore.dev>
References: <443273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443273/commits/f7a0510047928d781f8548640c3ccc009371d5d1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These aren’t required by the build, and fail to compile with the
LLVM 21 / Darwin system libc++ changes.
---
 pkgs/development/compilers/swift/compiler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 5de54078f519..5a9b1f54ac82 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -532,6 +532,7 @@ stdenv.mkDerivation {
     # - We can further reduce targets to just our targetPlatform.
     cmakeFlags="
       -GNinja
+      -DLLVM_BUILD_TOOLS=NO
       -DLLVM_ENABLE_PROJECTS=clang
       -DLLVM_TARGETS_TO_BUILD=${
         {
