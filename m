From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qiv: modernize
Date: Sat, 04 Oct 2025 01:21:48 +0000
Message-ID: <448395.patch.d6c87a552c8b@nixpkgs.nixlore.dev>
In-Reply-To: <448395@nixpkgs.nixlore.dev>
References: <448395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448395/commits/d6c87a552c8be3e0a967e2ef51576bcc5fb93124
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qiv/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/graphics/qiv/default.nix b/pkgs/applications/graphics/qiv/default.nix
index 2f0d4d99d131..03615b74947d 100644
--- a/pkgs/applications/graphics/qiv/default.nix
+++ b/pkgs/applications/graphics/qiv/default.nix
@@ -9,7 +9,7 @@
   libexif,
 }:
 
-stdenv.mkDerivation (rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qiv";
   version = "3.0.2";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (rec {
     domain = "codeberg.org";
     owner = "ciberandy";
     repo = "qiv";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-U++ZyJ0cVa5x/1Me7Em1W33jAYe3Q/TfMZgPj71ZaFA=";
   };
 
@@ -30,16 +30,17 @@ stdenv.mkDerivation (rec {
   ];
 
   preBuild = ''
-    substituteInPlace Makefile --replace /usr/local "$out"
-    substituteInPlace Makefile --replace /man/ /share/man/
-    substituteInPlace Makefile --replace /share/share/ /share/
+    substituteInPlace Makefile \
+      --replace-fail /usr/local "$out" \
+      --replace-fail /man/ /share/man/ \
+      --replace-fail /share/share/ /share/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Quick image viewer";
     homepage = "http://spiegl.de/qiv/";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
     mainProgram = "qiv";
   };
 })
