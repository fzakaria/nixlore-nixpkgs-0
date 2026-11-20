From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mariokart64recomp: fix building with llvm > 19
Date: Fri, 20 Nov 2026 22:46:54 +0000
Message-ID: <591050.patch.7b5f8221a852@nixpkgs.nixlore.dev>
In-Reply-To: <591050@nixpkgs.nixlore.dev>
References: <591050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591050/commits/7b5f8221a85267c0a9bdb4b813a123510ab221fd
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariokart64recomp/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mariokart64recomp/package.nix b/pkgs/by-name/ma/mariokart64recomp/package.nix
index 7108074847d1..7fcb2785a241 100644
--- a/pkgs/by-name/ma/mariokart64recomp/package.nix
+++ b/pkgs/by-name/ma/mariokart64recomp/package.nix
@@ -3,7 +3,7 @@
   mk64baserom ? null,
   requireFile,
   fetchFromGitHub,
-  llvmPackages_19,
+  llvmPackages,
   cmake,
   copyDesktopItems,
   installShellFiles,
@@ -17,6 +17,7 @@
   makeDesktopItem,
   n64recomp,
   directx-shader-compiler,
+  fmt_11,
   fetchpatch,
 }:
 
@@ -40,7 +41,7 @@ let
 
 in
 
-llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "mariokart64recomp";
   version = "0.9.2";
 
@@ -83,7 +84,7 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
     cmake
     copyDesktopItems
     installShellFiles
-    llvmPackages_19.lld
+    llvmPackages.lld
     makeWrapper
     ninja
     pkg-config
@@ -122,6 +123,15 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt \
       --replace-fail "\''${PROJECT_SOURCE_DIR}/lib/rt64/src/contrib/dxc/lib/x64" "${directx-shader-compiler}/lib/" \
       --replace-fail "\''${PROJECT_SOURCE_DIR}/lib/rt64/src/contrib/dxc/bin/x64/dxc-linux" "${directx-shader-compiler}/bin/dxc"
+
+    # Fix building with llvm 20
+    rm -r lib/N64ModernRuntime/N64Recomp/lib/fmt/*
+    ln -s ${fmt_11.src}/* lib/N64ModernRuntime/N64Recomp/lib/fmt/
+
+    # Fix llvm 21 rt64 error:
+    # error: variable 'empty_string' is uninitialized when passed as a const pointer argument here
+    substituteInPlace lib/rt64/src/contrib/imgui/imgui_widgets.cpp \
+      --replace-fail "IMSTB_TEXTEDIT_CHARTYPE empty_string;" "IMSTB_TEXTEDIT_CHARTYPE empty_string = 0;"
   '';
 
   # This is required or else nothing will build
