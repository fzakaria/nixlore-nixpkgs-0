From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispc: enable strictDeps
Date: Fri, 04 Dec 2026 08:31:23 +0000
Message-ID: <597414.patch.585e12b0c91d@nixpkgs.nixlore.dev>
In-Reply-To: <597414@nixpkgs.nixlore.dev>
References: <597414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597414/commits/585e12b0c91d2f93bf47c0412301197bffc7d1d1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index bce39635535d..b60650b09eff 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tomhhT1pxpEkoO1om7OcnxuqQIYIySqinCxnfth3Rh4";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     which
@@ -40,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     python3
     llvmPackages.libllvm.dev
-    onetbb
   ];
 
   buildInputs = with llvmPackages; [
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libclang
     openmp
     ncurses
+    onetbb
   ];
 
   postPatch =
