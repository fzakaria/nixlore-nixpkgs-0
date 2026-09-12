From: "itsyunaya" <40719746+itsyunaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musicpresence: add darwin support
Date: Sat, 12 Sep 2026 14:11:21 +0000
Message-ID: <562603.patch.964039ea3946@nixpkgs.nixlore.dev>
In-Reply-To: <562603@nixpkgs.nixlore.dev>
References: <562603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562603/commits/964039ea394651d49108894e565c9ce3f0b908b2
X-GitHub-Login: itsyunaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicpresence/package.nix | 130 ++++++++++++++--------
 1 file changed, 86 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/mu/musicpresence/package.nix b/pkgs/by-name/mu/musicpresence/package.nix
index d318a9e80955..8e96e777c63d 100644
--- a/pkgs/by-name/mu/musicpresence/package.nix
+++ b/pkgs/by-name/mu/musicpresence/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  stdenvNoCC,
   fetchurl,
   autoPatchelfHook,
   makeWrapper,
@@ -14,64 +15,105 @@
   e2fsprogs,
   xkeyboard_config,
   qt6,
+  undmg,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+let
   pname = "musicpresence";
   version = "2.3.6";
 
-  src = fetchurl {
-    url = "https://github.com/ungive/discord-music-presence/releases/download/v${finalAttrs.version}/musicpresence-${finalAttrs.version}-linux-x86_64.tar.gz";
-    hash = "sha256-w3y1I6nnztEMaihbXIfQqB0ng6s07iA8bqC8PDq+E+I=";
+  sources = {
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/ungive/discord-music-presence/releases/download/v${version}/musicpresence-${version}-linux-x86_64.tar.gz";
+      hash = "sha256-w3y1I6nnztEMaihbXIfQqB0ng6s07iA8bqC8PDq+E+I=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://github.com/ungive/discord-music-presence/releases/download/v${version}/musicpresence-${version}-mac-arm64.dmg";
+      hash = "sha256-IvUyzR9amMhyWHRuhTuqUFALCE3QTRjHmsASKydnj8Q=";
+    };
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    libGL
-    libxcb
-    libx11
-    wayland
-    fontconfig
-    freetype
-    libgpg-error
-    e2fsprogs
-    stdenv.cc.cc.lib
-  ];
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r usr/share $out/
-
-    makeWrapper $out/share/musicpresence/bin/musicpresence $out/bin/musicpresence \
-      --set XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
-      --prefix QT_PLUGIN_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}" \
-      --unset QT_STYLE_OVERRIDE
-
-    runHook postInstall
-  '';
-
   meta = {
     description = "Discord music status that works with any media player";
     homepage = "https://github.com/ungive/discord-music-presence";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "musicpresence";
     maintainers = with lib.maintainers; [
       wiyba
       nonplay
+      itsyunaya
+    ];
+  };
+
+  linuxDrv = stdenv.mkDerivation {
+    inherit pname version meta;
+
+    src = sources.x86_64-linux;
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      makeWrapper
+    ];
+
+    buildInputs = [
+      libGL
+      libxcb
+      libx11
+      wayland
+      fontconfig
+      freetype
+      libgpg-error
+      e2fsprogs
+      stdenv.cc.cc.lib
     ];
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp -r usr/share $out/
+
+      makeWrapper $out/share/musicpresence/bin/musicpresence $out/bin/musicpresence \
+        --set XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
+        --prefix QT_PLUGIN_PATH : "${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}" \
+        --unset QT_STYLE_OVERRIDE
+
+      runHook postInstall
+    '';
   };
-})
+in
+if stdenv.hostPlatform.isLinux then
+  linuxDrv
+else
+  stdenvNoCC.mkDerivation {
+    inherit pname version meta;
+
+    src = sources.aarch64-darwin;
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      makeWrapper
+      undmg
+    ];
+
+    dontBuild = true;
+    dontConfigure = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/Applications"
+      cp -a Music\ Presence.app "$out/Applications"
+      makeWrapper "$out/Applications/Music Presence.app/Contents/MacOS/Music Presence" "$out/bin/musicpresence"
+      runHook postInstall
+    '';
+  }
