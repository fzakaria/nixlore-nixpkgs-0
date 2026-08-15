From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] llvmPackages.libunwind: enable structuredAttrs
Date: Sat, 15 Aug 2026 20:48:38 +0000
Message-ID: <553112.patch.e3a1b84fa29b@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112/commits/e3a1b84fa29b4ebb2e68d3e5d0cf4372bd74e19a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libunwind/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index a87f773fd278..67ac750a231e 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s $out/lib/libunwind.dll.a $out/lib/libgcc_s.dll.a
     '';
 
+  __structuredAttrs = true;
+
   meta = llvm_meta // {
     # Details: https://github.com/llvm/llvm-project/blob/main/libunwind/docs/index.rst
     homepage = "https://clang.llvm.org/docs/Toolchain.html#unwind-library";
