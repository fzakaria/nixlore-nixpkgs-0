From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime-legacy1: fix use-after-free in IGC SPIR-V translator
Date: Fri, 06 Nov 2026 04:23:55 +0000
Message-ID: <583861.patch.d7f0fc1cd073@nixpkgs.nixlore.dev>
In-Reply-To: <583861@nixpkgs.nixlore.dev>
References: <583861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583861/commits/d7f0fc1cd073266919a0d6d944f6e82927fe3187
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCLToSPIRVBase::runOCLToSPIRV reads pointers after erasing them, which can
crash kernel compilation. Apply the upstream fix, which is not on the
translator's llvm_release_160 branch.

Part of #583806.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../intel-graphics-compiler.nix                      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/intel-graphics-compiler.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/intel-graphics-compiler.nix
index 859ca5c54f5e..cc95c61fc7cc 100644
--- a/pkgs/by-name/in/intel-compute-runtime-legacy1/intel-graphics-compiler.nix
+++ b/pkgs/by-name/in/intel-compute-runtime-legacy1/intel-graphics-compiler.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   ninja,
   git,
@@ -76,6 +77,17 @@ stdenv.mkDerivation rec {
     # warnings within LLVM. This is in accordance with IGC disabling warnings
     # that originate from within LLVM (see `IGC/common/LLVMWarningsPush.hpp`).
     ./gcc15-allow-llvm-free-nonheap-object-warning.patch
+
+    # Fix a use-after-free in OCLToSPIRVBase::runOCLToSPIRV that can crash kernel
+    # compilation. Upstream has not backported this to llvm_release_160.
+    # https://github.com/NixOS/nixpkgs/issues/583806
+    (fetchpatch2 {
+      name = "fix-ocltospirv-use-after-free.patch";
+      url = "https://github.com/KhronosGroup/SPIRV-LLVM-Translator/commit/aea1ac74ed4301df12adbffff535f72f37d0bb13.patch?full_index=1";
+      hash = "sha256-g4OfY6TmAkOcl9WeflSyvTtbz6a+88jahWnyeRnhLcU=";
+      stripLen = 1;
+      extraPrefix = "llvm-project/llvm/projects/llvm-spirv/";
+    })
   ];
 
   sourceRoot = ".";
