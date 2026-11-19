From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-cpp: 3.1.0 -> 3.1.1
Date: Thu, 19 Nov 2026 16:35:02 +0000
Message-ID: <590517.patch.8719ff9df63c@nixpkgs.nixlore.dev>
In-Reply-To: <590517@nixpkgs.nixlore.dev>
References: <590517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590517/commits/8719ff9df63cde6e154f36d9965e70366358fa4a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-cpp/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index 3efcfea94f99..552c11af9b14 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  testers,
   gitUpdater,
+  makeFontsConf,
+  testers,
   boost,
   cmake,
   coreutils,
@@ -13,18 +14,19 @@
   lomiri,
   properties-cpp,
   pkg-config,
+  writableTmpDirAsHomeHook,
   withDocumentation ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "process-cpp";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lib-cpp/process-cpp";
     rev = finalAttrs.version;
-    hash = "sha256-hS9V1SLO1eaIFz6ppF87c0kXHHQq6ZPOxfr00XuvWhQ=";
+    hash = "sha256-WVC3kc4ueXjt7ppiobGg9hi4DxgPDGoJ1x4JlHhrysA=";
   };
 
   outputs = [
@@ -41,10 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'includedir=''${exec_prefix}' 'includedir=''${prefix}'
 
     substituteInPlace tests/posix_process_test.cpp \
-      --replace-fail '/usr/bin/sleep' '${lib.getExe' coreutils "sleep"}' \
-      --replace-fail '/usr/bin/env' '${lib.getExe' coreutils "env"}'
+      --replace-fail '/usr/bin/sleep' '${lib.getExe' coreutils "sleep"}'
   '';
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -54,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withDocumentation [
     doxygen
     graphviz
+    writableTmpDirAsHomeHook # silencing fontconfig warnings
   ];
 
   buildInputs = [
@@ -65,14 +68,22 @@ stdenv.mkDerivation (finalAttrs: {
   checkInputs = [ gtest ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "PROCESS_CPP_ENABLE_DOC_GENERATION" withDocumentation)
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
+  env = lib.optionalAttrs withDocumentation {
+    # silence fontconfig warnings
+    FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  };
+
   passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+      version = "${lib.versions.major finalAttrs.version}.0.0";
+    };
     updateScript = gitUpdater { };
   };
 
