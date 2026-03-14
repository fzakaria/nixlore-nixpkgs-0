From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghostty: add libxml2 for xmllint
Date: Sat, 14 Mar 2026 07:30:29 +0000
Message-ID: <499769.patch.fb0e231e7ed8@nixpkgs.nixlore.dev>
In-Reply-To: <499769@nixpkgs.nixlore.dev>
References: <499769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499769/commits/fb0e231e7ed84f2ff409ffdbf92bf06786edaf0e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I've always managed to miss this, but Ghostty does use xmllint
to minify (`xml-stripblanks`) on the generated GTK .ui files in the
build process. I assume this was never caught as it wasn't mission-
critical and nor did it stop the build process entirely.

(cherry picked from commit 227008f8401e111a0bc784c846ed870bedfaec13)
---
 pkgs/by-name/gh/ghostty/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index de5c818819be..e1899467eda9 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -11,9 +11,10 @@
   glslang,
   gtk4-layer-shell,
   harfbuzz,
+  libadwaita,
   libGL,
   libX11,
-  libadwaita,
+  libxml2,
   ncurses,
   nixosTests,
   oniguruma,
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib # Required for `glib-compile-schemas`
     wrapGAppsHook4
     blueprint-compiler
+    libxml2 # `xmllint`
   ];
 
   buildInputs = [
