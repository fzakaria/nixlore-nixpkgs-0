From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.pdfrx: support 2.2.9
Date: Sun, 16 Nov 2025 03:25:56 +0000
Message-ID: <462125.patch.a09d6863bf48@nixpkgs.nixlore.dev>
In-Reply-To: <462125@nixpkgs.nixlore.dev>
References: <462125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462125/commits/a09d6863bf48817da0d1b1b0be51be38c5948032
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/pdfrx/default.nix     | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix b/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
index bf8d5b92a7d1..9de8f332afdd 100644
--- a/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/pdfrx/default.nix
@@ -1,25 +1,25 @@
 {
+  lib,
   stdenv,
   pdfium-binaries,
 }:
 
 { version, src, ... }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pdfrx";
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = ''
+  postPatch = lib.optionalString (lib.versionOlder version "2.2.9") ''
     substituteInPlace linux/CMakeLists.txt \
-        --replace-fail "\''${PDFIUM_DIR}/\''${PDFIUM_RELEASE}" "${pdfium-binaries}"
+      --replace-fail "\''${PDFIUM_DIR}/\''${PDFIUM_RELEASE}" "${pdfium-binaries}"
   '';
 
   installPhase = ''
     runHook preInstall
 
-    mkdir $out
-    cp -a ./* $out/
+    cp --recursive . $out
 
     runHook postInstall
   '';
