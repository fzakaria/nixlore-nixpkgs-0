From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6.qttools: pin LLVM 20
Date: Fri, 19 Sep 2025 04:57:52 +0000
Message-ID: <444219.patch.dc2e4ebdec4d@nixpkgs.nixlore.dev>
In-Reply-To: <444219@nixpkgs.nixlore.dev>
References: <444219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444219/commits/dc2e4ebdec4da496cff480eac05edf63ef00a853
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 6.9 doesn't support LLVM 21.
---
 .../development/libraries/qt-6/modules/qttools/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index fd68b6fd087e..48d36780fea6 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -6,16 +6,17 @@
   qtbase,
   qtdeclarative,
   cups,
-  llvmPackages,
+  llvmPackages_20,
   # clang-based c++ parser for qdoc and lupdate
   withClang ? false,
 }:
 
 qtModule {
   pname = "qttools";
+  # FIXME: update to LLVM 21 with Qt 6.10
   buildInputs = lib.optionals withClang [
-    llvmPackages.libclang
-    llvmPackages.llvm
+    llvmPackages_20.libclang
+    llvmPackages_20.llvm
   ];
   propagatedBuildInputs = [
     qtbase
