From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: 2.4.3 -> 2.4.4-unstable-2026-08-11; modernize
Date: Sun, 13 Sep 2026 13:35:08 +0000
Message-ID: <493465.r5190889358@nixpkgs.nixlore.dev>
In-Reply-To: <493465@nixpkgs.nixlore.dev>
References: <493465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493465#pullrequestreview-5190889358
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound is still messed up for me with this version. It's not just the music, the sound is all wrong as well. Haven't been able to pinpoint what's going on.

```
[INFO] Base directory: /home/keenan/.local/share/VVVVVV/
[INFO] Save directory: /home/keenan/.local/share/VVVVVV/saves/
[INFO] Level directory: /home/keenan/.local/share/VVVVVV/levels/
[INFO] Screenshot directory: /home/keenan/.local/share/VVVVVV/screenshots/
[INFO] Languages directory: /nix/store/53sg51y96f0q9cvfv2rzwqqc0ndbvfaq-vvvvvv-2.4.4/share/lang
[INFO]
[INFO]
[INFO]                 VVVVVV
[INFO]
[INFO]
[INFO]            8888888888888888
[INFO]          88888888888888888888
[INFO]          888888    8888    88
[INFO]          888888    8888    88
[INFO]          88888888888888888888
[INFO]          88888888888888888888
[INFO]          888888            88
[INFO]          88888888        8888
[INFO]            8888888888888888
[INFO]                88888888
[INFO]            8888888888888888
[INFO]          88888888888888888888
[INFO]          88888888888888888888
[INFO]          88888888888888888888
[INFO]          8888  88888888  8888
[INFO]          8888  88888888  8888
[INFO]              888888888888
[INFO]              8888    8888
[INFO]            888888    888888
[INFO]            888888    888888
[INFO]            888888    888888
[INFO]
[INFO]
[INFO] tsave.vvv not found
[INFO] Loading font "buttons_10x10"...
[INFO] Loading font "buttons_12x12"...
[INFO] Loading font "buttons_8x8"...
[INFO] Loading font "font"...
[INFO] Loading font "font_ar"...
[INFO] Loading font "font_ja"...
[INFO] Loading font "font_ko"...
[INFO] Loading font "font_sc"...
[INFO] Loading font "font_tc"...
INFO: SDL_INIT_AUDIO failed:
[INFO] Loading music from PPPPPP blob...
[ERROR] Unable to queue sound buffer
```

Here's a patch to modernize the package as well. I was bothered by the gamecontrollerdb warning and got a little carried away. 

``` patch
--- a/pkgs/by-name/vv/vvvvvv/package.nix
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -3,10 +3,13 @@
   lib,
   fetchFromGitHub,
   fetchurl,
+  nix-update-script,
   cmake,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  versionCheckHook,
+  sdl_gamecontrollerdb,
   faudio,
   physfs,
   SDL2,
@@ -15,14 +18,17 @@
   makeAndPlay ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vvvvvv";
   version = "2.4.4";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
     repo = "VVVVVV";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-7M2xXI+EJZPxw0V8nMZzbQBmYEjOL35QzBgTiJQ1lic=";
     fetchSubmodules = true;
   };
@@ -51,16 +57,16 @@
   cmakeDir = "../desktop_version";
 
   cmakeFlags = [
-    "-DBUNDLE_DEPENDENCIES=OFF"
-  ]
-  ++ lib.optional makeAndPlay "-DMAKEANDPLAY=ON";
+    (lib.cmakeBool "BUNDLE_DEPENDENCIES" false)
+    (lib.cmakeBool "MAKEANDPLAY" makeAndPlay)
+  ];
 
   desktopItems = [
     (makeDesktopItem {
       type = "Application";
       name = "VVVVVV";
       desktopName = "VVVVVV";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       exec = "vvvvvv";
       icon = "VVVVVV";
       terminal = false;
@@ -71,23 +77,30 @@
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/icons/hicolor/32x32/apps
-    install -Dm755 VVVVVV $out/bin/vvvvvv
+    install -Dm755 VVVVVV $out/libexec/vvvvvv/VVVVVV
+    ln -s ${sdl_gamecontrollerdb}/share/gamecontrollerdb.txt $out/libexec/vvvvvv/gamecontrollerdb.txt
     # There's only one icon in the ico anyway
     magick "$src/desktop_version/icon.ico[-1]" "$out/share/icons/hicolor/32x32/apps/VVVVVV.png"
     cp -r "$src/desktop_version/fonts/" "$out/share/"
     cp -r "$src/desktop_version/lang/" "$out/share/"
 
-    wrapProgram $out/bin/vvvvvv \
-      --add-flags "-assets ${dataZip}" \
+    makeWrapper $out/libexec/vvvvvv/VVVVVV $out/bin/vvvvvv \
+      --add-flags "-assets ${finalAttrs.dataZip}" \
       --add-flags "-langdir $out/share/lang" \
       --add-flags "-fontsdir $out/share/fonts"
 
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description =
-      "A retro-styled platform game"
+      "Retro-styled platform game"
       + lib.optionalString makeAndPlay " (redistributable, without original levels)";
     longDescription = ''
       VVVVVV is a platform game all about exploring one simple mechanical
@@ -97,9 +110,10 @@
       (Redistributable version, doesn't include the original levels.)
     '';
     homepage = "https://thelettervsixtim.es";
-    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/${src.rev}";
+    changelog = "https://github.com/TerryCavanagh/VVVVVV/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.unfree;
+    mainProgram = "vvvvvv";
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
```
