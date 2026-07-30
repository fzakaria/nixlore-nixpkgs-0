From: "sur4y" <42720850+sur4y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.5.185 -> 3.5.262
Date: Thu, 30 Jul 2026 21:59:30 +0000
Message-ID: <547565.patch.86ddb6e2f2ef@nixpkgs.nixlore.dev>
In-Reply-To: <547565@nixpkgs.nixlore.dev>
References: <547565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547565/commits/86ddb6e2f2ef5cb3c98a939d591936b88da68acc
X-GitHub-Login: sur4y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GPT 5.6 Sol (High)
---
 pkgs/by-name/cl/clickup/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 6f77e0149a61..fa61cbace1eb 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -7,15 +7,16 @@
   writeShellApplication,
   curl,
   common-updater-scripts,
+  desktop-file-utils,
 }:
 let
   pname = "clickup";
-  version = "3.5.185";
+  version = "3.5.262";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20260323060753/https://desktop.clickup.com/linux";
-    hash = "sha256-szPbhY1vsEG0Zq4TD2I9qVTa4wAUYfoVA2O2xP4HGeE=";
+    url = "https://web.archive.org/web/20260727110257/https://desktop.clickup.com/linux";
+    hash = "sha256-8stmEBpvU75JSMBZCjcObLndq+51bqTYb0PK1Yypudc=";
   };
 
   appimage = appimageTools.wrapType2 {
@@ -30,7 +31,10 @@ stdenvNoCC.mkDerivation {
 
   src = appimage;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    desktop-file-utils
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -46,9 +50,10 @@ stdenvNoCC.mkDerivation {
 
     install -m 444 -D ${appimageContents}/desktop.desktop $out/share/applications/clickup.desktop
 
-    substituteInPlace $out/share/applications/clickup.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=clickup' \
-      --replace-fail 'Icon=desktop' 'Icon=clickup'
+    desktop-file-edit \
+      --set-key=Exec --set-value=clickup \
+      --set-key=Icon --set-value=clickup \
+      "$out/share/applications/clickup.desktop"
 
     wrapProgram $out/bin/${pname} \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer}} --no-update"
@@ -82,7 +87,8 @@ stdenvNoCC.mkDerivation {
         exit 1
       fi
 
-      update-source-version clickup "$upstream_version" "" "$archived_url"
+      update-source-version clickup "$upstream_version" "" "$archived_url" \
+        --source-key=src.src
     '';
   });
 
