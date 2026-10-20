From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etlegacy-unwrapped: 2.86.1 -> 2.86.2, unbreak build
Date: Tue, 20 Oct 2026 08:27:57 +0000
Message-ID: <576286.patch.794425db00f9@nixpkgs.nixlore.dev>
In-Reply-To: <576286@nixpkgs.nixlore.dev>
References: <576286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576286/commits/794425db00f9b03b956b24ff88fb8aabc9dda554
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-assets/package.nix   |  2 +-
 .../by-name/et/etlegacy-unwrapped/package.nix | 23 ++++++++-----------
 pkgs/by-name/et/etlegacy/package.nix          |  2 +-
 3 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-assets/package.nix b/pkgs/by-name/et/etlegacy-assets/package.nix
index 0b9ad1dec48e..4a9aa856cc6b 100644
--- a/pkgs/by-name/et/etlegacy-assets/package.nix
+++ b/pkgs/by-name/et/etlegacy-assets/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "etlegacy-assets";
-  version = "2.86.1";
+  version = "2.86.2";
 
   srcs =
     let
diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index f0c65ebc42fb..cfc1a655db06 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  writeScriptBin,
   fetchFromGitHub,
   cjson,
   cmake,
@@ -22,12 +21,6 @@
   versionCheckHook,
 }:
 let
-  version = "2.86.1";
-  fakeGit = writeScriptBin "git" ''
-    if [ "$1" = "describe" ]; then
-      echo "${version}"
-    fi
-  '';
   binarySuffix =
     if stdenv.hostPlatform.isx86_64 then
       "x86_64"
@@ -38,9 +31,9 @@ let
     else
       throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "etlegacy-unwrapped";
-  inherit version;
+  version = "2.86.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,15 +41,19 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "etlegacy";
     repo = "etlegacy";
-    tag = "v${version}";
-    hash = "sha256-5jFThKkyaUl8+1Z5sUZ6MdEpfyWQ5hLzjl5SDnjeyB4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4EvO73Ob+viDAkmXmnuaGJBCSzTD3xrPZae3fA4oxfo=";
   };
 
   nativeBuildInputs = [
     cmake
-    fakeGit
   ];
 
+  env = {
+    CI_ETL_TAG = finalAttrs.version;
+    CI_ETL_DESCRIBE = finalAttrs.version;
+  };
+
   buildInputs = [
     cjson
     curl
@@ -126,4 +123,4 @@ stdenv.mkDerivation {
     mainProgram = "etl." + binarySuffix;
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index 1098a73a9995..4902ce91b526 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -20,7 +20,7 @@ let
 in
 symlinkJoin {
   pname = "etlegacy";
-  version = "2.86.1";
+  version = "2.86.2";
 
   paths = [
     etlegacy-assets
