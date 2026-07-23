From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: 1.0.8 -> 1.1.1
Date: Thu, 23 Jul 2026 20:04:57 +0000
Message-ID: <545004.patch.c446f1dbc4f0@nixpkgs.nixlore.dev>
In-Reply-To: <545004@nixpkgs.nixlore.dev>
References: <545004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545004/commits/c446f1dbc4f0d0f38dcc9c2e6bd19abe27ea09c2
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index 5408a9c89ff4..fb982f4fdd54 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -1,33 +1,42 @@
 {
-  lib,
   fetchFromGitHub,
-  stdenv,
+  lib,
+  minizip,
+  nix-update-script,
   openssl,
   pkg-config,
-  nix-update-script,
+  stdenv,
   versionCheckHook,
+  zlib,
 }:
 let
   platformName = if stdenv.hostPlatform.isLinux then "linux" else "macos";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsign";
-  version = "1.0.8";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "zhlynn";
     repo = "zsign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zyywaE87HcGZ5QV6tFsCn9j+mAD1/ENVxZ22E/ItlSA=";
+    hash = "sha256-PU/LhtTkRZobb4Chdms8/FBjPyHve4EZ7W5iHaWKwm8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    minizip
+    openssl
+    zlib
+  ];
 
   makeFlags = [
     "BINDIR=bin/"
+    "SYSTEM_MINIZIP=1"
     "CXX=${stdenv.cc.targetPrefix}c++"
     "VERSION=${finalAttrs.version}"
   ];
