From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.torchWithXpu: device-link with the actual unwrapped compiler
Date: Mon, 12 Oct 2026 17:31:34 +0000
Message-ID: <573288.patch.b26bf3372e66@nixpkgs.nixlore.dev>
In-Reply-To: <573288@nixpkgs.nixlore.dev>
References: <573288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573288/commits/b26bf3372e667007b4a36beb0f3301e764db4f89
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

intel-llvm is itself cc-wrapped, so ${intel-llvm}/bin/clang++ still adds
-Wl, flags to the -fsycl-link step and fails with "cannot specify -o when
generating multiple output files". Use intel-llvm.unwrapped instead.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_013xdWrVMgnMBQ8UaLQv53RJ
---
 pkgs/development/python-modules/torch/source/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 9dbf4664322e..a318cf9ac929 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -512,7 +512,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # images uncompressed, ~3.4GB for arl-h alone.)
     substituteInPlace third_party/torch-xpu-ops/cmake/Modules/FindSYCL.cmake \
       --replace-fail 'COMMAND ''${CMAKE_SYCL_COMPILER_LAUNCHER} ''${SYCL_EXECUTABLE}' \
-                     'COMMAND ''${CMAKE_SYCL_COMPILER_LAUNCHER} ${intel-llvm}/bin/clang++'
+                     'COMMAND ''${CMAKE_SYCL_COMPILER_LAUNCHER} ${intel-llvm.unwrapped}/bin/clang++'
 
     # Build AOT images only, without the spir64 JIT fallback.
     substituteInPlace third_party/torch-xpu-ops/cmake/BuildFlags.cmake \
