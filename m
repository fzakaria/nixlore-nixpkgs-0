From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgt-puzzles: move to by-name, modernize
Date: Sat, 11 Oct 2025 13:41:29 +0000
Message-ID: <451001.patch.4fee139917c7@nixpkgs.nixlore.dev>
In-Reply-To: <451001@nixpkgs.nixlore.dev>
References: <451001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451001/commits/4fee139917c7c6d129aa5f0bd8a6af11ef858d16
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sgt-puzzles/package.nix | 101 ++++++++++++++++++++++++
 pkgs/games/sgt-puzzles/default.nix      | 101 ------------------------
 pkgs/top-level/all-packages.nix         |   4 +-
 3 files changed, 102 insertions(+), 104 deletions(-)
 create mode 100644 pkgs/by-name/sg/sgt-puzzles/package.nix
 delete mode 100644 pkgs/games/sgt-puzzles/default.nix

diff --git a/pkgs/by-name/sg/sgt-puzzles/package.nix b/pkgs/by-name/sg/sgt-puzzles/package.nix
new file mode 100644
index 000000000000..268180b5fdda
--- /dev/null
+++ b/pkgs/by-name/sg/sgt-puzzles/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  desktop-file-utils,
+  gtk3,
+  libX11,
+  cmake,
+  imagemagick,
+  pkg-config,
+  perl,
+  wrapGAppsHook3,
+  nixosTests,
+  writeScript,
+  halibut,
+  isMobile ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sgt-puzzles";
+  version = "20250926.e00cb46";
+
+  src = fetchurl {
+    url = "http://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${finalAttrs.version}.tar.gz";
+    hash = "sha256-CsMrhYpaTRMz364kt5b/bCY67PCoYwS50Fxw8mi2QCY=";
+  };
+
+  sgt-puzzles-menu = fetchurl {
+    url = "https://raw.githubusercontent.com/gentoo/gentoo/720e614d0107e86fc1e520bac17726578186843d/games-puzzle/sgt-puzzles/files/sgt-puzzles.menu";
+    hash = "sha256-dXbx6C5/uu0S1FxfOLJ8TjdoJ/IW9VjEsRfJ8VIHHCE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    desktop-file-utils
+    imagemagick
+    perl
+    pkg-config
+    wrapGAppsHook3
+    halibut # For help pages
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString isMobile "-DSTYLUS_BASED";
+
+  buildInputs = [
+    gtk3
+    libX11
+  ];
+
+  postInstall = ''
+    for i in  $(basename -s $out/bin/*); do
+
+      ln -s $out/bin/$i $out/bin/sgt-puzzle-$i
+      install -Dm644 icons/$i-96d24.png -t $out/share/icons/hicolor/96x96/apps/
+
+      # Generate/validate/install .desktop files.
+      echo "[Desktop Entry]" > $i.desktop
+      desktop-file-install --dir $out/share/applications \
+        --set-key Type --set-value Application \
+        --set-key Exec --set-value $i \
+        --set-key Name --set-value $i \
+        --set-key Comment --set-value "${finalAttrs.meta.description}" \
+        --set-key Categories --set-value "Game;LogicGame;X-sgt-puzzles;" \
+        --set-key Icon --set-value $out/share/icons/hicolor/96x96/apps/$i-96d24.png \
+        $i.desktop
+    done
+
+    echo "[Desktop Entry]" > sgt-puzzles.directory
+    desktop-file-install --dir $out/share/desktop-directories \
+      --set-key Type --set-value Directory \
+      --set-key Name --set-value Puzzles \
+      --set-key Icon --set-value $out/share/icons/hicolor/48x48/apps/sgt-puzzles_map \
+      sgt-puzzles.directory
+
+    install -Dm644 ${finalAttrs.sgt-puzzles-menu} -t $out/etc/xdg/menus/applications-merged/
+  '';
+
+  passthru = {
+    tests.sgt-puzzles = nixosTests.sgt-puzzles;
+    updateScript = writeScript "update-sgt-puzzles" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl pcre common-updater-scripts
+
+      set -eu -o pipefail
+
+      version="$(curl -sI 'https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles.tar.gz' | grep -Fi Location: | pcregrep -o1 'puzzles-([0-9a-f.]*).tar.gz')"
+      update-source-version sgt-puzzles "$version"
+    '';
+  };
+
+  meta = {
+    description = "Simon Tatham's portable puzzle collection";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      raskin
+      tomfitzhenry
+    ];
+    platforms = lib.platforms.linux;
+    homepage = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/";
+  };
+})
diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
deleted file mode 100644
index f06da7310fda..000000000000
--- a/pkgs/games/sgt-puzzles/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  desktop-file-utils,
-  gtk3,
-  libX11,
-  cmake,
-  imagemagick,
-  pkg-config,
-  perl,
-  wrapGAppsHook3,
-  nixosTests,
-  writeScript,
-  halibut,
-  isMobile ? false,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sgt-puzzles";
-  version = "20250926.e00cb46";
-
-  src = fetchurl {
-    url = "http://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles-${version}.tar.gz";
-    hash = "sha256-CsMrhYpaTRMz364kt5b/bCY67PCoYwS50Fxw8mi2QCY=";
-  };
-
-  sgt-puzzles-menu = fetchurl {
-    url = "https://raw.githubusercontent.com/gentoo/gentoo/720e614d0107e86fc1e520bac17726578186843d/games-puzzle/sgt-puzzles/files/sgt-puzzles.menu";
-    sha256 = "088w0x9g3j8pn725ix8ny8knhdsfgjr3hpswsh9fvfkz5vlg2xkm";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    desktop-file-utils
-    imagemagick
-    perl
-    pkg-config
-    wrapGAppsHook3
-    halibut # For help pages
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString isMobile "-DSTYLUS_BASED";
-
-  buildInputs = [
-    gtk3
-    libX11
-  ];
-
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
-        --set-key Comment --set-value "${meta.description}" \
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
-    install -Dm644 ${sgt-puzzles-menu} -t $out/etc/xdg/menus/applications-merged/
-  '';
-
-  passthru = {
-    tests.sgt-puzzles = nixosTests.sgt-puzzles;
-    updateScript = writeScript "update-sgt-puzzles" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
-
-      set -eu -o pipefail
-
-      version="$(curl -sI 'https://www.chiark.greenend.org.uk/~sgtatham/puzzles/puzzles.tar.gz' | grep -Fi Location: | pcregrep -o1 'puzzles-([0-9a-f.]*).tar.gz')"
-      update-source-version sgt-puzzles "$version"
-    '';
-  };
-
-  meta = with lib; {
-    description = "Simon Tatham's portable puzzle collection";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      raskin
-      tomfitzhenry
-    ];
-    platforms = platforms.linux;
-    homepage = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fba6b31a7d2f..e19ae6b7a444 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13620,9 +13620,7 @@ with pkgs;
     lure-of-the-temptress
     ;
 
-  sgt-puzzles = callPackage ../games/sgt-puzzles { };
-
-  sgt-puzzles-mobile = callPackage ../games/sgt-puzzles {
+  sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
     isMobile = true;
   };
 
