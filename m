From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] dxx-rebirth: move to by-name/
Date: Fri, 24 Oct 2025 23:58:13 +0000
Message-ID: <455402.patch.745401b28a85@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/745401b28a852b2c9e34dfc0112d6b97e688267d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxx-rebirth/assets.nix  | 64 +++++++++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/full.nix    | 42 ++++++++++++++
 pkgs/by-name/dx/dxx-rebirth/package.nix | 74 +++++++++++++++++++++++++
 pkgs/games/dxx-rebirth/assets.nix       | 64 ---------------------
 pkgs/games/dxx-rebirth/default.nix      | 74 -------------------------
 pkgs/games/dxx-rebirth/full.nix         | 42 --------------
 pkgs/top-level/all-packages.nix         |  5 +-
 7 files changed, 182 insertions(+), 183 deletions(-)
 create mode 100644 pkgs/by-name/dx/dxx-rebirth/assets.nix
 create mode 100644 pkgs/by-name/dx/dxx-rebirth/full.nix
 create mode 100644 pkgs/by-name/dx/dxx-rebirth/package.nix
 delete mode 100644 pkgs/games/dxx-rebirth/assets.nix
 delete mode 100644 pkgs/games/dxx-rebirth/default.nix
 delete mode 100644 pkgs/games/dxx-rebirth/full.nix

diff --git a/pkgs/by-name/dx/dxx-rebirth/assets.nix b/pkgs/by-name/dx/dxx-rebirth/assets.nix
new file mode 100644
index 000000000000..fb37b540068e
--- /dev/null
+++ b/pkgs/by-name/dx/dxx-rebirth/assets.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  gogUnpackHook,
+}:
+
+let
+  generic =
+    ver: source:
+    let
+      pname = "descent${toString ver}";
+    in
+    stdenv.mkDerivation rec {
+      name = "${pname}-assets-${version}";
+      version = "2.0.0.7";
+
+      src = requireFile rec {
+        name = "setup_descent12_${version}.exe";
+        sha256 = "1r1drbfda6czg21f9qqiiwgnkpszxgmcn5bafp5ljddh34swkn3f";
+        message = ''
+          While the Descent ${toString ver} game engine is free, the game assets are not.
+
+          Please purchase the game on gog.com and download the Windows installer.
+
+          Once you have downloaded the file, please use the following command and re-run the
+          installation:
+
+          nix-prefetch-url file://\$PWD/${name}
+        '';
+      };
+
+      nativeBuildInputs = [ gogUnpackHook ];
+
+      dontBuild = true;
+      dontFixup = true;
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/share/{games/${pname},doc/${pname}/examples}
+        pushd "app/${source}"
+        mv dosbox*.conf $out/share/doc/${pname}/examples
+        mv *.txt *.pdf  $out/share/doc/${pname}
+        cp -r * $out/share/games/descent${toString ver}
+        popd
+
+        runHook postInstall
+      '';
+
+      meta = with lib; {
+        description = "Descent ${toString ver} assets from GOG";
+        homepage = "https://www.dxx-rebirth.com/";
+        license = licenses.unfree;
+        maintainers = with maintainers; [ peterhoeg ];
+        hydraPlatforms = [ ];
+      };
+    };
+
+in
+{
+  descent1-assets = generic 1 "descent";
+  descent2-assets = generic 2 "descent 2";
+}
diff --git a/pkgs/by-name/dx/dxx-rebirth/full.nix b/pkgs/by-name/dx/dxx-rebirth/full.nix
new file mode 100644
index 000000000000..1bffa245449b
--- /dev/null
+++ b/pkgs/by-name/dx/dxx-rebirth/full.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  dxx-rebirth,
+  descent1-assets,
+  descent2-assets,
+}:
+
+let
+  generic =
+    ver: assets:
+    stdenv.mkDerivation {
+      name = "d${toString ver}x-rebirth-full-${assets.version}";
+
+      nativeBuildInputs = [ makeWrapper ];
+
+      buildCommand = ''
+        mkdir -p $out/bin
+
+        makeWrapper ${dxx-rebirth}/bin/d${toString ver}x-rebirth $out/bin/descent${toString ver} \
+          --add-flags "-hogdir ${assets}/share/games/descent${toString ver}"
+      '';
+
+      meta = with lib; {
+        description = "Descent ${toString ver} using the DXX-Rebirth project engine and game assets from GOG";
+        homepage = "https://www.dxx-rebirth.com/";
+        license = with licenses; [
+          free
+          unfree
+        ];
+        maintainers = with maintainers; [ peterhoeg ];
+        platforms = with platforms; linux;
+        hydraPlatforms = [ ];
+      };
+    };
+
+in
+{
+  d1x-rebirth-full = generic 1 descent1-assets;
+  d2x-rebirth-full = generic 2 descent2-assets;
+}
diff --git a/pkgs/by-name/dx/dxx-rebirth/package.nix b/pkgs/by-name/dx/dxx-rebirth/package.nix
new file mode 100644
index 000000000000..8d52835a5457
--- /dev/null
+++ b/pkgs/by-name/dx/dxx-rebirth/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  scons,
+  pkg-config,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  libGLU,
+  libGL,
+  libpng,
+  physfs,
+  unstableGitUpdater,
+}:
+
+let
+  music = fetchurl {
+    url = "https://www.dxx-rebirth.com/download/dxx/res/d2xr-sc55-music.dxa";
+    sha256 = "05mz77vml396mff43dbs50524rlm4fyds6widypagfbh5hc55qdc";
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "dxx-rebirth";
+  version = "0.60.0-beta2-unstable-2025-05-24";
+
+  src = fetchFromGitHub {
+    owner = "dxx-rebirth";
+    repo = "dxx-rebirth";
+    rev = "7a84b3f307ac6f72fd440e55b149d7c2c942dfaf";
+    hash = "sha256-b3rMitf2kw8y0EXwxeKKB8bqzCUaIaMQmpV1gtdcLis=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    scons
+  ];
+
+  buildInputs = [
+    libGLU
+    libGL
+    libpng
+    physfs
+    SDL2
+    SDL2_image
+    SDL2_mixer
+  ];
+
+  enableParallelBuilding = true;
+
+  sconsFlags = [ "sdl2=1" ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-format-nonliteral"
+    "-Wno-format-truncation"
+  ];
+
+  postInstall = ''
+    install -Dm644 ${music} $out/share/games/dxx-rebirth/${music.name}
+    install -Dm644 -t $out/share/doc/dxx-rebirth *.txt
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Source Port of the Descent 1 and 2 engines";
+    homepage = "https://www.dxx-rebirth.com/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/dxx-rebirth/assets.nix b/pkgs/games/dxx-rebirth/assets.nix
deleted file mode 100644
index fb37b540068e..000000000000
--- a/pkgs/games/dxx-rebirth/assets.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  requireFile,
-  gogUnpackHook,
-}:
-
-let
-  generic =
-    ver: source:
-    let
-      pname = "descent${toString ver}";
-    in
-    stdenv.mkDerivation rec {
-      name = "${pname}-assets-${version}";
-      version = "2.0.0.7";
-
-      src = requireFile rec {
-        name = "setup_descent12_${version}.exe";
-        sha256 = "1r1drbfda6czg21f9qqiiwgnkpszxgmcn5bafp5ljddh34swkn3f";
-        message = ''
-          While the Descent ${toString ver} game engine is free, the game assets are not.
-
-          Please purchase the game on gog.com and download the Windows installer.
-
-          Once you have downloaded the file, please use the following command and re-run the
-          installation:
-
-          nix-prefetch-url file://\$PWD/${name}
-        '';
-      };
-
-      nativeBuildInputs = [ gogUnpackHook ];
-
-      dontBuild = true;
-      dontFixup = true;
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out/share/{games/${pname},doc/${pname}/examples}
-        pushd "app/${source}"
-        mv dosbox*.conf $out/share/doc/${pname}/examples
-        mv *.txt *.pdf  $out/share/doc/${pname}
-        cp -r * $out/share/games/descent${toString ver}
-        popd
-
-        runHook postInstall
-      '';
-
-      meta = with lib; {
-        description = "Descent ${toString ver} assets from GOG";
-        homepage = "https://www.dxx-rebirth.com/";
-        license = licenses.unfree;
-        maintainers = with maintainers; [ peterhoeg ];
-        hydraPlatforms = [ ];
-      };
-    };
-
-in
-{
-  descent1-assets = generic 1 "descent";
-  descent2-assets = generic 2 "descent 2";
-}
diff --git a/pkgs/games/dxx-rebirth/default.nix b/pkgs/games/dxx-rebirth/default.nix
deleted file mode 100644
index a0186148e404..000000000000
--- a/pkgs/games/dxx-rebirth/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  scons,
-  pkg-config,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  libGLU,
-  libGL,
-  libpng,
-  physfs,
-  unstableGitUpdater,
-}:
-
-let
-  music = fetchurl {
-    url = "https://www.dxx-rebirth.com/download/dxx/res/d2xr-sc55-music.dxa";
-    sha256 = "05mz77vml396mff43dbs50524rlm4fyds6widypagfbh5hc55qdc";
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "dxx-rebirth";
-  version = "0.60.0-beta2-unstable-2025-05-24";
-
-  src = fetchFromGitHub {
-    owner = "dxx-rebirth";
-    repo = "dxx-rebirth";
-    rev = "7a84b3f307ac6f72fd440e55b149d7c2c942dfaf";
-    hash = "sha256-b3rMitf2kw8y0EXwxeKKB8bqzCUaIaMQmpV1gtdcLis=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    scons
-  ];
-
-  buildInputs = [
-    libGLU
-    libGL
-    libpng
-    physfs
-    SDL2
-    SDL2_image
-    SDL2_mixer
-  ];
-
-  enableParallelBuilding = true;
-
-  sconsFlags = [ "sdl2=1" ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-format-nonliteral"
-    "-Wno-format-truncation"
-  ];
-
-  postInstall = ''
-    install -Dm644 ${music} $out/share/games/dxx-rebirth/${music.name}
-    install -Dm644 -t $out/share/doc/dxx-rebirth *.txt
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "Source Port of the Descent 1 and 2 engines";
-    homepage = "https://www.dxx-rebirth.com/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/games/dxx-rebirth/full.nix b/pkgs/games/dxx-rebirth/full.nix
deleted file mode 100644
index 1bffa245449b..000000000000
--- a/pkgs/games/dxx-rebirth/full.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  dxx-rebirth,
-  descent1-assets,
-  descent2-assets,
-}:
-
-let
-  generic =
-    ver: assets:
-    stdenv.mkDerivation {
-      name = "d${toString ver}x-rebirth-full-${assets.version}";
-
-      nativeBuildInputs = [ makeWrapper ];
-
-      buildCommand = ''
-        mkdir -p $out/bin
-
-        makeWrapper ${dxx-rebirth}/bin/d${toString ver}x-rebirth $out/bin/descent${toString ver} \
-          --add-flags "-hogdir ${assets}/share/games/descent${toString ver}"
-      '';
-
-      meta = with lib; {
-        description = "Descent ${toString ver} using the DXX-Rebirth project engine and game assets from GOG";
-        homepage = "https://www.dxx-rebirth.com/";
-        license = with licenses; [
-          free
-          unfree
-        ];
-        maintainers = with maintainers; [ peterhoeg ];
-        platforms = with platforms; linux;
-        hydraPlatforms = [ ];
-      };
-    };
-
-in
-{
-  d1x-rebirth-full = generic 1 descent1-assets;
-  d2x-rebirth-full = generic 2 descent2-assets;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e2ff27b154b..e5ba669cde58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13127,14 +13127,13 @@ with pkgs;
 
   dfhack = dwarf-fortress-packages.dwarf-fortress-full;
 
-  dxx-rebirth = callPackage ../games/dxx-rebirth { };
 
-  inherit (callPackages ../games/dxx-rebirth/assets.nix { })
+  inherit (callPackages ../by-name/dx/dxx-rebirth/assets.nix { })
     descent1-assets
     descent2-assets
     ;
 
-  inherit (callPackages ../games/dxx-rebirth/full.nix { })
+  inherit (callPackages ../by-name/dx/dxx-rebirth/full.nix { })
     d1x-rebirth-full
     d2x-rebirth-full
     ;
