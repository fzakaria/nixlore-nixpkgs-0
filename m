From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] fribidi: allow Windows builds
Date: Sat, 03 Jan 2026 16:07:46 +0000
Message-ID: <476638.patch.cc47aad31779@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/cc47aad3177913dc11dbfcea30fdb95da0c5de50
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships mingw-w64-fribidi, so allow Windows/MinGW evaluation and build.

Gate tests to only run when the build platform can execute the host platform.

Reference: MSYS2 mingw-w64-fribidi packaging.
---
 pkgs/by-name/fr/fribidi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index f8fd5f3171c9..7f5d32106f33 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -42,7 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  doCheck = true;
+  # Cross builds cannot execute target binaries.
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   nativeCheckInputs = [ python3 ];
 
   passthru.tests = {
@@ -56,7 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GNU implementation of the Unicode Bidirectional Algorithm (bidi)";
     mainProgram = "fribidi";
     license = lib.licenses.lgpl21;
-    platforms = lib.platforms.unix;
+    # MSYS2 ships fribidi for MinGW; allow Windows so pkgsCross.mingwW64 can evaluate it.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     pkgConfigModules = [ "fribidi" ];
   };
 })
