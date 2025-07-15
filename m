From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gccNGPackages: dedupe flags by inheriting
Date: Tue, 15 Jul 2025 04:57:30 +0000
Message-ID: <425294.patch.bf16a5ecbc7d@nixpkgs.nixlore.dev>
In-Reply-To: <425294@nixpkgs.nixlore.dev>
References: <425294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425294/commits/bf16a5ecbc7d730193d26d4b15b23161877a9f6a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/ng/common/default.nix       | 22 +++++--------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 98ce3bb89c1e..cec1dae019ac 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -127,10 +127,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetGccPackages.libgcc
         ];
-        nixSupport.cc-cflags = [
-          "-B${targetGccPackages.libgcc}/lib"
-          "-B${targetGccPackages.libssp}/lib"
-          "-B${targetGccPackages.libatomic}/lib"
+        nixSupport.cc-cflags = gccPackages.gfortranNoLibgfortran.nixSupport.cc-cflags ++ [
           "-B${targetGccPackages.libgfortran}/lib/"
         ];
       };
@@ -142,11 +139,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetGccPackages.libgcc
         ];
-        nixSupport.cc-cflags = [
-          "-B${targetGccPackages.libgcc}/lib"
-          "-B${targetGccPackages.libssp}/lib"
-          "-B${targetGccPackages.libatomic}/lib"
-        ];
+        inherit (gccPackages.gcc) nixSupport;
       };
 
       gcc = wrapCCWith rec {
@@ -156,9 +149,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetGccPackages.libgcc
         ];
-        nixSupport.cc-cflags = [
-          "-B${targetGccPackages.libgcc}/lib"
-          "-B${targetGccPackages.libssp}/lib"
+        nixSupport.cc-cflags = gccPackages.gccWithLibatomic.nixSupport.cc-cflags ++ [
           "-B${targetGccPackages.libatomic}/lib"
         ];
       };
@@ -200,8 +191,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetGccPackages.libgcc
         ];
-        nixSupport.cc-cflags = [
-          "-B${targetGccPackages.libgcc}/lib"
+        nixSupport.cc-cflags = gccPackages.gccWithLibc.nixSupport.cc-cflags ++ [
           "-B${targetGccPackages.libssp}/lib"
         ];
       };
@@ -217,9 +207,7 @@ makeScopeWithSplicing' {
         extraPackages = [
           targetGccPackages.libgcc
         ];
-        nixSupport.cc-cflags = [
-          "-B${targetGccPackages.libgcc}/lib"
-          "-B${targetGccPackages.libssp}/lib"
+        nixSupport.cc-cflags = gccPackages.gccWithLibssp.nixSupport.cc-cflags ++ [
           "-B${targetGccPackages.libatomic}/lib"
         ];
       };
