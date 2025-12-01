From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] podman-desktop: add podman to PATH
Date: Mon, 01 Dec 2025 13:43:19 +0000
Message-ID: <466816.patch.1c3c16722110@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/1c3c16722110354d3c68cb458ce7f4e8ce049357
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the basic app functionality - managing containers - requires
a manual configuration of the path to the podman binary.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
(cherry picked from commit 2411f10a567f5c1a17b5b552804afab43c126010)
---
 pkgs/by-name/po/podman-desktop/package.nix | 63 +++++++++++++---------
 1 file changed, 38 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 18ce40156e8f..edc6fcfa0321 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -15,10 +15,12 @@
   nix,
   jq,
   gnugrep,
+  podman,
 }:
 
 let
   electron = electron_37;
+  appName = "Podman Desktop";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "podman-desktop";
@@ -72,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   nativeBuildInputs = [
+    makeWrapper
     nodejs
     pnpm_10.configHook
   ]
@@ -103,29 +106,39 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv dist/mac*/Podman\ Desktop.app $out/Applications
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share/lib/podman-desktop"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
-
-    install -Dm644 buildResources/icon.svg "$out/share/icons/hicolor/scalable/apps/podman-desktop.svg"
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/podman-desktop" \
-      --add-flags "$out/share/lib/podman-desktop/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --inherit-argv0
-  ''
-  + ''
-
-    runHook postInstall
-  '';
+  installPhase =
+    let
+      commonWrapperArgs = "--prefix PATH : ${lib.makeBinPath [ podman ]}";
+    in
+    (
+      ''
+        runHook preInstall
+
+      ''
+      + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        mkdir -p "$out/Applications"
+        mv dist/mac*/"${appName}.app" "$out/Applications"
+
+        wrapProgram "$out/Applications/${appName}.app/Contents/MacOS/${appName}" \
+          ${commonWrapperArgs}
+      ''
+      + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+        mkdir -p "$out/share/lib/podman-desktop"
+        cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
+
+        install -Dm644 buildResources/icon.svg "$out/share/icons/hicolor/scalable/apps/podman-desktop.svg"
+
+        makeWrapper '${electron}/bin/electron' "$out/bin/podman-desktop" \
+          --add-flags "$out/share/lib/podman-desktop/resources/app.asar" \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          ${commonWrapperArgs} \
+          --inherit-argv0
+      ''
+      + ''
+
+        runHook postInstall
+      ''
+    );
 
   # see: https://github.com/containers/podman-desktop/blob/main/.flatpak.desktop
   desktopItems = [
@@ -133,11 +146,11 @@ stdenv.mkDerivation (finalAttrs: {
       name = "podman-desktop";
       exec = "podman-desktop %U";
       icon = "podman-desktop";
-      desktopName = "Podman Desktop";
+      desktopName = appName;
       genericName = "Desktop client for podman";
       comment = finalAttrs.meta.description;
       categories = [ "Utility" ];
-      startupWMClass = "Podman Desktop";
+      startupWMClass = appName;
     })
   ];
 
