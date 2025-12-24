From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udpspeeder: fix crash
Date: Wed, 24 Dec 2025 10:54:10 +0000
Message-ID: <473830.patch.131a2df3dca0@nixpkgs.nixlore.dev>
In-Reply-To: <473830@nixpkgs.nixlore.dev>
References: <473830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473830/commits/131a2df3dca037754c6a7c833c75a8a1641fdcdb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06a3aaa51cf280a73ab5dec7d791d2064a770db1)
---
 pkgs/by-name/ud/udpspeeder/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ud/udpspeeder/package.nix b/pkgs/by-name/ud/udpspeeder/package.nix
index c1be213d7195..1d1f08631254 100644
--- a/pkgs/by-name/ud/udpspeeder/package.nix
+++ b/pkgs/by-name/ud/udpspeeder/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
   versionCheckHook,
   nix-update-script,
 }:
@@ -18,15 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hrwkPSxY1DTEXt9vxDECDEJaoTDzBUS7rVI609uZwdU=";
   };
 
-  preBuild = ''
-    echo "const char *gitversion = \"${finalAttrs.version}\";" > git_version.h # From Makefile
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$PWD"
+  postPatch = ''
+    substituteInPlace makefile \
+      --replace-fail " -static " " " \
+      --replace-fail "\$(shell git rev-parse HEAD)" ${finalAttrs.version}
   '';
 
-  nativeBuildInputs = [
-    cmake
-  ];
-
   installPhase = ''
     runHook preInstall
 
