From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] starfox64recomp: fix building with llvm > 19
Date: Fri, 20 Nov 2026 22:46:53 +0000
Message-ID: <591050.patch.597cd6938949@nixpkgs.nixlore.dev>
In-Reply-To: <591050@nixpkgs.nixlore.dev>
References: <591050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591050/commits/597cd6938949b6761def373cff5696e09a92c043
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starfox64recomp/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
index 6143d02c3a8b..4060f81b3092 100644
--- a/pkgs/by-name/st/starfox64recomp/package.nix
+++ b/pkgs/by-name/st/starfox64recomp/package.nix
@@ -4,7 +4,7 @@
   requireFile,
   fetchurl,
   fetchFromGitHub,
-  llvmPackages_19,
+  llvmPackages,
   cmake,
   copyDesktopItems,
   installShellFiles,
@@ -20,6 +20,7 @@
   n64recomp,
   sm64tools,
   directx-shader-compiler,
+  fmt_11,
   fetchpatch,
 }:
 
@@ -49,7 +50,7 @@ let
 
 in
 
-llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "starfox64recomp";
   version = "1.0.3";
 
@@ -87,7 +88,7 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
     cmake
     copyDesktopItems
     installShellFiles
-    llvmPackages_19.lld
+    llvmPackages.lld
     makeWrapper
     ninja
     pkg-config
@@ -131,6 +132,15 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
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
