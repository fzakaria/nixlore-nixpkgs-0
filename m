From: "LCS-Dev" <xtremexspc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.lldb: fix build on darwin
Date: Sat, 26 Sep 2026 00:15:38 +0000
Message-ID: <567008.patch.9fd9652966c5@nixpkgs.nixlore.dev>
In-Reply-To: <567008@nixpkgs.nixlore.dev>
References: <567008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567008/commits/9fd9652966c579a890e14f850ef9d77933204fba
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB 23 always ad-hoc signs the lldb driver on Apple platforms, even without a codesigning identity, and does so through `xcrun codesign`, which is not available in the sandbox. Provide sigtool's codesign and point CMake at it directly.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index ec43ac177fce..e1503a2ecc83 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -94,6 +94,11 @@ stdenv.mkDerivation (
       makeWrapper
       lua5_3
     ]
+    # LLDB 23 ad-hoc signs the driver on Darwin even without an identity, via
+    # `xcrun codesign`, which the sandbox lacks; sigtool provides `codesign`.
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "23") [
+      darwin.sigtool
+    ]
     ++ lib.optionals enableManpages [
       python3.pkgs.sphinx
       python3.pkgs.myst-parser
@@ -130,6 +135,9 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (lib.cmakeBool "LLDB_USE_SYSTEM_DEBUGSERVER" true)
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "23") [
+      (lib.cmakeFeature "CMAKE_CODESIGN" "codesign")
+    ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       (lib.cmakeFeature "LLDB_CODESIGN_IDENTITY" "") # codesigning makes nondeterministic
     ]
