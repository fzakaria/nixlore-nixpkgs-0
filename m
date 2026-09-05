From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] llvmPackages.lldb-manpages: remove redundant attributes
Date: Sat, 05 Sep 2026 00:55:51 +0000
Message-ID: <560068.patch.be4c0c1cc07a@nixpkgs.nixlore.dev>
In-Reply-To: <560068@nixpkgs.nixlore.dev>
References: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068/commits/be4c0c1cc07aaa83c560f8e3289fecfd365bcd5e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults and inherited values are identical.
---
 pkgs/development/compilers/llvm/common/lldb/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 89ec2a3ede13..ee927ae46601 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -219,8 +219,6 @@ stdenv.mkDerivation (
 
     ninjaFlags = [ "docs-lldb-man" ];
 
-    propagatedBuildInputs = [ ];
-
     # manually install lldb man page
     installPhase = ''
       runHook preInstall
@@ -231,13 +229,10 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    postPatch = null;
     postInstall = null;
 
     outputs = [ "out" ];
 
-    doCheck = false;
-
     meta = llvm_meta // {
       description = "man pages for LLDB ${version}";
       homepage = "https://github.com/llvm/llvm-project";
