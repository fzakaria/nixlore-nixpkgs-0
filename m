From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.clang-tools: set SDKROOT on darwin
Date: Thu, 17 Sep 2026 01:01:03 +0000
Message-ID: <564065.patch.2783415344c5@nixpkgs.nixlore.dev>
In-Reply-To: <564065@nixpkgs.nixlore.dev>
References: <564065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564065/commits/2783415344c5b57f17c1bb7d80a4e2e031143492
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, tools fail to locate stdlib headers.

Fixes #354768
---
 pkgs/development/compilers/llvm/common/clang-tools/wrapper | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index 6601d6875f8e..0a496f779153 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -47,6 +47,9 @@ for arg in "$@" $CLANGD_FLAGS; do
 done
 
 if [ "$extendcpath" = true ]; then
+  source @clang@/nix-support/utils.bash
+  source @clang@/nix-support/darwin-sdk-setup.bash
+
   export C_INCLUDE_PATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                                           $(<@clang@/nix-support/libc-cflags))
 
