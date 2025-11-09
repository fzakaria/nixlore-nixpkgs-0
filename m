From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qusb2snes: init at 0.7.35
Date: Sun, 09 Nov 2025 10:02:11 +0000
Message-ID: <459992.rc2507812979@nixpkgs.nixlore.dev>
In-Reply-To: <459992.rc2507789683@nixpkgs.nixlore.dev>
References: <459992@nixpkgs.nixlore.dev> <459992.rc2507789683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459992#discussion_r2507812979
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "QUsb2snes.pro"
> +    "CONFIG+=release"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp QUsb2Snes $out/bin/
> +  '';

in general:
```diff
diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
index 4e10f3f7fdea..5b651c627c6f 100644
--- a/pkgs/by-name/qu/qusb2snes/package.nix
+++ b/pkgs/by-name/qu/qusb2snes/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   qt6,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     qt6.qmake
     qt6.wrapQtAppsHook
+    installShellFiles
   ];
   buildInputs = [
     qt6.qtbase
@@ -32,8 +34,12 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp QUsb2Snes $out/bin/
+    runHook preInstall
+    installBin QUsb2Snes
+    installManPage --name QUsb2Snes.1 QUsb2Snes.manpage.1
+    install -Dm644 ui/icons/cheer128x128.png $out/share/icons/hicolor/128x128/apps/fr.nyo.QUsb2Snes.png
+    install -Dm644 QUsb2Snes.desktop $out/share/applications/fr.nyo.QUsb2Snes.desktop
+    runHook postInstall
   '';
 
   meta = {
```
