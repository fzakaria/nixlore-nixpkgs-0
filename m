From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] helvetica-neue-lt-std: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:31 +0000
Message-ID: <495715.patch.889796f81478@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/889796f81478af796ba169d219d79e553bea4f17
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helvetica-neue-lt-std/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/helvetica-neue-lt-std/package.nix b/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
index 8a8d8a083523..c1b6fb5684b2 100644
--- a/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
+++ b/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,12 +15,11 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-ytoTTrnwN1lMw/gTxS4DRAq+tV5WzB2xHP4vVxLZ1ZI=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -Dm644 'Helvetica Neue LT Std'/*.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
+  # AppleDouble metadata files named ._*.otf would be installed as fonts
+  preInstall = ''
+    rm -r __MACOSX
   '';
 
   meta = {
