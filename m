From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] llvmPackages.{llvm,tblgen}: allow binary blobs in test inputs
Date: Wed, 02 Dec 2026 11:33:45 +0000
Message-ID: <596565.patch.2462491fab04@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/2462491fab0488ca28ed9a49ff0effad354b69e3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113345.X2w_yqbgmtAkWH80rznORr_d_UegVb2ac_IDKYwxH8w@z>

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 5 +++++
 pkgs/development/compilers/llvm/common/tblgen.nix       | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 9328b051301e..f5f9e29ca117 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -122,6 +122,11 @@ stdenv.mkDerivation (
 
     sourceRoot = "${finalAttrs.src.name}/llvm";
 
+    allowBinaryBlobPaths = [
+      "test/*/Inputs"
+      "unittests/*/Inputs"
+    ];
+
     outputs = [
       "out"
       "lib"
diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 3f35595491f1..e78764c92106 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -79,6 +79,11 @@ let
 
     __structuredAttrs = true;
 
+    allowBinaryBlobPaths = [
+      "test/*/Inputs"
+      "unittests/*/Inputs"
+    ];
+
     postPatch = ''
       (
         cd ../clang
