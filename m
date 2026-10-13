From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] commandergenius: fix install paths
Date: Tue, 13 Oct 2026 01:28:00 +0000
Message-ID: <573441.patch.418574fcd024@nixpkgs.nixlore.dev>
In-Reply-To: <573441@nixpkgs.nixlore.dev>
References: <573441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573441/commits/418574fcd024d709a5bc2ca99ca041e96a68e936
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandergenius/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/commandergenius/package.nix b/pkgs/by-name/co/commandergenius/package.nix
index a3fb66e943f4..2288eace9864 100644
--- a/pkgs/by-name/co/commandergenius/package.nix
+++ b/pkgs/by-name/co/commandergenius/package.nix
@@ -43,13 +43,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
-    "-DSHAREDIR=${placeholder "out"}/share"
+    (lib.cmakeFeature "APPDIR" "bin")
+    (lib.cmakeFeature "SHAREDIR" "${placeholder "out"}/share")
   ];
 
-  makeFlags = [
-    "DESTDIR=${placeholder "out"}"
-  ];
+  postInstall = ''
+    for icon in $out/share/icons/hicolor/*/apps/cg.*.png; do
+      mv "$icon" "$(dirname "$icon")/cg.png"
+    done
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -58,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(sdl2-config --cflags)"
-    sed -i 's,APPDIR games,APPDIR bin,' src/install.cmake
   '';
 
   meta = {
