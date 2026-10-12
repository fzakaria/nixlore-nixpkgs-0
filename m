From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] freenukum: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:13 +0000
Message-ID: <573090.patch.92d07af73559@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/92d07af73559e2ab6c13f90508abbca2d15da893
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freenukum/package.nix | 47 +++++++++++++--------------
 1 file changed, 23 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/fr/freenukum/package.nix b/pkgs/by-name/fr/freenukum/package.nix
index 43ca519e2062..30c2d43e3256 100644
--- a/pkgs/by-name/fr/freenukum/package.nix
+++ b/pkgs/by-name/fr/freenukum/package.nix
@@ -5,39 +5,22 @@
   fetchFromGitLab,
   makeDesktopItem,
   installShellFiles,
+  copyDesktopItems,
   dejavu_fonts,
   SDL2,
   SDL2_ttf,
   SDL2_image,
 }:
-let
-  pname = "freenukum";
-  description = "Clone of the original Duke Nukum 1 Jump'n Run game";
-
-  desktopItem = makeDesktopItem {
-    desktopName = pname;
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = description;
-    categories = [
-      "Game"
-      "ArcadeGame"
-      "ActionGame"
-    ];
-    genericName = pname;
-  };
 
-in
-rustPlatform.buildRustPackage rec {
-  inherit pname;
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "freenukum";
   version = "0.4.0";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "silwol";
     repo = "freenukum";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Tk9n2gPwyPin6JZ4RSO8d/+xVpEz4rF8C2eGKwrAXU0=";
   };
 
@@ -45,6 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -53,6 +37,22 @@ rustPlatform.buildRustPackage rec {
     SDL2_image
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = finalAttrs.pname;
+      name = finalAttrs.pname;
+      exec = finalAttrs.pname;
+      icon = finalAttrs.pname;
+      comment = "Clone of the original Duke Nukum 1 Jump'n Run game";
+      categories = [
+        "Game"
+        "ArcadeGame"
+        "ActionGame"
+      ];
+      genericName = finalAttrs.pname;
+    })
+  ];
+
   postPatch = ''
     substituteInPlace src/graphics.rs \
       --replace /usr $out
@@ -66,15 +66,14 @@ rustPlatform.buildRustPackage rec {
     mkdir -p $out/share/doc/freenukum
     install -Dm644 README.md CHANGELOG.md $out/share/doc/freenukum/
     installManPage doc/freenukum.6
-    install -Dm644 "${desktopItem}/share/applications/"* -t $out/share/applications/
   '';
 
   meta = {
     description = "Clone of the original Duke Nukum 1 Jump'n Run game";
     homepage = "https://salsa.debian.org/silwol/freenukum";
-    changelog = "https://salsa.debian.org/silwol/freenukum/-/blob/v${version}/CHANGELOG.md";
+    changelog = "https://salsa.debian.org/silwol/freenukum/-/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ _0x4A6F ];
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
