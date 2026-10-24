From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] intel-llvm: don't treat sphinx warnings as errors
Date: Sat, 24 Oct 2026 22:14:41 +0000
Message-ID: <578539.patch.818bb6cac903@nixpkgs.nixlore.dev>
In-Reply-To: <578539@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539/commits/818bb6cac903c5832f517b0d88f8e3915e9d6762
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pygments 2.21.0 fails to lex C++ attributes like [[sycl::...]] in the
clang docs, and the resulting highlighting_failure warnings break the
build because LLVM passes -W to sphinx-build. Match the regular LLVM
packages: disable warnings-as-errors and skip the unused HTML docs.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/intel-llvm/unwrapped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 1278a29ac1d7..48c3a2d47cb1 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -285,6 +285,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LLVM_BUILD_DOCS" enableManpages)
     (lib.cmakeBool "LLVM_ENABLE_SPHINX" enableManpages)
     (lib.cmakeBool "SPHINX_OUTPUT_MAN" enableManpages)
+    (lib.cmakeBool "SPHINX_OUTPUT_HTML" false)
+    (lib.cmakeBool "SPHINX_WARNINGS_AS_ERRORS" false)
 
     # The buildbot script always enables level-zero no matter what.
     # To allow disabling level-zero, we override its flag here,
