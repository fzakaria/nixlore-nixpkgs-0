From: "jj" <jsjeges@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emscripten: fix -fwasm-exceptions link failure with release LLVM
Date: Tue, 25 Aug 2026 12:14:16 +0000
Message-ID: <556385.patch.e114a2cd6096@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385/commits/e114a2cd609678ef9d37327c3eec64b2c132f807
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs builds emscripten with the generic llvmPackages release LLVM,
not the llvm-project main-branch commit that emsdk pins. Release LLVM
(<= 22.x) generates calls to _Unwind_CallPersonality in catch handlers.
Emscripten's bundled libunwind no longer defines _Unwind_CallPersonality:
llvm-project PR #209282 moved the helper into libc++abi under the name
__gxx_wasm_personality_v0. Restore the old entry point as a forwarder to
__gxx_wasm_personality_v0, so that -fwasm-exceptions links.

Assisted-by: Claude Code (Claude Fable 5)
---
 ...nwind-restore-Unwind_CallPersonality.patch | 31 +++++++++++++++++++
 .../compilers/emscripten/default.nix          |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch

diff --git a/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
new file mode 100644
index 000000000000..1f8b62a319ed
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
@@ -0,0 +1,31 @@
+libunwind: restore _Unwind_CallPersonality for release-LLVM pairing
+
+Nixpkgs pairs the emscripten runtime with the generic llvmPackages release
+LLVM instead of the trunk commit emsdk pins (default.nix already patches
+EXPECTED_LLVM_VERSION accordingly). Release LLVM (<= 22.x) WasmEHPrepare
+still emits calls to _Unwind_CallPersonality in landing pads; emscripten's
+system libs dropped that entry point when the personality wrapper moved
+into libc++abi as __gxx_wasm_personality_v0 (called directly by trunk
+LLVM's codegen). Restore the old entry point as a forwarder so that
+-fwasm-exceptions links. Drop this when llvmPackages reaches an LLVM that
+calls the personality directly.
+
+--- a/system/lib/libunwind/src/Unwind-wasm.c
++++ b/system/lib/libunwind/src/Unwind-wasm.c
+@@ -80,4 +80,16 @@
+   return 0;
+ }
+ 
++/// Restored from LLVM <= 22.x libunwind: release LLVM's WasmEHPrepare emits
++/// calls to _Unwind_CallPersonality in landing pads, while emscripten's pinned
++/// (trunk) LLVM calls the personality directly. The personality wrapper that
++/// used to live here moved into libc++abi as __gxx_wasm_personality_v0, so
++/// forward to it. Needed when pairing this runtime with a release LLVM.
++_Unwind_Reason_Code __gxx_wasm_personality_v0(void *exception_ptr);
++
++_LIBUNWIND_EXPORT _Unwind_Reason_Code
++_Unwind_CallPersonality(void *exception_ptr) {
++  return __gxx_wasm_personality_v0(exception_ptr);
++}
++
+ #endif // defined(__WASM_EXCEPTIONS__)
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index cf4576b9402f..f2868700a3cc 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -69,6 +69,9 @@ stdenv.mkDerivation rec {
     (replaceVars ./0001-emulate-clang-sysroot-include-logic.patch {
       resourceDir = "${llvmEnv}/lib/clang/${lib.versions.major llvmPackages.llvm.version}/";
     })
+    # Release LLVM still emits _Unwind_CallPersonality, which emscripten's
+    # system libs dropped; without this, -fwasm-exceptions fails to link.
+    ./0002-libunwind-restore-Unwind_CallPersonality.patch
   ];
 
   buildPhase = ''
