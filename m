From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpris-timer: cleanup
Date: Mon, 20 Oct 2025 07:26:59 +0000
Message-ID: <453763.patch.ec8c6543ea6f@nixpkgs.nixlore.dev>
In-Reply-To: <453763@nixpkgs.nixlore.dev>
References: <453763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453763/commits/ec8c6543ea6f1b63c46fce743458ebfdba60367b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 203f135faa955e60c647c734a2739d5bae37e9df)
---
 pkgs/by-name/mp/mpris-timer/package.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index 2e82115f815c..fca703fbdf95 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -12,21 +12,19 @@
   wrapGAppsHook4,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mpris-timer";
   version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "efogdev";
     repo = "mpris-timer";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JuOBLm7+/zOSNhH+sBqvUQV0+AhTAmr+UxhPFtt0NU8=";
   };
 
   vendorHash = "sha256-Htni2cMc1vYewVL8oOXL2gPS4h+S3d5y4i5yAZdqFJo=";
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     pkg-config
     glib
@@ -45,13 +43,10 @@ buildGoModule rec {
     "-w"
   ];
 
-  tags = [
-    "wayland"
-  ];
+  tags = [ "wayland" ];
 
   postInstall = ''
-    mv $out/bin/cmd $out/bin/mpris-timer
-
+    mv $out/bin/{cmd,mpris-timer}
     install -Dm644 internal/ui/res/icon.svg $out/share/icons/hicolor/scalable/apps/io.github.efogdev.mpris-timer.svg
     install -Dm644 misc/io.github.efogdev.mpris-timer.desktop -t $out/share/applications
     install -Dm644 misc/io.github.efogdev.mpris-timer.metainfo.xml -t $out/share/metainfo
@@ -59,9 +54,7 @@ buildGoModule rec {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Timer app with seamless GNOME integration";
@@ -72,7 +65,6 @@ buildGoModule rec {
       getchoo
     ];
     mainProgram = "mpris-timer";
-    # Always uses ALSA
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux; # Always uses ALSA
   };
-}
+})
