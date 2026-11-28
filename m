From: "visadaking" <visadaking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclear: 0.6.48 -> 1.56.4
Date: Sat, 28 Nov 2026 18:14:21 +0000
Message-ID: <594665.patch.eb5a84f14259@nixpkgs.nixlore.dev>
In-Reply-To: <594665@nixpkgs.nixlore.dev>
References: <594665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594665/commits/eb5a84f14259fbfdf3f9a163034dda5aca1557ae
X-GitHub-Login: visadaking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclear/package.nix | 85 ++++++++++++++++++++++-------
 1 file changed, 66 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 72657b0cbe79..29c0caf8436d 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -1,33 +1,80 @@
 {
   appimageTools,
-  lib,
   fetchurl,
+  lib,
+  stdenvNoCC,
 }:
-appimageTools.wrapType2 (finalAttrs: {
+let
   pname = "nuclear";
-  version = "0.6.48";
-  src = fetchurl {
-    # Nuclear currently only publishes AppImage releases for x86_64, which is hardcoded in
-    # the package name. We also hardcode the host arch in the release name, but should upstream
-    # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
-    # source URL accordingly.
-    url = "https://github.com/nukeop/nuclear/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-v${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-k3qGWPn+O4kazsrrZAYHIvSrrix9LNnnJgZGJqlJbJE=";
+  version = "1.56.4";
+
+  srcs = {
+    x86_64-linux = {
+      url = "https://github.com/nukeop/nuclear/releases/download/player%40${version}/Nuclear_${version}_amd64.AppImage";
+      hash = "sha256-gsr5Lo/+50eeMSFnoc8EqqXtWb+ktTqJewGEuoaWJpI=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/nukeop/nuclear/releases/download/player%40${version}/Nuclear_${version}_x64.app.tar.gz";
+      hash = "sha256-kbiFC/snKvPnJQVfgg3DXFGoClecBdU5cEKaTZi/5y0=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/nukeop/nuclear/releases/download/player%40${version}/Nuclear_${version}_aarch64.app.tar.gz";
+      hash = "sha256-4yeFj60zOVdWNFmIbCB6omx6q166Tz09oscwrSVOwjA=";
+    };
   };
 
-  extraInstallCommands = ''
-    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
-    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
-  '';
+  src = fetchurl (
+    srcs.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}")
+  );
 
   meta = {
     description = "Streaming music player that finds free music for you";
-    homepage = "https://nuclear.js.org/";
+    homepage = "https://nuclearplayer.com/";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.NotAShelf ];
-    platforms = [ "x86_64-linux" ];
+    platforms = builtins.attrNames srcs;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "nuclear";
   };
-})
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications
+      cp -R Nuclear.app $out/Applications/
+      mkdir -p $out/bin
+      ln -s "$out/Applications/Nuclear.app/Contents/MacOS/nuclear-music-player" $out/bin/nuclear
+      runHook postInstall
+    '';
+  }
+else
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    extraInstallCommands =
+      let
+        contents = appimageTools.extract { inherit pname version src; };
+      in
+      ''
+        install -m 444 -D ${contents}/Nuclear.desktop $out/share/applications/${pname}.desktop
+        substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace-fail 'Exec=nuclear-music-player' 'Exec=${pname}'
+        cp -r ${contents}/usr/share/icons $out/share
+      '';
+  }
