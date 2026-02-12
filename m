From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstl: install desktop entry
Date: Thu, 12 Feb 2026 05:25:29 +0000
Message-ID: <489682.patch.4a8e07ff80d6@nixpkgs.nixlore.dev>
In-Reply-To: <489682@nixpkgs.nixlore.dev>
References: <489682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489682/commits/4a8e07ff80d620e7c4be6ee71b933b99597f07bf
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds:

  - $out/share/applications/fstlapp-fstl.desktop
  - $out/share/icons/hicolor/16x16/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/22x22/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/32x32/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/48x48/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/64x64/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/128x128/apps/fstlapp-fstl.png
  - $out/share/icons/hicolor/256x256/apps/fstlapp-fstl.png
---
 pkgs/by-name/fs/fstl/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fs/fstl/package.nix b/pkgs/by-name/fs/fstl/package.nix
index 55ddbc65c263..2a933c426ada 100644
--- a/pkgs/by-name/fs/fstl/package.nix
+++ b/pkgs/by-name/fs/fstl/package.nix
@@ -4,15 +4,23 @@
   fetchFromGitHub,
   cmake,
   libsForQt5,
+  xdg-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fstl";
   version = "0.11.1";
 
+  postPatch = ''
+    patchShebangs --build xdg/xdg_install.sh
+    substituteInPlace xdg/fstlapp-fstl.desktop \
+      --replace-fail 'Exec=fstl' 'Exec=${placeholder "out"}/bin/fstl'
+  '';
+
   nativeBuildInputs = [
     cmake
     libsForQt5.wrapQtAppsHook
+    xdg-utils
   ];
 
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -24,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = ''
+    env --chdir ../xdg XDG_DATA_HOME=$out/share ./xdg_install.sh fstl
+  '';
+
   src = fetchFromGitHub {
     owner = "fstl-app";
     repo = "fstl";
