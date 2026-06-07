From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: 7.10.7 -> 8.0.1
Date: Sun, 07 Jun 2026 22:15:29 +0000
Message-ID: <529281.patch.5fd29840fd5f@nixpkgs.nixlore.dev>
In-Reply-To: <529281@nixpkgs.nixlore.dev>
References: <529281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529281/commits/5fd29840fd5f4b9975e8f8885b32a7ddbeae3544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jtv/libpqxx/compare/7.10.7...8.0.1

Changelog: https://github.com/jtv/libpqxx/releases/tag/8.0.0
           https://github.com/jtv/libpqxx/releases/tag/8.0.1
---
 pkgs/by-name/li/libpqxx/package.nix | 40 ++++++++++++++---------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 7d35abc29f8c..e6935fa6bbe5 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -1,26 +1,23 @@
 {
   lib,
   stdenv,
-  gcc14Stdenv,
+  cmake,
   fetchFromGitHub,
   libpq,
   python3,
   postgresql,
   postgresqlTestHook,
-  autoreconfHook,
 }:
 
-# Work around issue reported in https://github.com/NixOS/nixpkgs/issues/476278.
-# Should be solved when libpqxx 8.x is released.
-gcc14Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libpqxx";
-  version = "7.10.7";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "jtv";
     repo = "libpqxx";
-    rev = finalAttrs.version;
-    hash = "sha256-A33Z6xSIReYHHS3KerBSDTuo59tixduxXVEMfa/2I7A=";
+    tag = finalAttrs.version;
+    hash = "sha256-b7NgMzqu0VkAFZPmaeE0eOmsedL76MvFtWKlmD8UfAo=";
   };
 
   outputs = [
@@ -29,8 +26,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    # Needed because Makefile.am is patched to disable the tools/lint test.
-    autoreconfHook
+    cmake
     python3
   ];
 
@@ -44,22 +40,26 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Disable linting step for tests, it tries to install packages with pip.
-    substituteInPlace Makefile.am \
-      --replace-fail "TESTS = tools/lint" ""
-
-    patchShebangs ./tools/splitconfig.py
-    # Needed for autoreconfHook
-    patchShebangs tools/*.py
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail '"\''${prefix}/''${CMAKE_INSTALL_INCLUDEDIR}' '"''${CMAKE_INSTALL_FULL_INCLUDEDIR}' \
+      --replace-fail '"\''${prefix}/''${CMAKE_INSTALL_LIBDIR}' '"''${CMAKE_INSTALL_FULL_LIBDIR}'
   '';
 
-  configureFlags = [
-    "--disable-documentation"
-    "--enable-shared"
+  cmakeFlags = [
+    "-DBUILD_DOC=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
   ];
 
   doCheck = lib.meta.availableOn stdenv.hostPlatform postgresqlTestHook;
 
+  checkPhase = ''
+    runHook preCheck
+
+    test/runner
+
+    runHook postCheck
+  '';
+
   enableParallelBuilding = true;
 
   __structuredAttrs = true;
