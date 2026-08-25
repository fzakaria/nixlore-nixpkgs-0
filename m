From: "jj" <jsjeges@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emscripten: trim the compat-patch comments to the essentials
Date: Tue, 25 Aug 2026 12:14:17 +0000
Message-ID: <556385.patch.a6aec2635534@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385/commits/a6aec26355345f6a9fca624e2820937544234c16
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also regenerate the hunk against the 6.0.8 sources so it applies at the
recorded offsets.

Assisted-by: Claude Code (Claude Fable 5)
---
 .../0002-libunwind-restore-Unwind_CallPersonality.patch  | 9 +++------
 pkgs/development/compilers/emscripten/default.nix        | 3 +--
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
index 1f8b62a319ed..567ba7fa445e 100644
--- a/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
+++ b/pkgs/development/compilers/emscripten/0002-libunwind-restore-Unwind_CallPersonality.patch
@@ -12,15 +12,12 @@ calls the personality directly.
 
 --- a/system/lib/libunwind/src/Unwind-wasm.c
 +++ b/system/lib/libunwind/src/Unwind-wasm.c
-@@ -80,4 +80,16 @@
+@@ -95,4 +95,13 @@
    return 0;
  }
  
-+/// Restored from LLVM <= 22.x libunwind: release LLVM's WasmEHPrepare emits
-+/// calls to _Unwind_CallPersonality in landing pads, while emscripten's pinned
-+/// (trunk) LLVM calls the personality directly. The personality wrapper that
-+/// used to live here moved into libc++abi as __gxx_wasm_personality_v0, so
-+/// forward to it. Needed when pairing this runtime with a release LLVM.
++/// Release LLVM (<= 22.x) still emits calls to this helper; its body moved
++/// into libc++abi as __gxx_wasm_personality_v0 (llvm-project #209282).
 +_Unwind_Reason_Code __gxx_wasm_personality_v0(void *exception_ptr);
 +
 +_LIBUNWIND_EXPORT _Unwind_Reason_Code
diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index f2868700a3cc..43321a03ec66 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -69,8 +69,7 @@ stdenv.mkDerivation rec {
     (replaceVars ./0001-emulate-clang-sysroot-include-logic.patch {
       resourceDir = "${llvmEnv}/lib/clang/${lib.versions.major llvmPackages.llvm.version}/";
     })
-    # Release LLVM still emits _Unwind_CallPersonality, which emscripten's
-    # system libs dropped; without this, -fwasm-exceptions fails to link.
+    # Readd the entry point release LLVM emits; without it, -fwasm-exceptions fails to link.
     ./0002-libunwind-restore-Unwind_CallPersonality.patch
   ];
 
