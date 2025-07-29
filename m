From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_20.llvm: always apply riscv64-specific patch
Date: Tue, 29 Jul 2025 12:12:42 +0000
Message-ID: <429337.patch.a35503fc5350@nixpkgs.nixlore.dev>
In-Reply-To: <429337@nixpkgs.nixlore.dev>
References: <429337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429337/commits/a35503fc5350944bccd199428fae6216cc417239
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 5d8506627aa7..928ec4fab8bb 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -296,7 +296,7 @@ stdenv.mkDerivation (
           # Just like the `llvm-lit-cfg` patch, but for `polly`.
           (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch")
       ++
-        lib.optional (lib.versions.major release_version == "20" && stdenv.hostPlatform.isRiscV)
+        lib.optional (lib.versions.major release_version == "20")
           # Test failure on riscv64, fixed in llvm 21
           # https://github.com/llvm/llvm-project/issues/150818
           (
