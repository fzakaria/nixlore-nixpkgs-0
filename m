From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Update package.nix added hidden dependencies
Date: Fri, 24 Jul 2026 21:07:56 +0000
Message-ID: <545388.patch.a31c3d124d92@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/a31c3d124d921ba90832d99d6a480a9e72ddbb2f
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 70 +++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index e72223eef367..fe55f9afc6a7 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -4,8 +4,31 @@
 , autoPatchelfHook
 , dpkg
 , wrapGAppsHook3
+, makeWrapper
+, glib
 , gtk3
 , webkitgtk_4_1
+, libsoup_3
+, openssl
+, zlib
+, pango
+, cairo
+, gdk-pixbuf
+, atk
+, libappindicator-gtk3
+, libX11
+, libXcomposite
+, libXdamage
+, libXext
+, libXfixes
+, libXrender
+, libXrandr
+, libxcb
+, libxkbcommon
+, libdrm
+, mesa
+, gsettings-desktop-schemas
+, fontconfig
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,23 +43,66 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
+    makeWrapper
     wrapGAppsHook3
   ];
 
   buildInputs = [
+    glib
     gtk3
     webkitgtk_4_1
+    libsoup_3
+    openssl
+    zlib
+    pango
+    cairo
+    gdk-pixbuf
+    atk
+    libappindicator-gtk3
+    libX11
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXrender
+    libXrandr
+    libxcb
+    libxkbcommon
+    libdrm
+    mesa
+    gsettings-desktop-schemas
+    fontconfig
+    stdenv.cc.cc.lib
   ];
 
   unpackPhase = "dpkg-deb -x $src .";
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out
-    cp -r usr/* $out/
+
+    mkdir -p $out/bin $out/share $out/lib
+    
+    # Copy binaries, icons/desktop files, and internal libraries
+    cp -r usr/bin/*       $out/bin/
+    cp -r usr/share/*     $out/share/ 2>/dev/null || true
+    cp -r usr/lib/*       $out/lib/   2>/dev/null || true
+
+    # Fix .desktop file: set Exec to the Nix store path (Ender's good idea)
+    for f in $out/share/applications/*.desktop; do
+      if [ -f "$f" ]; then
+        substituteInPlace "$f" --replace-fail "Exec=chronicler" "Exec=$out/bin/chronicler"
+      fi
+    done
+
     runHook postInstall
   '';
 
+  # Ensures the app finds its own internal libraries and C++ libs
+  appendRunpaths = [ 
+    "${stdenv.cc.cc.lib}/lib"
+    "$out/lib/chronicler"
+  ];
+
   meta = {
     description = "A free, offline worldbuilding tool and local wiki for writers and RPG creators";
     homepage = "https://chronicler.pro/";
