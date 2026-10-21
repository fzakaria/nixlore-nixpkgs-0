From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sameboy: modernize
Date: Wed, 21 Oct 2026 22:52:32 +0000
Message-ID: <577087.patch.1105a37b5462@nixpkgs.nixlore.dev>
In-Reply-To: <577087@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087/commits/1105a37b5462f3671e0dbfc6631add8896a1a4a0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sameboy/package.nix           | 68 +++++++++++++------
 .../by-name/sa/sameboy/xdg-install-patch.diff | 27 --------
 2 files changed, 48 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/sa/sameboy/xdg-install-patch.diff

diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
index b1faca3d49cc..832dc4ddbe16 100644
--- a/pkgs/by-name/sa/sameboy/package.nix
+++ b/pkgs/by-name/sa/sameboy/package.nix
@@ -2,19 +2,27 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gtk3,
-  rgbds,
   SDL2,
-  wrapGAppsHook3,
-  glib,
   gdk-pixbuf,
+  glib,
+  gtk3,
+  libGL,
+  libpng,
+  nix-update-script,
+  perl,
   pkg-config,
+  rgbds,
+  versionCheckHook,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sameboy";
   version = "1.0.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "LIJI32";
     repo = "SameBoy";
@@ -22,31 +30,36 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Yz/rNoviuM8uFI53TABf+RqGk0M47GMN9MkhIpwajE8=";
   };
 
-  enableParallelBuilding = true;
-  # glib and wrapGAppsHook3 are needed to make the Open ROM menu work.
+  postPatch = ''
+    substituteInPlace SDL/open_dialog/gtk.c \
+      --replace-fail '"libgtk-3.so"' '"${lib.getLib gtk3}/lib/libgtk-3.so"'
+  '';
+
   nativeBuildInputs = [
+    glib
     pkg-config
-    gdk-pixbuf
     rgbds
-    glib
     wrapGAppsHook3
   ];
-  buildInputs = [ SDL2 ];
+
+  buildInputs = [
+    SDL2
+    libGL
+    libpng
+    gdk-pixbuf
+    glib
+  ];
 
   makeFlags = [
     "CONF=release"
     "FREEDESKTOP=true"
-    "PREFIX=$(out)"
+    "PREFIX=${placeholder "out"}"
+    "DESTDIR=/"
   ];
 
-  patches = [
-    ./xdg-install-patch.diff
-  ];
-
-  postPatch = ''
-    substituteInPlace SDL/open_dialog/gtk.c \
-      --replace-fail '"libgtk-3.so"' '"${gtk3}/lib/libgtk-3.so"'
-  '';
+  doCheck = true;
+  nativeCheckInputs = [ perl ];
+  postCheck = "sh .github/actions/sanity_tests.sh";
 
   postInstall = ''
     substituteInPlace $out/share/thumbnailers/sameboy.thumbnailer \
@@ -54,10 +67,22 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "Exec=sameboy-thumbnailer" "Exec=$out/bin/sameboy-thumbnailer"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkTarget = "tester";
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script {
+    # Skip the -libretro and -appstore tags
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
-    homepage = "https://sameboy.github.io";
     description = "Game Boy, Game Boy Color, and Super Game Boy emulator";
-    mainProgram = "sameboy";
     longDescription = ''
       SameBoy is a user friendly Game Boy, Game Boy Color and Super
       Game Boy emulator for macOS, Windows and Unix-like platforms.
@@ -67,8 +92,11 @@ stdenv.mkDerivation (finalAttrs: {
       capabilities, SameBoy has all the features one would expect from
       an emulator – from save states to scaling filters.
     '';
+    homepage = "https://sameboy.github.io";
+    changelog = "https://github.com/LIJI32/SameBoy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ NieDzejkob ];
     platforms = lib.platforms.linux;
+    mainProgram = "sameboy";
   };
 })
diff --git a/pkgs/by-name/sa/sameboy/xdg-install-patch.diff b/pkgs/by-name/sa/sameboy/xdg-install-patch.diff
deleted file mode 100644
index d367c618b873..000000000000
--- a/pkgs/by-name/sa/sameboy/xdg-install-patch.diff
+++ /dev/null
@@ -1,27 +0,0 @@
---- a/Makefile
-+++ b/Makefile
-@@ -796,15 +796,7 @@
- 	install -m 755 $(BIN)/SDL/sameboy $(DESTDIR)$(PREFIX)/bin/sameboy
- 	install -m 755 $(BIN)/XdgThumbnailer/sameboy-thumbnailer $(DESTDIR)$(PREFIX)/bin/sameboy-thumbnailer
- 	install -m 644 XdgThumbnailer/sameboy.thumbnailer $(DESTDIR)$(PREFIX)/share/thumbnailers/sameboy.thumbnailer
--ifeq ($(DESTDIR),)
--	xdg-mime install --novendor FreeDesktop/sameboy.xml
--	xdg-desktop-menu install --novendor FreeDesktop/sameboy.desktop
--	for size in 16 32 64 128 256 512; do \
--		xdg-icon-resource install --novendor --theme hicolor --size $$size --context apps FreeDesktop/AppIcon/$${size}x$${size}.png sameboy; \
--		xdg-icon-resource install --novendor --theme hicolor --size $$size --context mimetypes FreeDesktop/Cartridge/$${size}x$${size}.png x-gameboy-rom; \
--		xdg-icon-resource install --novendor --theme hicolor --size $$size --context mimetypes FreeDesktop/ColorCartridge/$${size}x$${size}.png x-gameboy-color-rom; \
--	done
--else
-+
- 	install -m 644 FreeDesktop/sameboy.xml $(DESTDIR)$(PREFIX)/share/mime/packages/sameboy.xml
- 	install -m 644 FreeDesktop/sameboy.desktop $(DESTDIR)$(PREFIX)/share/applications/sameboy.desktop
- 	for size in 16x16 32x32 64x64 128x128 256x256 512x512; do \
-@@ -815,7 +807,6 @@
- 		install -m 644 FreeDesktop/ColorCartridge/$$size.png $(DESTDIR)$(PREFIX)/share/icons/hicolor/$$size/mimetypes/x-gameboy-color-rom.png; \
- 	done
- endif
--endif
-
- ios: bootroms
- 	@$(MAKE) _ios
