From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.llvm: avoid build directory references
Date: Sun, 03 Aug 2025 21:55:08 +0000
Message-ID: <430776.patch.12d57950ec6b@nixpkgs.nixlore.dev>
In-Reply-To: <430776@nixpkgs.nixlore.dev>
References: <430776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430776/commits/12d57950ec6be13603ded3f7e8f5242a01565b84
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/llvm/default.nix        |  5 ++++-
 .../common/llvm/llvm-config-reproducibility.patch | 15 +++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 41e29c0d1808..c082028be93f 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -121,10 +121,13 @@ stdenv.mkDerivation (
     ];
 
     patches =
+      # Don’t include a reference to the build directory in the
+      # installed `llvm-config(1)`.
+      [ ./llvm-config-reproducibility.patch ]
       # Support custom installation dirs
       # Originally based off https://reviews.llvm.org/D99484
       # Latest state: https://github.com/llvm/llvm-project/pull/125376
-      [ (getVersionFile "llvm/gnu-install-dirs.patch") ]
+      ++ [ (getVersionFile "llvm/gnu-install-dirs.patch") ]
       ++
         lib.optional (lib.versionOlder release_version "19")
           # Add missing include headers to build against gcc-15:
diff --git a/pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch b/pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch
new file mode 100644
index 000000000000..64e97d8e2cf3
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/llvm/llvm-config-reproducibility.patch
@@ -0,0 +1,15 @@
+diff --git llvm/tools/llvm-config/CMakeLists.txt llvm/tools/llvm-config/CMakeLists.txt
+index 3a8f40b9c6..4e63f85d81 100644
+--- llvm/tools/llvm-config/CMakeLists.txt
++++ llvm/tools/llvm-config/CMakeLists.txt
+@@ -55,8 +55,8 @@
+ string(REGEX MATCH "-std=[^ ]+" LLVM_C_STD_FLAG ${CMAKE_C_FLAGS})
+ 
+ # Use configure_file to create BuildVariables.inc.
+-set(LLVM_SRC_ROOT ${LLVM_MAIN_SRC_DIR})
+-set(LLVM_OBJ_ROOT ${LLVM_BINARY_DIR})
++set(LLVM_SRC_ROOT "/no-such-path")
++set(LLVM_OBJ_ROOT "/no-such-path")
+ set(LLVM_CPPFLAGS "${LLVM_DEFINITIONS}")
+ set(LLVM_CFLAGS "${LLVM_C_STD_FLAG} ${LLVM_DEFINITIONS}")
+ # The language standard potentially affects the ABI/API of LLVM, so we want
