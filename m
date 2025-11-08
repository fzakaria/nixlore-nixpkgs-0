From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odamex: 0.9.5 -> 11.1.1
Date: Sat, 08 Nov 2025 01:13:19 +0000
Message-ID: <459626.patch.03430ca4d3cb@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626/commits/03430ca4d3cb806267aacf821f26b2beb25ca0c8
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add eljamm to maintainers
- Use finalAttrs
- Add update script
- Add desktop files
---
 pkgs/by-name/od/odamex/package.nix | 207 ++++++++++++++++++++++++-----
 1 file changed, 177 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index bdd7e84f33e2..876a0fe59d36 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -1,62 +1,209 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  fetchpatch,
+
   cmake,
-  pkg-config,
+  copyDesktopItems,
+  deutex,
+  makeDesktopItem,
   makeWrapper,
-  SDL,
-  SDL_mixer,
-  SDL_net,
+  pkg-config,
+  wrapGAppsHook3,
+
+  SDL2,
+  SDL2_mixer,
+  SDL2_net,
+  alsa-lib,
+  cpptrace,
+  curl,
+  expat,
+  fltk,
+  libdwarf,
+  libselinux,
+  libsepol,
+  libsysprof-capture,
+  libuuid,
+  libxdmcp,
+  libxkbcommon,
+  pcre2,
+  portmidi,
+  wayland-scanner,
+  waylandpp,
   wxGTK32,
+  xorg,
+  zstd,
+
+  nix-update-script,
+
+  withX11 ? stdenv.hostPlatform.isLinux,
+  withWayland ? stdenv.hostPlatform.isLinux,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "odamex";
-  version = "0.9.5";
+  version = "11.1.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
-    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
+  src = fetchFromGitHub {
+    owner = "odamex";
+    repo = "odamex";
+    tag = finalAttrs.version;
+    hash = "sha256-UUUavIaU65vU80Bp2cVjHg8IubpA6qMqZmDYvTDjfEw=";
+    fetchSubmodules = true;
   };
 
+  patches = [
+    # fix file-open panel on Darwin
+    # https://github.com/odamex/odamex/pull/1402
+    # TODO: remove on next release
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/odamex/odamex/pull/1402.patch";
+      hash = "sha256-JrcQ0rYkaFP5aKNWeXbrY2TN4r8nHpue19qajNXJXg4=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
-    pkg-config
+    copyDesktopItems
+    deutex
     makeWrapper
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    SDL
-    SDL_mixer
-    SDL_net
+    SDL2
+    SDL2_mixer
+    SDL2_net
+    cpptrace
+    curl
+    expat
+    fltk
+    libdwarf
+    libsysprof-capture
+    pcre2
+    portmidi
     wxGTK32
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libselinux
+    libuuid
+    libxdmcp
+    libsepol
+  ]
+  ++ lib.optionals withX11 [
+    xorg.libX11
+    xorg.xorgproto
+  ]
+  ++ lib.optionals withWayland [
+    libxkbcommon
+    wayland-scanner
+    waylandpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_INTERNAL_CPPTRACE" false)
+    (lib.cmakeFeature "ODAMEX_INSTALL_BINDIR" "$ODAMEX_BINDIR") # set by wrapper
   ];
 
   installPhase = ''
     runHook preInstall
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/{Applications,bin}
-        mv odalaunch/odalaunch.app $out/Applications
-        makeWrapper $out/{Applications/odalaunch.app/Contents/MacOS,bin}/odalaunch
-      ''
-    else
-      ''
-        make install
-      ''
-  )
-  + ''
+
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        # bash
+        ''
+          mkdir -p $out/{Applications,bin}
+
+          mv client odamex
+          for name in odamex odalaunch; do
+            contents="Applications/$name.app/Contents/MacOS"
+            mv $name/*.app $out/Applications
+            makeWrapper $out/{"$contents",bin}/"$name" \
+              --set ODAMEX_BINDIR "${placeholder "out"}/Applications"
+          done
+
+          cp server/odasrv $out/Applications
+          ln -s $out/Applications/odamex.app/Contents/MacOS/odamex.wad $out/Applications
+          makeWrapper $out/{Applications,bin}/odasrv
+        ''
+      else
+        # bash
+        ''
+          make install
+
+          # copy desktop file icons
+          for name in odamex odalaunch odasrv; do
+            for size in 96 128 256 512; do
+              install -Dm644 ../media/icon_"$name"_"$size".png \
+                $out/share/icons/hicolor/"$size"x"$size"/"$name".png
+            done
+
+            install -Dm644 ../media/icon_"$name"_128.png \
+              $out/share/pixmaps/"$name".png
+          done
+        ''
+    }
+
     runHook postInstall
   '';
 
+  preFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    gappsWrapperArgs+=(
+      --set ODAMEX_BINDIR "${placeholder "out"}/bin"
+    )
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "odamex";
+      icon = "odamex";
+      exec = "odamex";
+      desktopName = "Odamex Client";
+      comment = "A Doom multiplayer game engine";
+      categories = [
+        "ActionGame"
+        "Game"
+        "Shooter"
+      ];
+    })
+    (makeDesktopItem {
+      name = "odalaunch";
+      icon = "odalaunch";
+      exec = "odalaunch";
+      desktopName = "Odamex Launcher";
+      comment = "Server Browser for Odamex";
+      categories = [
+        "ActionGame"
+        "Game"
+        "Shooter"
+      ];
+    })
+    (makeDesktopItem {
+      name = "odasrv";
+      icon = "odasrv";
+      exec = "odasrv";
+      desktopName = "Odamex Server";
+      comment = "Run an Odamex game server";
+      categories = [
+        "Network"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "http://odamex.net/";
     description = "Client/server port for playing old-school Doom online";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    mainProgram = "odalaunch";
   };
-}
+})
