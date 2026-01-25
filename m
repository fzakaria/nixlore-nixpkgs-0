From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlterm: fix darwin build
Date: Sun, 25 Jan 2026 15:13:45 +0000
Message-ID: <483664.patch.d835b5640c8d@nixpkgs.nixlore.dev>
In-Reply-To: <483664@nixpkgs.nixlore.dev>
References: <483664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483664/commits/d835b5640c8de72c331f452b785d0db571b4872e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlterm/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index f8418346496a..9aadc0117a08 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   autoconf,
   makeDesktopItem,
@@ -110,6 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-YogapVTmW4HAyVgvhR4ZvW4Q6v0kGiW11CCxN6SpPCY=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/arakiken/mlterm/commit/819366f9c3c015d1be501d626ca954ce3ce38a60.patch";
+      hash = "sha256-xI0CzXN3gfXZXrL1/tFgQDtpY5hnzGLPruidOuMrbPQ=";
+      excludes = [
+        "ChangeLog"
+      ];
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     autoconf
@@ -163,10 +174,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     NIX_CFLAGS_COMPILE =
-      (lib.optionalString stdenv.cc.isClang "-Wno-error=int-conversion -Wno-error=incompatible-function-pointer-types ")
       # GCC15 defaults to C23 which is stricter about prototypes
       # There are upstream fixes, but they are not in 3.9.4 release
-      + (lib.optionalString stdenv.cc.isGNU " -std=c17 ");
+      lib.optionalString stdenv.cc.isGNU " -std=c17 ";
   };
 
   configureFlags = [
@@ -231,7 +241,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     mainProgram = desktopBinary;
-    # https://github.com/arakiken/mlterm/issues/157
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
