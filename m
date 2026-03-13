From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghostty: add libxml2 for xmllint
Date: Fri, 13 Mar 2026 16:46:09 +0000
Message-ID: <499609.patch.227008f8401e@nixpkgs.nixlore.dev>
In-Reply-To: <499609@nixpkgs.nixlore.dev>
References: <499609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499609/commits/227008f8401e111a0bc784c846ed870bedfaec13
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I've always managed to miss this, but Ghostty does use xmllint
to minify (`xml-stripblanks`) on the generated GTK .ui files in the
build process. I assume this was never caught as it wasn't mission-
critical and nor did it stop the build process entirely.
---
 pkgs/by-name/gh/ghostty/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index b9d7105949de..f6760feaf14b 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -11,9 +11,10 @@
   glslang,
   gtk4-layer-shell,
   harfbuzz,
+  libadwaita,
   libGL,
   libx11,
-  libadwaita,
+  libxml2,
   ncurses,
   nixosTests,
   oniguruma,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib # Required for `glib-compile-schemas`
     wrapGAppsHook4
     blueprint-compiler
+    libxml2 # `xmllint`
   ];
 
   buildInputs = [
