From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: Remove Exec=$out/bin
Date: Sun, 10 May 2026 23:35:02 +0000
Message-ID: <518882.patch.8796f44ddb44@nixpkgs.nixlore.dev>
In-Reply-To: <518882@nixpkgs.nixlore.dev>
References: <518882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518882/commits/8796f44ddb44183638235a92bbc1441192da73ad
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.github.com/NixOS/nixpkgs/issues/308324
---
 pkgs/by-name/al/alsa-scarlett-gui/package.nix | 2 +-
 pkgs/by-name/ce/cemu/package.nix              | 2 --
 pkgs/by-name/fs/fsearch/package.nix           | 5 -----
 pkgs/by-name/ht/httraqt/package.nix           | 3 ---
 pkgs/by-name/st/stupidterm/package.nix        | 2 +-
 pkgs/by-name/ta/tana/package.nix              | 3 +--
 pkgs/by-name/ti/ticktick/package.nix          | 2 +-
 pkgs/by-name/ti/timeular/package.nix          | 4 ++--
 8 files changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/al/alsa-scarlett-gui/package.nix b/pkgs/by-name/al/alsa-scarlett-gui/package.nix
index e96089a715c6..512be638d70b 100644
--- a/pkgs/by-name/al/alsa-scarlett-gui/package.nix
+++ b/pkgs/by-name/al/alsa-scarlett-gui/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/alsa-scarlett-gui --prefix PATH : ${lib.makeBinPath [ alsa-utils ]}
 
     substituteInPlace $out/share/applications/vu.b4.alsa-scarlett-gui.desktop \
-      --replace-fail "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/alsa-scarlett-gui"
+      --replace-fail "Exec=/bin/alsa-scarlett-gui" "Exec=alsa-scarlett-gui"
   '';
 
   # causes redefinition of _FORTIFY_SOURCE
diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 6d8efb1d6395..47a8e66f11b4 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -144,8 +144,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/Cemu $out/bin/cemu
 
     mkdir -p $out/share/applications
-    substitute ../dist/linux/info.cemu.Cemu.desktop $out/share/applications/info.cemu.Cemu.desktop \
-      --replace "Exec=Cemu" "Exec=$out/bin/Cemu"
 
     install -Dm644 ../dist/linux/info.cemu.Cemu.metainfo.xml -t $out/share/metainfo
     install -Dm644 ../src/resource/logo_icon.png $out/share/icons/hicolor/128x128/apps/info.cemu.Cemu.png
diff --git a/pkgs/by-name/fs/fsearch/package.nix b/pkgs/by-name/fs/fsearch/package.nix
index d0f680af21ff..bfe096c17c00 100644
--- a/pkgs/by-name/fs/fsearch/package.nix
+++ b/pkgs/by-name/fs/fsearch/package.nix
@@ -41,11 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     icu
   ];
 
-  preFixup = ''
-    substituteInPlace $out/share/applications/io.github.cboxdoerfer.FSearch.desktop \
-      --replace "Exec=fsearch" "Exec=$out/bin/fsearch"
-  '';
-
   meta = {
     description = "Fast file search utility for Unix-like systems based on GTK+3";
     homepage = "https://github.com/cboxdoerfer/fsearch.git";
diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
index 4accd79bbaf8..b19aedb02a69 100644
--- a/pkgs/by-name/ht/httraqt/package.nix
+++ b/pkgs/by-name/ht/httraqt/package.nix
@@ -43,9 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace distribution/posix/CMakeLists.txt \
       --replace-fail /usr/share $out/share
 
-    substituteInPlace desktop/httraqt.desktop \
-      --replace-fail Exec=httraqt Exec=$out/bin/httraqt
-
     substituteInPlace sources/main/httraqt.cpp \
       --replace-fail /usr/share/httraqt/ $out/share/httraqt
   '';
diff --git a/pkgs/by-name/st/stupidterm/package.nix b/pkgs/by-name/st/stupidterm/package.nix
index 749ffdb8c2eb..30c994098308 100644
--- a/pkgs/by-name/st/stupidterm/package.nix
+++ b/pkgs/by-name/st/stupidterm/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     install -D -m 644 stupidterm.ini $out/share/stupidterm/stupidterm.ini
 
     substituteInPlace $out/share/applications/stupidterm.desktop \
-      --replace "Exec=st" "Exec=$out/bin/stupidterm"
+      --replace-fail "Exec=st" "Exec=stupidterm"
   '';
 
   passthru.tests.test = nixosTests.terminal-emulators.stupidterm;
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index be2bf57223d9..87fd8896db35 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -96,8 +96,7 @@ stdenv.mkDerivation {
 
   postFixup = ''
     substituteInPlace $out/share/applications/tana.desktop \
-      --replace "Exec=tana" "Exec=$out/bin/tana" \
-      --replace "Name=tana" "Name=Tana"
+      --replace-fail "Name=tana" "Name=Tana"
   '';
 
   meta = {
diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index a76980ddd4c1..6df1e0591f51 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -sf "$out/opt/ticktick/ticktick" "$out/bin/ticktick"
 
     substituteInPlace "$out/share/applications/ticktick.desktop" \
-      --replace "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/ticktick"
+      --replace-fail "Exec=/opt/TickTick/ticktick" "Exec=ticktick"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/ti/timeular/package.nix b/pkgs/by-name/ti/timeular/package.nix
index 56030cabfc59..78b361262b43 100644
--- a/pkgs/by-name/ti/timeular/package.nix
+++ b/pkgs/by-name/ti/timeular/package.nix
@@ -17,7 +17,7 @@ let
     inherit pname version src;
   };
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
@@ -26,7 +26,7 @@ appimageTools.wrapType2 rec {
     install -m 444 -D ${appimageContents}/timeular.desktop $out/share/applications/timeular.desktop
     install -m 444 -D ${appimageContents}/timeular.png $out/share/icons/hicolor/512x512/apps/timeular.png
     substituteInPlace $out/share/applications/timeular.desktop \
-      --replace "Exec=AppRun --no-sandbox %U" "Exec=$out/bin/${pname}"
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=timeular"
   '';
 
   meta = {
