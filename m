From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fltrator: move to by-name/
Date: Sat, 03 Jan 2026 20:36:08 +0000
Message-ID: <476694.patch.12fced4f0ebb@nixpkgs.nixlore.dev>
In-Reply-To: <476694@nixpkgs.nixlore.dev>
References: <476694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476694/commits/12fced4f0ebb159fa2b382bb6f863bb40916169b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fltrator/package.nix | 64 ++++++++++++++++++++++++++++
 pkgs/games/fltrator/default.nix      | 64 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 --
 3 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/fl/fltrator/package.nix
 delete mode 100644 pkgs/games/fltrator/default.nix

diff --git a/pkgs/by-name/fl/fltrator/package.nix b/pkgs/by-name/fl/fltrator/package.nix
new file mode 100644
index 000000000000..2550702f516c
--- /dev/null
+++ b/pkgs/by-name/fl/fltrator/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  fltk-minimal,
+  which,
+  libjpeg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fltrator";
+  version = "2.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/fltrator/fltrator-${finalAttrs.version}-code.zip";
+    sha256 = "125aqq1sfrm0c9cm6gyylwdmc8xrb0rjf563xvw7q28sdbl6ayp7";
+  };
+
+  buildInputs = [
+    fltk-minimal
+    libjpeg
+  ];
+  nativeBuildInputs = [
+    unzip
+    which
+  ];
+
+  postPatch = ''
+    substituteInPlace src/fltrator.cxx\
+      --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
+    substituteInPlace src/fltrator-landscape.cxx\
+      --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
+    substituteInPlace rsc/fltrator.desktop \
+      --replace 'Exec=fltrator' "Exec=$out/bin/fltrator"
+  '';
+
+  dontAddPrefix = true;
+
+  makeFlags = [
+    "HOME=$(out)"
+    "RSC_PATH=$(out)/fltrator"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    cp rsc/fltrator.desktop $out/share/applications
+    mkdir -p $out/share/icons/hicolor/128x128/apps/
+    cp rsc/fltrator-128.png $out/share/icons/hicolor/128x128/apps/fltrator2.png
+  '';
+
+  meta = {
+    description = "Simple retro style arcade side-scroller game";
+    longDescription = ''
+      FLTrator is a simple retro style arcade side-scroller game in which you steer a spaceship through a landscape with hostile rockets and other obstacles.
+      It has ten different levels and a level editor to create new levels or modify the existing.
+    ''; # from https://libregamewiki.org/FLTrator
+    homepage = "https://fltrator.sourceforge.net/";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.marius851000 ];
+    license = lib.licenses.gpl3;
+  };
+
+})
diff --git a/pkgs/games/fltrator/default.nix b/pkgs/games/fltrator/default.nix
deleted file mode 100644
index 63d80f7b34f2..000000000000
--- a/pkgs/games/fltrator/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  fltk,
-  which,
-  libjpeg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fltrator";
-  version = "2.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fltrator/fltrator-${version}-code.zip";
-    sha256 = "125aqq1sfrm0c9cm6gyylwdmc8xrb0rjf563xvw7q28sdbl6ayp7";
-  };
-
-  buildInputs = [
-    fltk
-    libjpeg
-  ];
-  nativeBuildInputs = [
-    unzip
-    which
-  ];
-
-  postPatch = ''
-    substituteInPlace src/fltrator.cxx\
-      --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
-    substituteInPlace src/fltrator-landscape.cxx\
-      --replace 'home += "fltrator/"' "home = \"$out/fltrator/\""
-    substituteInPlace rsc/fltrator.desktop \
-      --replace 'Exec=fltrator' "Exec=$out/bin/fltrator"
-  '';
-
-  dontAddPrefix = true;
-
-  makeFlags = [
-    "HOME=$(out)"
-    "RSC_PATH=$(out)/fltrator"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share/applications
-    cp rsc/fltrator.desktop $out/share/applications
-    mkdir -p $out/share/icons/hicolor/128x128/apps/
-    cp rsc/fltrator-128.png $out/share/icons/hicolor/128x128/apps/fltrator2.png
-  '';
-
-  meta = {
-    description = "Simple retro style arcade side-scroller game";
-    longDescription = ''
-      FLTrator is a simple retro style arcade side-scroller game in which you steer a spaceship through a landscape with hostile rockets and other obstacles.
-      It has ten different levels and a level editor to create new levels or modify the existing.
-    ''; # from https://libregamewiki.org/FLTrator
-    homepage = "https://fltrator.sourceforge.net/";
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.marius851000 ];
-    license = lib.licenses.gpl3;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e641a167e423..eb10719e81a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12595,10 +12595,6 @@ with pkgs;
     d2x-rebirth-full
     ;
 
-  fltrator = callPackage ../games/fltrator {
-    fltk = fltk-minimal;
-  };
-
   factorio = callPackage ../by-name/fa/factorio/package.nix { releaseType = "alpha"; };
 
   factorio-experimental = factorio.override {
