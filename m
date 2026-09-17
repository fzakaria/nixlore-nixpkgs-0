From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] llvmPackages.clang: fix unpatched shebangs
Date: Thu, 17 Sep 2026 10:09:22 +0000
Message-ID: <564161.patch.5e9e741de62c@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/5e9e741de62c29ab15d804c3d594b6dcf552f629
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index dce11c11eb5a..374082a3ccda 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -12,6 +12,7 @@
   release_version,
   version,
   python3,
+  perl,
   buildLlvmPackages,
   fixDarwinDylibNames,
   enableManpages ? false,
@@ -97,6 +98,8 @@ stdenv.mkDerivation (
     buildInputs = [
       libxml2
       libllvm
+      python3
+      perl
     ];
 
     strictDeps = true;
