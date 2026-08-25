From: "jj" <jsjeges@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emscripten: cut the patch comments to the header prose alone
Date: Tue, 25 Aug 2026 12:14:18 +0000
Message-ID: <556385.patch.e7a83d693e11@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385/commits/e7a83d693e11a31e1daac06162e029694265a864
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the default.nix comment and the C comment; shorten the patch
header.

Assisted-by: Claude Code (Claude Fable 5)
---
 ...nwind-restore-Unwind_CallPersonality.patch | 21 +++++++------------
 .../compilers/emscripten/default.nix          |  1 -
 2 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
index 567ba7fa445e..407f9573f670 100644
--- a/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
+++ b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
@@ -1,23 +1,18 @@
-libunwind: restore _Unwind_CallPersonality for release-LLVM pairing
+libunwind: restore _Unwind_CallPersonality for release LLVM
 
-Nixpkgs pairs the emscripten runtime with the generic llvmPackages release
-LLVM instead of the trunk commit emsdk pins (default.nix already patches
-EXPECTED_LLVM_VERSION accordingly). Release LLVM (<= 22.x) WasmEHPrepare
-still emits calls to _Unwind_CallPersonality in landing pads; emscripten's
-system libs dropped that entry point when the personality wrapper moved
-into libc++abi as __gxx_wasm_personality_v0 (called directly by trunk
-LLVM's codegen). Restore the old entry point as a forwarder so that
--fwasm-exceptions links. Drop this when llvmPackages reaches an LLVM that
-calls the personality directly.
+Nixpkgs builds emscripten with the release LLVM, not the llvm-project
+main commit that emsdk pins. Release LLVM (<= 22.x) emits calls to
+_Unwind_CallPersonality. llvm-project PR #209282 moved that helper into
+libc++abi, renamed to __gxx_wasm_personality_v0. Add the old name back
+as a forwarder to the new name. Remove this patch when llvmPackages
+reaches LLVM 23.
 
 --- a/system/lib/libunwind/src/Unwind-wasm.c
 +++ b/system/lib/libunwind/src/Unwind-wasm.c
-@@ -95,4 +95,13 @@
+@@ -95,4 +95,11 @@
    return 0;
  }
  
-+/// Release LLVM (<= 22.x) still emits calls to this helper; its body moved
-+/// into libc++abi as __gxx_wasm_personality_v0 (llvm-project #209282).
 +_Unwind_Reason_Code __gxx_wasm_personality_v0(void *exception_ptr);
 +
 +_LIBUNWIND_EXPORT _Unwind_Reason_Code
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 43321a03ec66..54636b0a0fbb 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation rec {
     (replaceVars ./0001-emulate-clang-sysroot-include-logic.patch {
       resourceDir = "${llvmEnv}/lib/clang/${lib.versions.major llvmPackages.llvm.version}/";
     })
-    # Readd the entry point release LLVM emits; without it, -fwasm-exceptions fails to link.
     ./0002-libunwind-restore-Unwind_CallPersonality.patch
   ];
 
