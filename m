From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] all-packages: use pkgs.__splicedPackages scope
Date: Mon, 03 Nov 2025 14:05:31 +0000
Message-ID: <458111.patch.309f63674aa9@nixpkgs.nixlore.dev>
In-Reply-To: <458111@nixpkgs.nixlore.dev>
References: <458111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458111/commits/309f63674aa9bc2a625ed335d9b474257e087aa5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix | 2 +-
 pkgs/top-level/all-packages.nix                    | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 806cf214b4ea..623fe8e35940 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -278,7 +278,7 @@ makeScopeWithSplicing' {
 
       bintoolsNoLibc = wrapBintoolsWith {
         bintools = self.bintools-unwrapped;
-        libc = targetPackages.preLibcHeaders;
+        libc = targetPackages.preLibcHeaders or pkgs.preLibcHeaders;
       };
 
       bintools = wrapBintoolsWith {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b035938e28b..ec23f3dd2ebb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25,7 +25,7 @@ in
 
 res: pkgs: super:
 
-with pkgs;
+with pkgs.__splicedPackages;
 
 {
   # A module system style type tag
@@ -4615,6 +4615,7 @@ with pkgs;
   # built with, and use, that cross-compiled libc.
   gccWithoutTargetLibc =
     let
+      binutilsNoLibc = pkgsHostTarget.binutilsNoLibc;
       libc1 = binutilsNoLibc.libc;
     in
     (wrapCCWith {
