From: "Mio" <mio-aotearoa@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: fix darwin build
Date: Fri, 27 Nov 2026 05:16:58 +0000
Message-ID: <593972.patch.d0ad4f9f25b0@nixpkgs.nixlore.dev>
In-Reply-To: <593972@nixpkgs.nixlore.dev>
References: <593972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593972/commits/d0ad4f9f25b00da611a306be9d92e0387f0ef897
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index e7553dda0610..65aec164be79 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -241,6 +241,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "-Dalsa=disabled"
     "-Djavascript=disabled"
+    # XCursor is only used by the X11 input backend.
+    "-Dxcursor=disabled"
   ];
 
   doCheck = true;
@@ -315,6 +317,12 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     }"
     --suffix XDG_DATA_DIRS : "${adwaita-icon-theme}/share")
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # GIMP's macOS relocation support overwrites the wrapper's GDK pixbuf
+    # loader cache with a path that does not exist in the split Nix output.
+    # Without SVG icon support this aborts while initializing the status bar.
+    gappsWrapperArgs+=(--set GIMP_NO_WRAPPER 1)
   '';
 
   postFixup = ''
@@ -351,7 +359,7 @@ stdenv.mkDerivation (finalAttrs: {
       bddvlpr
     ];
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     # Build invokes built binary to convert assets, binary hangs during plugin loading on big-endian platforms (s390x, ppc64)
     # https://gitlab.gnome.org/GNOME/gimp/-/issues/12522
     broken = stdenv.hostPlatform.isBigEndian;
