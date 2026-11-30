From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfreeaptx: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:55:34 +0000
Message-ID: <595717.patch.811ae97429a0@nixpkgs.nixlore.dev>
In-Reply-To: <595717@nixpkgs.nixlore.dev>
References: <595717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595717/commits/811ae97429a059d050b16e8d33291d75efe8663b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libfreeaptx/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libfreeaptx/package.nix b/pkgs/by-name/li/libfreeaptx/package.nix
index e1edbbe93595..c16efff05a47 100644
--- a/pkgs/by-name/li/libfreeaptx/package.nix
+++ b/pkgs/by-name/li/libfreeaptx/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -11,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "regularhunter";
     repo = "libfreeaptx";
-    rev = finalAttrs.version;
-    sha256 = "sha256-ntbF0jz/ilOk45xMQxx00WJtJq4Wb7VyKE0eKvghYnY=";
+    tag = finalAttrs.version;
+    hash = "sha256-ntbF0jz/ilOk45xMQxx00WJtJq4Wb7VyKE0eKvghYnY=";
   };
 
   outputs = [
@@ -22,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace Makefile \
-      --replace '-soname' '-install_name' \
-      --replace 'lib$(NAME).so' 'lib$(NAME).dylib'
+      --replace-fail '-soname' '-install_name' \
+      --replace-fail 'lib$(NAME).so' 'lib$(NAME).dylib'
   '';
 
   makeFlags = [
@@ -36,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -change libfreeaptx.dylib.0 $out/lib/libfreeaptx.dylib.0 $out/bin/freeaptxdec
     install_name_tool -change libfreeaptx.dylib.0 $out/lib/libfreeaptx.dylib.0 $out/bin/freeaptxenc
@@ -43,11 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
     install_name_tool -id $out/lib/libfreeaptx.dylib.0 $out/lib/libfreeaptx.dylib.0
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Free Implementation of Audio Processing Technology codec (aptX)";
     license = lib.licenses.lgpl21Plus;
     homepage = "https://github.com/regularhunter/libfreeaptx";
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    pkgConfigModules = [ "libfreeaptx" ];
   };
 })
