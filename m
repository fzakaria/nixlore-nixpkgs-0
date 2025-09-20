From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] llvmPackages.clang: add powerpc-linux as bad platform
Date: Sat, 20 Sep 2025 19:33:40 +0000
Message-ID: <444749.patch.3b917513a27a@nixpkgs.nixlore.dev>
In-Reply-To: <444749@nixpkgs.nixlore.dev>
References: <444749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444749/commits/3b917513a27a2bea1a288f61a341e5d3688e8884
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 3cb821a7516b..a9bb052ee5ee 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -227,6 +227,9 @@ stdenv.mkDerivation (
         parse C/C++ code.
       '';
       mainProgram = "clang";
+      badPlatforms = (llvm_meta.badPlatforms or [ ]) ++ [
+        "powerpc-linux"
+      ];
     };
   }
   // lib.optionalAttrs enableManpages {
