From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] python313Packages.shiboken2: unpin LLVM
Date: Mon, 18 Aug 2025 05:48:23 +0000
Message-ID: <434642.patch.86e39d17dba7@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/86e39d17dba7ba049f8509e2d374288386cc94ec
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken2/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                    | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index bfe0d2f8d4e2..46850f4f80c0 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -6,7 +6,7 @@
   cmake,
   qt5,
   libxcrypt,
-  llvmPackages_15,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation {
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     cd sources/shiboken2
   '';
 
-  CLANG_INSTALL_DIR = llvmPackages_15.libclang.out;
+  CLANG_INSTALL_DIR = llvmPackages.libclang.out;
 
   nativeBuildInputs = [
     cmake
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    llvmPackages_15.libclang
+    llvmPackages.libclang
     python.pkgs.setuptools
     qt5.qtbase
     qt5.qtxmlpatterns
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..03e6c8bdc103 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16496,7 +16496,7 @@ self: super: with self; {
   shellingham = callPackage ../development/python-modules/shellingham { };
 
   shiboken2 = toPythonModule (
-    callPackage ../development/python-modules/shiboken2 { inherit (pkgs) cmake llvmPackages_15 qt5; }
+    callPackage ../development/python-modules/shiboken2 { inherit (pkgs) cmake llvmPackages qt5; }
   );
 
   shiboken6 = toPythonModule (
