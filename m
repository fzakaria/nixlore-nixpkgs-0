From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] llvmPackages.clang-tools: avoid using substituteAll
Date: Sat, 15 Aug 2026 20:48:23 +0000
Message-ID: <553112.patch.ba750cba7ae2@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/ba750cba7ae2fb5b1a19111ca28c82bc9c77c342
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work with structuredAttrs
---
 .../compilers/llvm/common/clang-tools/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
index 37376a198a90..91daa95d07cf 100644
--- a/pkgs/development/compilers/llvm/common/clang-tools/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "clang-tools";
   version = lib.getVersion clang-unwrapped;
   dontUnpack = true;
-  clang = if enableLibcxx then libcxxClang else clang;
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -41,7 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
       fi
 
       cp $toolPath $out/bin/$toolName-unwrapped
-      substituteAll ${./wrapper} $out/bin/$toolName
+      substitute ${./wrapper} $out/bin/$toolName \
+        --replace-fail "@clang@" "${if enableLibcxx then libcxxClang else clang}" \
+        --replace-fail "@out@" "$out"
       chmod +x $out/bin/$toolName
     done
 
