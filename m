From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gimagereader: unstable-2025-06-04 -> 3.4.3, use podofo 1.x
Date: Thu, 27 Aug 2026 18:54:28 +0000
Message-ID: <557125.patch.7c72f585a09c@nixpkgs.nixlore.dev>
In-Reply-To: <557125@nixpkgs.nixlore.dev>
References: <557125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557125/commits/7c72f585a09c25e46f7e4d128053a1fc339e5cd8
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimagereader/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index a30409b1e380..b46a969bf01f 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libuuid,
   sane-backends,
-  podofo0,
+  podofo,
   libjpeg,
   djvulibre,
   libxmlxx3,
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gimagereader";
-  version = "5aff249fdc119caa1464af9405259799b4f69d8b";
+  version = "3.4.3";
 
   src = fetchFromGitHub {
     owner = "manisandro";
     repo = "gImageReader";
-    rev = "${finalAttrs.version}";
-    sha256 = "sha256-xS63iGY1yf0NEnGuss0sme1vSYd2L3sOUd/g8yyPn1k=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-sNAQfTJYL5um65UmCyzIH/0qkF3lF7CnrVQ+dLfYf2Q=";
   };
 
   nativeBuildInputs = [
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     libuuid
     sane-backends
-    podofo0
+    podofo
     libjpeg
     djvulibre
     tesseract
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple Gtk/Qt front-end to tesseract-ocr";
     mainProgram = if withQt6 then "gImageReader-qt6" else "gImageReader";
     homepage = "https://github.com/manisandro/gImageReader";
-    changelog = "https://github.com/manisandro/gImageReader/blob/${finalAttrs.version}/NEWS";
+    changelog = "https://github.com/manisandro/gImageReader/blob/v${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ teto ];
     platforms = lib.platforms.linux;
