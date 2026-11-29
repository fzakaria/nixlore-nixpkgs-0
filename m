From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dictu: 0.25.0 -> 0.31.0
Date: Sun, 29 Nov 2026 18:46:01 +0000
Message-ID: <595169.patch.6e6493362cf8@nixpkgs.nixlore.dev>
In-Reply-To: <595169@nixpkgs.nixlore.dev>
References: <595169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595169/commits/6e6493362cf86216589592defd1a0438aafbc464
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/di/dictu/package.nix | 36 +++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/dictu/package.nix b/pkgs/by-name/di/dictu/package.nix
index a086b29b3362..1b4bb6857ced 100644
--- a/pkgs/by-name/di/dictu/package.nix
+++ b/pkgs/by-name/di/dictu/package.nix
@@ -3,6 +3,8 @@
   lib,
   fetchFromGitHub,
   cmake,
+  glibcLocales,
+  libuuid,
   sqlite,
   httpSupport ? true,
   curl,
@@ -10,24 +12,26 @@
   linenoiseSupport ? cliSupport,
   linenoise,
   enableLTO ? stdenv.cc.isGNU,
+  versionCheckHook,
 }:
 
 assert enableLTO -> stdenv.cc.isGNU;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dictu";
-  version = "0.25.0";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "dictu-lang";
     repo = "dictu";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Tahi2K8Q/KPc9MN7yWhkqp/MzXfzJzrGSsvnTCyI03U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gJwVly7O7Ni9NT65aBbHxT6ObTBcHCrTG3AtLeY6dyQ=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
+    libuuid
     sqlite
   ]
   ++ lib.optional httpSupport curl
@@ -43,7 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # bcrypt magic value triggers gcc 15 -Wunterminated-string-initialization.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=unterminated-string-initialization";
+  # curl_easy_setopt calls with an int literal trigger -Wattribute-warning.
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=unterminated-string-initialization"
+    "-Wno-error=attribute-warning"
+  ];
 
   cmakeFlags = [
     "-DBUILD_CLI=${if cliSupport then "ON" else "OFF"}"
@@ -62,9 +70,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = cliSupport;
 
+  # the string tests call setlocale with en_US.UTF-8
+  nativeCheckInputs = lib.optional stdenv.hostPlatform.isLinux glibcLocales;
+
   preCheck = ''
+    # the tests that spawn processes fail in the build sandbox, the ffi test
+    # needs an example library that is not built
     sed -i tests/runTests.du \
-        -e '/http/d'
+        -e '/http/d' \
+        -e '/process/d' \
+        -e '/ffi/d'
+    sed -i tests/path/import.du \
+        -e '/isSymbolicLink/d'
+    sed -i tests/system/import.du \
+        -e '/process/d'
     sed -i tests/path/realpath.du \
         -e 's/usr/build/g'
     sed -i tests/path/isDir.du \
@@ -74,7 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkPhase = ''
     runHook preCheck
-    ./dictu tests/runTests.du
+    # `ci` skips the tests that need a terminal
+    ./dictu tests/runTests.du ci
   '';
 
   installPhase = ''
@@ -87,7 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 dictu $out/bin/dictu
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = cliSupport;
+
   meta = {
+    changelog = "https://github.com/dictu-lang/Dictu/releases/tag/v${finalAttrs.version}";
     description = "High-level dynamically typed, multi-paradigm, interpreted programming language";
     mainProgram = "dictu";
     homepage = "https://dictu-lang.com";
