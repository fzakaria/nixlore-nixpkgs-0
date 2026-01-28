From: "Ferran Aran" <ferran@ferranaran.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reqable: add wrapGAppsHook
Date: Wed, 28 Jan 2026 17:20:52 +0000
Message-ID: <484793.patch.c001304d6a50@nixpkgs.nixlore.dev>
In-Reply-To: <484793@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793/commits/c001304d6a50e87daf4e4edef9da3e39cda5de6d
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
index 66b6eedce418..eacced666f2a 100644
--- a/pkgs/by-name/re/reqable/package.nix
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   dpkg,
   autoPatchelfHook,
-  makeBinaryWrapper,
+  wrapGAppsHook3,
   fontconfig,
   atk,
   cairo,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
-    makeBinaryWrapper
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -72,11 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  dontWrapGApps = true;
+
   preFixup = ''
-    mkdir $out/bin
     makeWrapper $out/share/reqable/reqable $out/bin/reqable \
-      --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
-      --set GIO_MODULE_DIR "${glib.out}/lib/gio/modules"
+     --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
+     ''${gappsWrapperArgs[@]}
   '';
 
   passthru.updateScript = nix-update-script { };
