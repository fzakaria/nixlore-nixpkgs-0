From: "Ludovic Vanasse" <mail@ludovicvanasse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tracecompass: 11.2.0 -> 12.1.0
Date: Sun, 25 Oct 2026 17:07:38 +0000
Message-ID: <578901.patch.a9ae44d3f812@nixpkgs.nixlore.dev>
In-Reply-To: <578901@nixpkgs.nixlore.dev>
References: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901/commits/a9ae44d3f812be39284521b646ba319dc31da591
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the upstream RCP archive and use wrapGAppsHook3 with
gsettings-desktop-schemas so the launcher finds the schemas required by
GTK's Trace Import file chooser.

Release notes: https://github.com/eclipse-tracecompass/org.eclipse.tracecompass/wiki/New_In_Trace_Compass

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/tr/tracecompass/package.nix | 37 +++++++++++++++---------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index 02fdd6ff7b7c..4e879f630db0 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -13,6 +13,7 @@
   libxtst,
   makeDesktopItem,
   makeWrapper,
+  wrapGAppsHook3,
   imagemagick,
   shared-mime-info,
   stdenv,
@@ -23,8 +24,8 @@
 }:
 
 let
-  version = "11.2.0";
-  buildId = "20251212-2003";
+  version = "12.1.0";
+  buildId = "20260909-1515";
   archiveName = "trace-compass-${version}-${buildId}-linux.gtk.x86_64.tar.gz";
 
   desktopItem = makeDesktopItem {
@@ -50,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   # would require a much heavier Eclipse/Tycho build pipeline.
   src = fetchurl {
     url = "https://download.eclipse.org/tracecompass/releases/${version}/rcp/${archiveName}";
-    hash = "sha256-QNJAJkgpV8v94IJx/jnQQ5HhX0kuASET3ywa/nfhsEs=";
+    hash = "sha256-HS+VnYPMgOxE4u1dZzNB6J3IOOq8OK0vvHCRzgSRpTs=";
   };
 
   sourceRoot = "trace-compass";
@@ -58,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: rec {
   nativeBuildInputs = [
     makeWrapper
     imagemagick
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gsettings-desktop-schemas
   ];
 
   postPatch = ''
@@ -69,17 +75,11 @@ stdenv.mkDerivation (finalAttrs: rec {
 
   dontBuild = true;
   dontConfigure = true;
+  dontWrapGApps = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r . $out/trace-compass
-
-    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
-
-    mkdir -p $out/bin
-    makeWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
+  preFixup = ''
+    makeShellWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
+      "''${gappsWrapperArgs[@]}" \
       --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
       --set JAVA_HOME ${jdk21} \
       --prefix LD_LIBRARY_PATH : ${
@@ -95,12 +95,21 @@ stdenv.mkDerivation (finalAttrs: rec {
           zlib
         ]
       } \
-      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}" \
       --set-default GDK_BACKEND x11 \
       --run 'if [[ " $* " != *" -configuration "* ]]; then
          set -- -configuration "$HOME/.tracecompass/${version}/configuration" "$@"
        fi'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r . $out/trace-compass
 
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
+
+    mkdir -p $out/bin
 
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications
