From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clang-tools: don't include C++ include paths in $CPATH
Date: Wed, 28 Jan 2026 11:41:39 +0000
Message-ID: <484705.patch.10b12020a84a@nixpkgs.nixlore.dev>
In-Reply-To: <484705@nixpkgs.nixlore.dev>
References: <484705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484705/commits/10b12020a84a5dcd211b6625674eb2a4f46a0ccc
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/clang-tools/wrapper | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
index fa74a18b3c9f..c4ec3ed764ca 100755
--- a/pkgs/development/compilers/llvm/common/clang-tools/wrapper
+++ b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
@@ -1,6 +1,24 @@
 #!/bin/sh
 
 buildcpath() {
+  local path after
+  while (( $# )); do
+    case $1 in
+        -isystem)
+            shift
+            path=$path${path:+':'}$1
+            ;;
+        -idirafter)
+            shift
+            after=$after${after:+':'}$1
+            ;;
+    esac
+    shift
+  done
+  echo $path${after:+':'}$after
+}
+
+buildcpluspath() {
   local path after
   while (( $# )); do
     case $1 in
@@ -32,9 +50,9 @@ if [ "$extendcpath" = true ]; then
   export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                                  $(<@clang@/nix-support/libc-cflags))
 
-  export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                                                                        $(<@clang@/nix-support/libcxx-cxxflags) \
-                                                                                        $(<@clang@/nix-support/libc-cflags))
+  export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpluspath ${NIX_CFLAGS_COMPILE} \
+                                                                                            $(<@clang@/nix-support/libcxx-cxxflags) \
+                                                                                            $(<@clang@/nix-support/libc-cflags))
 fi
 
 @out@/bin/$(basename $0)-unwrapped "$@"
