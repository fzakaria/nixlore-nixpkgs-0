From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] koboredux: move to by-name/
Date: Fri, 24 Oct 2025 23:58:15 +0000
Message-ID: <455402.patch.cd8c6695597c@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/cd8c6695597caef06e32f156802b8e7c85c28383
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboredux/package.nix | 106 +++++++++++++++++++++++++
 pkgs/games/koboredux/default.nix      | 107 --------------------------
 pkgs/top-level/all-packages.nix       |   5 +-
 3 files changed, 107 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/ko/koboredux/package.nix
 delete mode 100644 pkgs/games/koboredux/default.nix

diff --git a/pkgs/by-name/ko/koboredux/package.nix b/pkgs/by-name/ko/koboredux/package.nix
new file mode 100644
index 000000000000..e51cf8a042e9
--- /dev/null
+++ b/pkgs/by-name/ko/koboredux/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  requireFile,
+  cmake,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  audiality2,
+  useProprietaryAssets ? true,
+}:
+
+let
+  inherit (lib)
+    licenses
+    maintainers
+    optional
+    optionalString
+    platforms
+    ;
+
+  pname = "koboredux";
+  version = "0.7.5.1";
+
+  main_src = fetchFromGitHub {
+    owner = "olofson";
+    repo = "koboredux";
+    tag = "v${version}";
+    sha256 = "09h9r65z8bar2z89s09j6px0gdq355kjf38rmd85xb2aqwnm6xig";
+  };
+
+  assets_src = requireFile {
+    name = "koboredux-${version}-Linux.tar.bz2";
+    sha256 = "11bmicx9i11m4c3dp19jsql0zy4rjf5a28x4hd2wl8h3bf8cdgav";
+    message = ''
+      Please purchase the game on https://olofson.itch.io/kobo-redux
+      and download the Linux build.
+
+      Once you have downloaded the file, please use the following command
+      and re-run the installation:
+
+      nix-prefetch-url file://\$PWD/koboredux-${version}-Linux.tar.bz2
+
+      Alternatively, install the "koboredux-free" package, which replaces the
+      proprietary assets with a placeholder theme.
+    '';
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  inherit pname version;
+
+  src = [ main_src ] ++ optional useProprietaryAssets assets_src;
+
+  sourceRoot = main_src.name;
+
+  # Fix clang build
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/olofson/koboredux/commit/cf92b8a61d002ccaa9fbcda7a96dab08a681dee4.patch";
+      sha256 = "0dwhvis7ghf3mgzjd2rwn8hk3ndlgfwwcqaq581yc5rwd73v6vw4";
+    })
+  ];
+
+  postPatch = optionalString useProprietaryAssets ''
+    cp -r ../koboredux-${version}-Linux/sfx/redux data/sfx/
+    cp -r ../koboredux-${version}-Linux/gfx/redux data/gfx/
+    cp -r ../koboredux-${version}-Linux/gfx/redux_fullscreen data/gfx/
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    audiality2
+  ];
+
+  meta = {
+    description =
+      "Frantic 80's style 2D shooter, similar to XKobo and Kobo Deluxe"
+      + optionalString (!useProprietaryAssets) " (built without proprietary assets)";
+    mainProgram = "kobord";
+    longDescription = ''
+      Kobo Redux is a frantic 80's style 2D shooter, inspired by the look and
+      feel of 90's arcade cabinets. The gameplay is fast and unforgiving,
+      although with less of the frustrating quirkiness of the actual games
+      of the 80's. A true challenge in the spirit of the arcade era!
+    ''
+    + optionalString (!useProprietaryAssets) ''
+
+      This version replaces the official proprietary assets with placeholders.
+      For the full experience, consider installing "koboredux" instead.
+    '';
+    homepage = "https://olofson.itch.io/kobo-redux";
+    license = with licenses; if useProprietaryAssets then unfree else gpl2Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/games/koboredux/default.nix b/pkgs/games/koboredux/default.nix
deleted file mode 100644
index d694266934cf..000000000000
--- a/pkgs/games/koboredux/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  requireFile,
-  cmake,
-  pkg-config,
-  SDL2,
-  SDL2_image,
-  audiality2,
-  useProprietaryAssets ? true,
-}:
-
-let
-  inherit (lib)
-    and
-    licenses
-    maintainers
-    optional
-    optionalString
-    platforms
-    ;
-
-  pname = "koboredux";
-  version = "0.7.5.1";
-
-  main_src = fetchFromGitHub {
-    owner = "olofson";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "09h9r65z8bar2z89s09j6px0gdq355kjf38rmd85xb2aqwnm6xig";
-  };
-
-  assets_src = requireFile {
-    name = "koboredux-${version}-Linux.tar.bz2";
-    sha256 = "11bmicx9i11m4c3dp19jsql0zy4rjf5a28x4hd2wl8h3bf8cdgav";
-    message = ''
-      Please purchase the game on https://olofson.itch.io/kobo-redux
-      and download the Linux build.
-
-      Once you have downloaded the file, please use the following command
-      and re-run the installation:
-
-      nix-prefetch-url file://\$PWD/koboredux-${version}-Linux.tar.bz2
-
-      Alternatively, install the "koboredux-free" package, which replaces the
-      proprietary assets with a placeholder theme.
-    '';
-  };
-
-in
-
-stdenv.mkDerivation rec {
-  inherit pname version;
-
-  src = [ main_src ] ++ optional useProprietaryAssets assets_src;
-
-  sourceRoot = main_src.name;
-
-  # Fix clang build
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/olofson/koboredux/commit/cf92b8a61d002ccaa9fbcda7a96dab08a681dee4.patch";
-      sha256 = "0dwhvis7ghf3mgzjd2rwn8hk3ndlgfwwcqaq581yc5rwd73v6vw4";
-    })
-  ];
-
-  postPatch = optionalString useProprietaryAssets ''
-    cp -r ../koboredux-${version}-Linux/sfx/redux data/sfx/
-    cp -r ../koboredux-${version}-Linux/gfx/redux data/gfx/
-    cp -r ../koboredux-${version}-Linux/gfx/redux_fullscreen data/gfx/
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_image
-    audiality2
-  ];
-
-  meta = {
-    description =
-      "Frantic 80's style 2D shooter, similar to XKobo and Kobo Deluxe"
-      + optionalString (!useProprietaryAssets) " (built without proprietary assets)";
-    mainProgram = "kobord";
-    longDescription = ''
-      Kobo Redux is a frantic 80's style 2D shooter, inspired by the look and
-      feel of 90's arcade cabinets. The gameplay is fast and unforgiving,
-      although with less of the frustrating quirkiness of the actual games
-      of the 80's. A true challenge in the spirit of the arcade era!
-    ''
-    + optionalString (!useProprietaryAssets) ''
-
-      This version replaces the official proprietary assets with placeholders.
-      For the full experience, consider installing "koboredux" instead.
-    '';
-    homepage = "https://olofson.itch.io/kobo-redux";
-    license = with licenses; if useProprietaryAssets then unfree else gpl2Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 229a9935b59c..4bd59a5e2e39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13125,7 +13125,6 @@ with pkgs;
 
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
-
   inherit (callPackages ../by-name/dx/dxx-rebirth/assets.nix { })
     descent1-assets
     descent2-assets
@@ -13215,9 +13214,7 @@ with pkgs;
     backend = "tensorrt";
   };
 
-  koboredux = callPackage ../games/koboredux { };
-
-  koboredux-free = callPackage ../games/koboredux {
+  koboredux-free = callPackage ../by-name/ko/koboredux/package.nix {
     useProprietaryAssets = false;
   };
 
