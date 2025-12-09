From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fractal: apply glycin patches
Date: Tue, 09 Dec 2025 21:15:57 +0000
Message-ID: <469403.patch.f0a373f023b6@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403/commits/f0a373f023b6613213310e4bd43eb649a9babe41
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 57e2d580238e..66e3a059f61c 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -29,6 +29,7 @@
   libseccomp,
   glycin-loaders,
   libwebp,
+  libglycin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +61,14 @@ stdenv.mkDerivation (finalAttrs: {
       "target_dir / '${stdenv.hostPlatform.rust.cargoShortTarget}' / rust_target / meson.project_name()"
   '';
 
+  preConfigure = ''
+    # Dirty approach to add patches after cargoSetupPostUnpackHook
+    # We should eventually use a cargo vendor patch hook instead
+    pushd ../$(stripHash $cargoDeps)/glycin-3.*
+      patch -p3 < ${libglycin.passthru.glycin3PathsPatch}
+      patch -p3 < ${libglycin.passthru.glycin3OptionalUsrPatch}
+    popd
+  '';
   nativeBuildInputs = [
     glib
     grass-sass
@@ -102,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
-      --prefix PATH : "${lib.makeBinPath [ bubblewrap ]}"
     )
   '';
 
