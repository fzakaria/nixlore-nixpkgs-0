From: "Rishab Garg" <me@rishab-garg.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doomrunner: fix postInstall on darwin
Date: Thu, 25 Sep 2025 22:14:58 +0000
Message-ID: <446176.patch.5fc1c2265a1a@nixpkgs.nixlore.dev>
In-Reply-To: <446176@nixpkgs.nixlore.dev>
References: <446176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446176/commits/5fc1c2265a1a9a978660a495ffc046a804276ccb
X-GitHub-Login: RisGar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomrunner/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/do/doomrunner/package.nix b/pkgs/by-name/do/doomrunner/package.nix
index 7c7afec374b8..dc8594514f9a 100644
--- a/pkgs/by-name/do/doomrunner/package.nix
+++ b/pkgs/by-name/do/doomrunner/package.nix
@@ -27,13 +27,20 @@ stdenv.mkDerivation (finalAttrs: {
     "INSTALL_ROOT=${placeholder "out"}"
   ];
 
-  postInstall = ''
-    mkdir -p $out/{bin,share/applications,share/icons/hicolor/128x128/apps}
-    install -Dm444 $src/Install/XDG/DoomRunner.128x128.png $out/share/icons/hicolor/128x128/apps/DoomRunner.png
-    install -Dm444 $src/Install/XDG/DoomRunner.desktop $out/share/applications/DoomRunner.desktop
-    install -Dm755 $out/usr/bin/DoomRunner $out/bin/DoomRunner
-    rm -rf $out/usr
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/usr/bin/DoomRunner.app $out/Applications/
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      mkdir -p $out/{bin,share/applications,share/icons/hicolor/128x128/apps}
+      install -Dm444 $src/Install/XDG/DoomRunner.128x128.png $out/share/icons/hicolor/128x128/apps/DoomRunner.png
+      install -Dm444 $src/Install/XDG/DoomRunner.desktop $out/share/applications/DoomRunner.desktop
+      install -Dm755 $out/usr/bin/DoomRunner $out/bin/DoomRunner
+    ''
+    + ''
+      rm -rf $out/usr
+    '';
 
   meta = {
     description = "Preset-oriented graphical launcher of various ported Doom engines";
