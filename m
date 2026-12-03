From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sgt-puzzles: add darwin support
Date: Thu, 03 Dec 2026 13:59:10 +0000
Message-ID: <597065.patch.a89579eb08a5@nixpkgs.nixlore.dev>
In-Reply-To: <597065@nixpkgs.nixlore.dev>
References: <597065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597065/commits/a89579eb08a5c965ebe8c93cc6080eb138cc725f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sg/sgt-puzzles/package.nix | 79 +++++++++++++++----------
 1 file changed, 49 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/sg/sgt-puzzles/package.nix b/pkgs/by-name/sg/sgt-puzzles/package.nix
index dd19f64e5ab1..2cf107397d5d 100644
--- a/pkgs/by-name/sg/sgt-puzzles/package.nix
+++ b/pkgs/by-name/sg/sgt-puzzles/package.nix
@@ -7,6 +7,7 @@
   libx11,
   cmake,
   imagemagick,
+  makeWrapper,
   pkg-config,
   perl,
   wrapGAppsHook3,
@@ -30,50 +31,68 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-dXbx6C5/uu0S1FxfOLJ8TjdoJ/IW9VjEsRfJ8VIHHCE=";
   };
 
+  # Build for the host platform only, with the default deployment target
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace cmake/platforms/osx.cmake \
+      --replace-fail "set(CMAKE_OSX_DEPLOYMENT_TARGET 10.6)" "" \
+      --replace-fail "set(CMAKE_OSX_ARCHITECTURES arm64 x86_64)" ""
+  '';
+
   nativeBuildInputs = [
     cmake
+    halibut # For help pages
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     desktop-file-utils
     imagemagick
     perl
     pkg-config
     wrapGAppsHook3
-    halibut # For help pages
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeWrapper
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString isMobile "-DSTYLUS_BASED";
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
     libx11
   ];
 
-  postInstall = ''
-    for i in  $(basename -s $out/bin/*); do
-
-      ln -s $out/bin/$i $out/bin/sgt-puzzle-$i
-      install -Dm644 icons/$i-96d24.png -t $out/share/icons/hicolor/96x96/apps/
-
-      # Generate/validate/install .desktop files.
-      echo "[Desktop Entry]" > $i.desktop
-      desktop-file-install --dir $out/share/applications \
-        --set-key Type --set-value Application \
-        --set-key Exec --set-value $i \
-        --set-key Name --set-value $i \
-        --set-key Comment --set-value "${finalAttrs.meta.description}" \
-        --set-key Categories --set-value "Game;LogicGame;X-sgt-puzzles;" \
-        --set-key Icon --set-value $out/share/icons/hicolor/96x96/apps/$i-96d24.png \
-        $i.desktop
-    done
-
-    echo "[Desktop Entry]" > sgt-puzzles.directory
-    desktop-file-install --dir $out/share/desktop-directories \
-      --set-key Type --set-value Directory \
-      --set-key Name --set-value Puzzles \
-      --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/sgt-puzzles_map \
-      sgt-puzzles.directory
-
-    install -Dm644 ${finalAttrs.sgt-puzzles-menu} -t $out/etc/xdg/menus/applications-merged/
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      for i in  $(basename -s $out/bin/*); do
+
+        ln -s $out/bin/$i $out/bin/sgt-puzzle-$i
+        install -Dm644 icons/$i-96d24.png -t $out/share/icons/hicolor/96x96/apps/
+
+        # Generate/validate/install .desktop files.
+        echo "[Desktop Entry]" > $i.desktop
+        desktop-file-install --dir $out/share/applications \
+          --set-key Type --set-value Application \
+          --set-key Exec --set-value $i \
+          --set-key Name --set-value $i \
+          --set-key Comment --set-value "${finalAttrs.meta.description}" \
+          --set-key Categories --set-value "Game;LogicGame;X-sgt-puzzles;" \
+          --set-key Icon --set-value $out/share/icons/hicolor/96x96/apps/$i-96d24.png \
+          $i.desktop
+      done
+
+      echo "[Desktop Entry]" > sgt-puzzles.directory
+      desktop-file-install --dir $out/share/desktop-directories \
+        --set-key Type --set-value Directory \
+        --set-key Name --set-value Puzzles \
+        --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/sgt-puzzles_map \
+        sgt-puzzles.directory
+
+      install -Dm644 ${finalAttrs.sgt-puzzles-menu} -t $out/etc/xdg/menus/applications-merged/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/Puzzles.app $out/Applications/
+      makeWrapper $out/Applications/Puzzles.app/Contents/MacOS/Puzzles $out/bin/sgt-puzzles
+    '';
 
   passthru = {
     tests.sgt-puzzles = nixosTests.sgt-puzzles;
@@ -95,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
       tomfitzhenry
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/";
   };
 })
