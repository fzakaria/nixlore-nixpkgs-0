From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmatroska: 1.7.1 -> 1.7.2
Date: Sun, 06 Sep 2026 04:42:11 +0000
Message-ID: <560418.patch.285bce17fd6d@nixpkgs.nixlore.dev>
In-Reply-To: <560418@nixpkgs.nixlore.dev>
References: <560418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560418/commits/285bce17fd6df53f563f3e65562baf960c6ff03b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Matroska-Org/libmatroska/blob/release-1.7.2/NEWS.md
diff: https://github.com/Matroska-Org/libmatroska/compare/release-1.7.1...release-1.7.2
---
 pkgs/by-name/li/libmatroska/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index e37c23943ba0..1b0ed59c6c7b 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -2,19 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   libebml,
   nix-update-script,
   pkg-config,
   testers,
   validatePkgConfig,
-  libmatroska,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmatroska";
-  version = "1.7.1";
+  version = "1.7.2";
 
   outputs = [
     "dev"
@@ -25,17 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Matroska-Org";
     repo = "libmatroska";
     rev = "release-${finalAttrs.version}";
-    hash = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
+    hash = "sha256-FedoJxUsRgKQn41PZGBaeF0O29PVQEOK20LsNMK3xHo=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "libmatroska-fix-cmake-4.patch";
-      url = "https://github.com/Matroska-Org/libmatroska/commit/dc80e194e93e6f0e25c8ad3e015d83aca2a99e10.patch";
-      hash = "sha256-2dKRJ6z5rOrLJ5agvXQ6k8TPi5rTMA3H1wCO2F5tBbc=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -47,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=YES" ];
 
   passthru = {
-    tests.pkg-config = testers.hasPkgConfigModules { package = libmatroska; };
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
