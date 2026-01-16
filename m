From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subunit: 1.4.2 -> 1.4.5
Date: Fri, 16 Jan 2026 14:16:13 +0000
Message-ID: <480710.patch.1348b6070288@nixpkgs.nixlore.dev>
In-Reply-To: <480710@nixpkgs.nixlore.dev>
References: <480710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480710/commits/1348b607028883bf3f3939798e2777bbf3928af7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a819a30eb28977611867a56e355171d3eb72af45)
---
 pkgs/by-name/su/subunit/package.nix           | 25 ++++++++++++-------
 .../python-modules/subunit/default.nix        |  4 +--
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/su/subunit/package.nix b/pkgs/by-name/su/subunit/package.nix
index 3342e4d58b46..98095c1720a7 100644
--- a/pkgs/by-name/su/subunit/package.nix
+++ b/pkgs/by-name/su/subunit/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  nix-update-script,
+  autoreconfHook,
   pkg-config,
   check,
   cppunit,
@@ -13,14 +15,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "subunit";
-  version = "1.4.2";
+  version = "1.4.5";
 
-  src = fetchurl {
-    url = "https://launchpad.net/subunit/trunk/${finalAttrs.version}/+download/subunit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hlOOv6kIC97w7ICVsuXeWrsUbVu3tCSzEVKUHXYG2dI=";
+  src = fetchFromGitHub {
+    owner = "testing-cabal";
+    repo = "subunit";
+    tag = finalAttrs.version;
+    hash = "sha256-yM5mlYV7KyPRzPhnbDYBFLn4uiwxFFEotX2r6KcKAwA=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     pkg-config
     perl
     python3Packages.wrapPython
@@ -38,13 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  postFixup = "wrapPythonPrograms";
+  passthru.updateScript = nix-update-script;
 
   meta = {
     description = "Streaming protocol for test results";
-    mainProgram = "subunit-diff";
-    homepage = "https://launchpad.net/subunit";
-    license = lib.licenses.asl20;
+    homepage = "https://github.com/testing-cabal/subunit";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+    ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ azey7f ];
   };
diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index d1dec1faaa66..d255cf862fbb 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -8,9 +8,9 @@
   pythonOlder,
 
   # python dependencies
-  extras,
   fixtures,
   hypothesis,
+  iso8601,
   pytestCheckHook,
   setuptools,
   testscenarios,
@@ -39,7 +39,7 @@ buildPythonPackage {
   ];
 
   propagatedBuildInputs = [
-    extras
+    iso8601
     testtools
   ];
 
