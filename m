From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: fix build with gcc15
Date: Sun, 07 Dec 2025 21:34:21 +0000
Message-ID: <468796.patch.649c69d226d2@nixpkgs.nixlore.dev>
In-Reply-To: <468796@nixpkgs.nixlore.dev>
References: <468796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468796/commits/649c69d226d274e861b21ea5777071e9c2483b5a
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patches from merged upstream commits:
https://github.com/llvm/llvm-project/commit/7e44305041d96b064c197216b931ae3917a34ac1
https://github.com/llvm/llvm-project/commit/7abf44069aec61eee147ca67a6333fc34583b524
(does not apply with `fetchpatch`)
https://github.com/swiftlang/swift/commit/a5c727125e952839c373fe47e9f9e359db3d4d38

Fixes build failure with gcc15:
```
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:109:62:
error: use of undeclared identifier 'uint64_t'
  109 |     std::conditional_t<sizeof(T) < 4 && sizeof(void *) >= 8, uint64_t,
      |                                                              ^~~~~~~~
...
/build/src/llvm-project/llvm/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h:86:50:
error: unknown type name 'uint64_t'
   86 |                               int MemoryOperand, uint64_t TSFlags);
      |                                                  ^
...
/build/src/swift/stdlib/include/llvm/ADT/SmallVector.h:93:69:
error: use of undeclared identifier 'uint64_t'
    typename std::conditional<sizeof(T) < 4 && sizeof(void *) >= 8, uint64_t,                                                                    ^
```
---
 .../compilers/swift/compiler/default.nix      | 19 +++++++++++++++++++
 .../llvm-X86MCTargetDesc-add-cstdint.patch    | 17 +++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/compiler/patches/llvm-X86MCTargetDesc-add-cstdint.patch

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 5bb32d8496cd..3dc17129d877 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -418,6 +418,25 @@ stdenv.mkDerivation {
     patchShebangs .
 
     ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      patch -p1 -d llvm-project/llvm -i ${
+        # Fix build with gcc15
+        fetchpatch {
+          name = "llvm-SmallVector-add-cstdint.patch";
+          url = "https://github.com/llvm/llvm-project/commit/7e44305041d96b064c197216b931ae3917a34ac1.patch";
+          stripLen = 1;
+          hash = "sha256-1htuzsaPHbYgravGc1vrR8sqpQ/NSQ8PUZeAU8ucCFk=";
+        }
+      }
+      patch -p1 -d llvm-project/llvm -i ${./patches/llvm-X86MCTargetDesc-add-cstdint.patch}
+      patch -p1 -d swift -i ${
+        fetchpatch {
+          name = "swift-SmallVector-add-cstdint.patch";
+          url = "https://github.com/swiftlang/swift/commit/a5c727125e952839c373fe47e9f9e359db3d4d38.patch";
+          hash = "sha256-DC+Z0JAO6BQXylbpJq7viKYOAhW8X5oxaqhEQ6CxAXk=";
+          includes = [ "stdlib/include/llvm/ADT/SmallVector.h" ];
+        }
+      }
+
       patch -p1 -d swift-corelibs-libdispatch -i ${
         # Fix the build with modern Clang.
         fetchpatch {
diff --git a/pkgs/development/compilers/swift/compiler/patches/llvm-X86MCTargetDesc-add-cstdint.patch b/pkgs/development/compilers/swift/compiler/patches/llvm-X86MCTargetDesc-add-cstdint.patch
new file mode 100644
index 000000000000..fac76b401e91
--- /dev/null
+++ b/pkgs/development/compilers/swift/compiler/patches/llvm-X86MCTargetDesc-add-cstdint.patch
@@ -0,0 +1,17 @@
+Rebase of:
+https://github.com/llvm/llvm-project/commit/7abf44069aec61eee147ca67a6333fc34583b524
+
+---
+ lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h b/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
+index e166b68668d9b..0e0e13e896aea 100644
+--- a/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
++++ b/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
+@@ -14,6 +14,7 @@
+ #define LLVM_LIB_TARGET_X86_MCTARGETDESC_X86MCTARGETDESC_H
+ 
++#include <cstdint>
+ #include <memory>
+ #include <string>
