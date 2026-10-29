From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] filezilla: support darwin
Date: Thu, 29 Oct 2026 10:16:31 +0000
Message-ID: <580451.patch.f6d35cf53441@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/f6d35cf5344187105ca9bc02e0dee781d76ac106
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The engine library uses pugixml without linking it. GNU ld accepts
  the undefined symbols in a shared library, but ld64 does not, so link
  $(PUGIXML_LIBS) explicitly.
- On macOS FileZilla only loads its resources from the app bundle's
  SharedSupport directory. Install upstream's FileZilla.app (minus the
  vendored dylibs in Frameworks, which the installed binary doesn't
  use) and make bin/filezilla a wrapper into it.
- dbus, gtk3, wrapGAppsHook3 and xdg-utils are only used with wxGTK, so
  limit them to Linux.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fi/filezilla/package.nix | 32 ++++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 939e7721001a..918346322c18 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -9,6 +9,7 @@
   gnutls,
   libfilezilla,
   libidn,
+  makeBinaryWrapper,
   nettle,
   pkg-config,
   pugixml,
@@ -32,6 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Pfm5s+Wyw33G2ey4g1VKuhQKAuxHw9a1IzO/FzOvTaQ=";
   };
 
+  # The engine library uses pugixml but doesn't link it, which only works
+  # where the linker allows undefined symbols in shared libraries
+  postPatch = ''
+    substituteInPlace src/engine/Makefile.am \
+      --replace-fail '$(LIBFZSSH_LIBS) $(LIBFILEZILLA_LIBS)' '$(LIBFZSSH_LIBS) $(LIBFILEZILLA_LIBS) $(PUGIXML_LIBS)'
+  '';
+
   configureFlags = [
     "--disable-manualupdatecheck"
     "--disable-autoupdatecheck"
@@ -41,13 +49,17 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
     xdg-utils
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
   ];
 
   buildInputs = [
     boost
-    dbus
     fzssh
     gettext
     gnutls
@@ -57,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     pugixml
     sqlite
     tinyxml
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
     gtk3
   ];
 
@@ -64,7 +79,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preFixup = ''
+  # On macOS, FileZilla only looks for its resources inside the app bundle.
+  # Upstream's bundle carries copies of all dylibs in Frameworks, which our
+  # installed binary doesn't use.
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r FileZilla.app $out/Applications/
+    rm -r $out/Applications/FileZilla.app/Contents/Frameworks
+    mv $out/bin/filezilla $out/Applications/FileZilla.app/Contents/MacOS/filezilla
+    makeWrapper $out/Applications/FileZilla.app/Contents/MacOS/filezilla $out/bin/filezilla
+  '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(
       --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"
     )
@@ -80,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
       provided.
     '';
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       iedame
       pSub
