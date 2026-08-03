From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: 1.22.0 -> 1.24.1
Date: Mon, 03 Aug 2026 06:24:38 +0000
Message-ID: <548694.patch.4cf79e4efbc2@nixpkgs.nixlore.dev>
In-Reply-To: <548694@nixpkgs.nixlore.dev>
References: <548694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548694/commits/4cf79e4efbc2a9407a946b78307cdf4f2116f149
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From 1.23.0 the repo adds in a separate GUI Go module. Added
`subPackages` to only build root CLI package.
Added `changelog` to `meta` attrs
---
 pkgs/by-name/mk/mkbrr/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
index cdf3e4c080ad..29c25e36fbad 100644
--- a/pkgs/by-name/mk/mkbrr/package.nix
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -7,16 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "mkbrr";
-  version = "1.22.0";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "mkbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M4lulMYb6jomS2sZ4E5nA6rP1KmuGiMjQEyuXqyl2vQ=";
+    hash = "sha256-O2zN/qdsIQqT+NieOW/XEKlVqPpacQwCbEQK1EYgSfE=";
   };
 
-  vendorHash = "sha256-BNswyeGBhm0CY6D9HcJHTDKIGCJ5QotiwRnr22HltMo=";
+  vendorHash = "sha256-Ow8dQKBmFZj8QsAVqjLrYndklOrwcKOfhtZBdhyjXQs=";
+
+  # From v1.23.0, a separate Go module (GUI) was introduced into the repo. Build only the cli tool.
+  subPackages = [ "." ];
 
   ldflags = [
     "-s"
@@ -38,6 +41,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool to create, modify and inspect torrent files";
     homepage = "https://github.com/autobrr/mkbrr";
+    changelog = "https://github.com/autobrr/mkbrr/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ ambroisie ];
     mainProgram = "mkbrr";
