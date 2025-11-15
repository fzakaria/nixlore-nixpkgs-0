From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: fix build with Clang 21 by adding missing type_traits include
Date: Sat, 15 Nov 2025 02:18:33 +0000
Message-ID: <461790.patch.86707de1220d@nixpkgs.nixlore.dev>
In-Reply-To: <461790@nixpkgs.nixlore.dev>
References: <461790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461790/commits/86707de1220d0d31a4978fa5d62d6cf94936b8ac
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift 5.10.1's bundled LLVM headers are missing an explicit
`#include <type_traits>` in llvm/Support/type_traits.h, which causes
compilation failures with Clang 21.1.2. Modern Clang versions are
stricter about implicit includes and require explicit includes for
standard library types like std::is_class.
---
 .../compilers/swift/compiler/default.nix      |  1 +
 .../patches/llvm-type-traits-include.patch    | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/compiler/patches/llvm-type-traits-include.patch

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 5bb32d8496cd..154e9d7c6fe2 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -347,6 +347,7 @@ stdenv.mkDerivation {
     patch -p1 -d swift -i $TMPDIR/swift-separate-lib.patch
 
     patch -p1 -d llvm-project/llvm -i ${./patches/llvm-module-cache.patch}
+    patch -p1 -d llvm-project/llvm -i ${./patches/llvm-type-traits-include.patch}
 
     for lldbPatch in ${
       lib.escapeShellArgs [
diff --git a/pkgs/development/compilers/swift/compiler/patches/llvm-type-traits-include.patch b/pkgs/development/compilers/swift/compiler/patches/llvm-type-traits-include.patch
new file mode 100644
index 000000000000..c6b39d277c9f
--- /dev/null
+++ b/pkgs/development/compilers/swift/compiler/patches/llvm-type-traits-include.patch
@@ -0,0 +1,19 @@
+Fix missing #include <type_traits> for compatibility with Clang 21
+
+The LLVM headers bundled with Swift 5.10.1 are missing an explicit include
+of <type_traits>, which causes compilation failures with newer Clang versions
+(e.g., Clang 21.1.2) that are stricter about implicit includes.
+
+This patch adds the missing include to fix the build error:
+  error: missing '#include <type_traits>'; 'is_class' must be defined before it is used
+
+--- a/include/llvm/Support/type_traits.h
++++ b/include/llvm/Support/type_traits.h
+@@ -15,6 +15,7 @@
+ #define LLVM_SUPPORT_TYPE_TRAITS_H
+
+ #include "llvm/Support/Compiler.h"
++#include <type_traits>
+ #include <utility>
+
+ namespace llvm {
