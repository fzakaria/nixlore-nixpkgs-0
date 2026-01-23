From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: 1.10.0 -> 1.11.0
Date: Fri, 23 Jan 2026 08:41:49 +0000
Message-ID: <482966.patch.f38d3f9861c4@nixpkgs.nixlore.dev>
In-Reply-To: <482966@nixpkgs.nixlore.dev>
References: <482966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482966/commits/f38d3f9861c4d531b2fde754763e67787f31769a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8ec0ebb0c984f13cf7cbc83b6079832a1b86cf9)
---
 pkgs/by-name/li/linyaps/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 252c6725db7a..846a4177bd5d 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   lib,
   stdenv,
   cmake,
@@ -10,10 +9,11 @@
   linyaps-box,
   cli11,
   curl,
+  elfutils,
   gpgme,
   gtest,
   libarchive,
-  libelf,
+  libcap,
   libsodium,
   libsysprof-capture,
   nlohmann_json,
@@ -24,7 +24,6 @@
   uncrustify,
   xz,
   yaml-cpp,
-  replaceVars,
   bash,
   binutils,
   coreutils,
@@ -39,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-C5rP6r3V+hxTjM+kmXjS4MnuL6P5wxSVP9nNmlQbcB8=";
+    hash = "sha256-qPHDAwEQVnHLWGioEfgz11ZWhlEBJynap3a0hgfL050=";
   };
 
   patches = [
@@ -53,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    substituteInPlace apps/ll-cli/src/main.cpp \
+      --replace-fail "ociRuntimeCLI, { BINDIR }" "ociRuntimeCLI, { \"${lib.getBin linyaps-box}/bin\" }"
+
     substituteInPlace apps/ll-init/CMakeLists.txt \
       --replace-fail "target_link_options(\''${LL_INIT_TARGET} PRIVATE -static -static-libgcc" \
                      "target_link_options(\''${LL_INIT_TARGET} PRIVATE -static -static-libgcc -L${stdenv.cc.libc.static}/lib"
@@ -68,10 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cli11
     curl
+    elfutils
     gpgme
     gtest
     libarchive
-    libelf
+    libcap
     libsodium
     libsysprof-capture
     nlohmann_json
@@ -92,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.wrapQtAppsNoGuiHook
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" true)
+  ];
+
   postInstall = ''
     # move to the right location for systemd.packages option
     # https://github.com/NixOS/nixpkgs/blob/85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054/nixos/modules/system/boot/systemd.nix#L605
