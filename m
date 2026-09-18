From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] llvmPackages.clang: fix unpatched shebangs
Date: Fri, 18 Sep 2026 22:24:34 +0000
Message-ID: <564731.patch.ca4743010788@nixpkgs.nixlore.dev>
In-Reply-To: <564731@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731/commits/ca474301078806847f2408ed4c7664ae34ed259c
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
