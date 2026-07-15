From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm: add comment about backport selectiondag miscompile fix
Date: Wed, 15 Jul 2026 14:37:42 +0000
Message-ID: <542255.patch.28e45056984f@nixpkgs.nixlore.dev>
In-Reply-To: <542255@nixpkgs.nixlore.dev>
References: <542255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542255/commits/28e45056984f078671a9732253b51b8b8ba657a0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index c84539690668..74badbfbd169 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -230,6 +230,10 @@ stdenv.mkDerivation (
         # segfaulting code. The patch was made to LLVM 23, but the tests have
         # many conflicts, so we vendor a version-specific modified version.
         #
+        # This should be backported to older LLVM versions as well, but this
+        # has not yet been done in order to ship the more important fixes
+        # quickly.
+        #
         # Rust issue: https://github.com/rust-lang/rust/issues/159035
         # LLVM issue: https://github.com/llvm/llvm-project/issues/208611
         # LLVM PR: https://github.com/llvm/llvm-project/pull/208683
