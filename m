From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supertux-advance: init at 0.2.1-unstable-2026-09-28
Date: Sun, 17 May 2026 03:40:45 +0000
Message-ID: <521151.patch.e5c453f11f3a@nixpkgs.nixlore.dev>
In-Reply-To: <521151@nixpkgs.nixlore.dev>
References: <521151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521151/commits/e5c453f11f3aafac12caf83891ceb065d0aec394
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the SuperTux Advance snapshot with its compatible brux-gdk engine. Keep the standalone brux-gdk package current with the same upstream revision so both applications use the matching six-argument font API.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/br/brux-gdk/package.nix         |  6 +-
 pkgs/by-name/su/supertux-advance/Info.plist  | 18 ++++
 pkgs/by-name/su/supertux-advance/package.nix | 91 ++++++++++++++++++++
 3 files changed, 112 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/su/supertux-advance/Info.plist
 create mode 100644 pkgs/by-name/su/supertux-advance/package.nix

diff --git a/pkgs/by-name/br/brux-gdk/package.nix b/pkgs/by-name/br/brux-gdk/package.nix
index d3b11cc18d78..2c9f811333b3 100644
--- a/pkgs/by-name/br/brux-gdk/package.nix
+++ b/pkgs/by-name/br/brux-gdk/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "brux-gdk";
-  version = "0-unstable-2026-05-25";
+  version = "0.2.11-unstable-2026-08-18";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromCodeberg {
     owner = "KelvinShadewing";
     repo = "brux-gdk";
-    rev = "3011d9921294c1a07009e0d981e66c5d15a1dc2c";
-    hash = "sha256-MBbqx+LFHwnmYN/5Wsx2vD0TGdgZ9CVC/qeO6A8rQ24=";
+    rev = "d8e73aa44d39029421738a1606ac78c79b98d2c1";
+    hash = "sha256-/7EZ8DLpwEEqx7Nxu/Td35fBYqH42rYtGz4PH/aeaRE=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/su/supertux-advance/Info.plist b/pkgs/by-name/su/supertux-advance/Info.plist
new file mode 100644
index 000000000000..3747b5feb871
--- /dev/null
+++ b/pkgs/by-name/su/supertux-advance/Info.plist
@@ -0,0 +1,18 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+<plist version="1.0">
+<dict>
+  <key>CFBundleExecutable</key>
+  <string>SuperTux Advance</string>
+  <key>CFBundleIdentifier</key>
+  <string>org.supertuxadvance</string>
+  <key>CFBundleName</key>
+  <string>SuperTux Advance</string>
+  <key>CFBundlePackageType</key>
+  <string>APPL</string>
+  <key>CFBundleShortVersionString</key>
+  <string>@VERSION@</string>
+  <key>CFBundleVersion</key>
+  <string>@VERSION@</string>
+</dict>
+</plist>
diff --git a/pkgs/by-name/su/supertux-advance/package.nix b/pkgs/by-name/su/supertux-advance/package.nix
new file mode 100644
index 000000000000..501a099e54df
--- /dev/null
+++ b/pkgs/by-name/su/supertux-advance/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  brux-gdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "supertux-advance";
+  version = "0.2.1-unstable-2026-09-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "KelvinShadewing";
+    repo = "supertux-advance";
+    rev = "2f691103c7708dec44fa78436ebad834481b7cd1";
+    hash = "sha256-UkfpBA/G1GZYeh56MG/feDqTTvwJhmUdeVWF0fyT4xg=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  # Game is pure data (Squirrel scripts, assets)
+  buildPhase = "";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/supertux-advance
+    cp -r res src game.brx icon.png supertuxadvance.ico lang klc $out/share/supertux-advance/
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      appDir="$out/Applications/SuperTux Advance.app"
+      mkdir -p "$appDir/Contents/MacOS"
+      mkdir -p "$appDir/Contents/Resources"
+      mkdir -p "$out/bin"
+
+      install -Dm644 ${./Info.plist} "$appDir/Contents/Info.plist"
+      substituteInPlace "$appDir/Contents/Info.plist" \
+        --replace-fail '@VERSION@' "${finalAttrs.version}"
+
+      makeWrapper ${lib.getExe brux-gdk} "$appDir/Contents/MacOS/SuperTux Advance" \
+        --chdir "$out/share/supertux-advance" \
+        --add-flags "game.brx"
+
+      ln -s "$appDir/Contents/MacOS/SuperTux Advance" "$out/bin/supertux-advance"
+      cp icon.png "$appDir/Contents/Resources/"
+    ''}
+
+    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      makeWrapper ${lib.getExe brux-gdk} $out/bin/supertux-advance \
+        --chdir $out/share/supertux-advance \
+        --add-flags "game.brx"
+    ''}
+
+    install -Dm644 icon.png $out/share/icons/hicolor/128x128/apps/supertux-advance.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "supertux-advance";
+      exec = "supertux-advance";
+      icon = "supertux-advance";
+      desktopName = "SuperTux Advance";
+      comment = "2D pixel platformer starring Tux the Penguin and other FOSS mascots";
+      categories = [
+        "Game"
+      ];
+      type = "Application";
+    })
+  ];
+
+  meta = {
+    description = "2D pixel platformer starring Tux the Penguin and other FOSS mascots";
+    homepage = "https://codeberg.org/KelvinShadewing/supertux-advance";
+    changelog = "https://codeberg.org/KelvinShadewing/supertux-advance/releases";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "supertux-advance";
+  };
+})
