From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.pypdfium2: switch to source based pdfium
Date: Mon, 27 Apr 2026 04:31:49 +0000
Message-ID: <513864.patch.660d62f38b52@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/660d62f38b52a6ec1e84399787374d1f12bb7b2e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 pkgs/by-name/pd/pdfium-binaries/package.nix    |  4 ----
 .../python-modules/pypdfium2/default.nix       | 18 ++++++------------
 2 files changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
index a605af9f7c2e..81400f4f8956 100644
--- a/pkgs/by-name/pd/pdfium-binaries/package.nix
+++ b/pkgs/by-name/pd/pdfium-binaries/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  python3Packages,
   withV8 ? false,
 }:
 
@@ -49,9 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = ./update.sh;
-    tests = {
-      inherit (python3Packages) pypdfium2;
-    };
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 09795d6263ba..bff3ed14a091 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   gitUpdater,
   setuptools-scm,
-  pdfium-binaries,
+  pdfium,
   numpy,
   pillow,
   pytestCheckHook,
@@ -56,20 +56,14 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    pdfium-binaries
+    pdfium
   ];
 
-  preBuild = ''
-    getVersion() {
-      cat ${pdfium-binaries}/VERSION | grep $1 | sed 's/.*=//'
-    }
-    export GIVEN_FULLVER="$(getVersion MAJOR).$(getVersion MINOR).$(getVersion BUILD).$(getVersion PATCH)"
-  '';
-
   env = {
-    PDFIUM_PLATFORM = "system-search:${pdfium-binaries.version}";
-    PDFIUM_HEADERS = "${pdfium-binaries}/include";
-    PDFIUM_BINARY = "${pdfium-binaries}/lib/libpdfium${stdenv.targetPlatform.extensions.sharedLibrary}";
+    GIVEN_FULLVER = pdfium.fullVersion;
+    PDFIUM_PLATFORM = "system-search:${pdfium.version}";
+    PDFIUM_HEADERS = "${lib.getDev pdfium}/include/public";
+    PDFIUM_BINARY = "${lib.getLib pdfium}/lib/libpdfium${stdenv.targetPlatform.extensions.sharedLibrary}";
     CPP = "${stdenv.cc.targetPrefix}cpp";
   };
 
