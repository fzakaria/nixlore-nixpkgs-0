From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clang-tools: use $C_INCLUDE_PATH for C includes
Date: Wed, 28 Jan 2026 11:41:40 +0000
Message-ID: <484705.patch.0273d9cedf93@nixpkgs.nixlore.dev>
In-Reply-To: <484705@nixpkgs.nixlore.dev>
References: <484705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484705/commits/0273d9cedf93e6a98142d97f6a8d0cabcf2287a1
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$CPATH is taken to mean the same thing as -I by clang, whereas
$C_INCLUDE_PATH is -isystem. Using $CPATH means tools like clangd will
generate warnings for problems in system headers, which is undesirable.

See llvm/llvm-project#154015
---
 pkgs/development/compilers/llvm/common/clang-tools/wrapper | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index c4ec3ed764ca..bfd1da73cf61 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -47,8 +47,8 @@ for arg in "$@"; do
 done
 
 if [ "$extendcpath" = true ]; then
-  export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                                 $(<@clang@/nix-support/libc-cflags))
+  export C_INCLUDE_PATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                                          $(<@clang@/nix-support/libc-cflags))
 
   export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpluspath ${NIX_CFLAGS_COMPILE} \
                                                                                             $(<@clang@/nix-support/libcxx-cxxflags) \
