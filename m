From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] mlton: change license to smlnj
Date: Sat, 04 Oct 2025 14:58:40 +0000
Message-ID: <448555.patch.eb0fb69ba181@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/eb0fb69ba181fbb0abf64561e152e92c1df45f5c
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/20130715.nix        | 2 +-
 pkgs/development/compilers/mlton/20180207-binary.nix | 2 +-
 pkgs/development/compilers/mlton/20210117-binary.nix | 2 +-
 pkgs/development/compilers/mlton/from-git-source.nix | 3 ++-
 pkgs/development/compilers/mlton/meta.nix            | 5 ++++-
 5 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/mlton/20130715.nix b/pkgs/development/compilers/mlton/20130715.nix
index 3dccdf218905..d6fc31337fbd 100644
--- a/pkgs/development/compilers/mlton/20130715.nix
+++ b/pkgs/development/compilers/mlton/20130715.nix
@@ -131,5 +131,5 @@ stdenv.mkDerivation rec {
     cp -r $(pwd)/install/${usr_prefix}/man $out
   '';
 
-  meta = import ./meta.nix;
+  meta = import ./meta.nix { inherit lib; };
 }
diff --git a/pkgs/development/compilers/mlton/20180207-binary.nix b/pkgs/development/compilers/mlton/20180207-binary.nix
index e348d88a318c..b60b5fa8f015 100644
--- a/pkgs/development/compilers/mlton/20180207-binary.nix
+++ b/pkgs/development/compilers/mlton/20180207-binary.nix
@@ -64,5 +64,5 @@ stdenv.mkDerivation rec {
       done
     '';
 
-  meta = import ./meta.nix;
+  meta = import ./meta.nix { inherit lib; };
 }
diff --git a/pkgs/development/compilers/mlton/20210117-binary.nix b/pkgs/development/compilers/mlton/20210117-binary.nix
index 9ed63cff6e3c..2e4f9d21a6c6 100644
--- a/pkgs/development/compilers/mlton/20210117-binary.nix
+++ b/pkgs/development/compilers/mlton/20210117-binary.nix
@@ -84,5 +84,5 @@ stdenv.mkDerivation rec {
       done
     '';
 
-  meta = import ./meta.nix;
+  meta = import ./meta.nix { inherit lib; };
 }
diff --git a/pkgs/development/compilers/mlton/from-git-source.nix b/pkgs/development/compilers/mlton/from-git-source.nix
index 922ff25c77a2..91735196c1c7 100644
--- a/pkgs/development/compilers/mlton/from-git-source.nix
+++ b/pkgs/development/compilers/mlton/from-git-source.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchgit,
   gmp,
   mltonBootstrap,
@@ -45,5 +46,5 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
-  meta = import ./meta.nix;
+  meta = import ./meta.nix { inherit lib; };
 }
diff --git a/pkgs/development/compilers/mlton/meta.nix b/pkgs/development/compilers/mlton/meta.nix
index 38a4439c9ff5..a967c741f819 100644
--- a/pkgs/development/compilers/mlton/meta.nix
+++ b/pkgs/development/compilers/mlton/meta.nix
@@ -1,3 +1,6 @@
+{
+  lib,
+}:
 {
   description = "Open-source, whole-program, optimizing Standard ML compiler";
   longDescription = ''
@@ -10,7 +13,7 @@
   '';
 
   homepage = "http://mlton.org/";
-  license = "bsd";
+  license = lib.licenses.smlnj;
   platforms = [
     "i686-linux"
     "x86_64-linux"
