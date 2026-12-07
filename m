From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxotron: Drop
Date: Mon, 07 Dec 2026 20:36:29 +0000
Message-ID: <598917.patch.c5f3a4997138@nixpkgs.nixlore.dev>
In-Reply-To: <598917@nixpkgs.nixlore.dev>
References: <598917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598917/commits/c5f3a49971380cadff5c31837c155a7d52bb4e93
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not actively maintained enough upstream to keep up with vulnerabilities found in its vendored version of ASSIMP.
---
 pkgs/by-name/fo/foxotron/package.nix | 114 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 2 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 pkgs/by-name/fo/foxotron/package.nix

diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
deleted file mode 100644
index 249ebbc03893..000000000000
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  unstableGitUpdater,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  zlib,
-  libx11,
-  libxrandr,
-  libxinerama,
-  libxcursor,
-  libxi,
-  libxext,
-  libGLU,
-  alsa-lib,
-  fontconfig,
-  wayland,
-  wayland-scanner,
-  libdecor,
-  libxkbcommon,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "foxotron";
-  version = "2024-09-23-unstable-2026-03-20";
-
-  src = fetchFromGitHub {
-    owner = "Gargaj";
-    repo = "Foxotron";
-    rev = "6edbf2e52e59a4206420bc667225a4e18778be76";
-    fetchSubmodules = true;
-    hash = "sha256-bqqtBXufeAncOQktpKFLkmc15p2Z8yrrGFLH62aXfj0=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "set(CMAKE_OSX_ARCHITECTURES x86_64)" ""
-  ''
-  # From glfw package
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace externals/glfw/src/wl_init.c \
-      --replace-fail '"libdecor-0.so.0"' '"${lib.getLib libdecor}/lib/libdecor-0.so.0"' \
-      --replace-fail '"libwayland-client.so.0"' '"${lib.getLib wayland}/lib/libwayland-client.so.0"' \
-      --replace-fail '"libwayland-cursor.so.0"' '"${lib.getLib wayland}/lib/libwayland-cursor.so.0"' \
-      --replace-fail '"libwayland-egl.so.1"' '"${lib.getLib wayland}/lib/libwayland-egl.so.1"' \
-      --replace-fail '"libxkbcommon.so.0"' '"${lib.getLib libxkbcommon}/lib/libxkbcommon.so.0"'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libx11
-    libxrandr
-    libxinerama
-    libxcursor
-    libxi
-    libxext
-    alsa-lib
-    fontconfig
-    libGLU
-    libxkbcommon
-    wayland
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=array-bounds"
-  ];
-
-  # error: writing 1 byte into a region of size 0
-  hardeningDisable = [ "fortify3" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib/foxotron}
-    cp -R ${lib.optionalString stdenv.hostPlatform.isDarwin "Foxotron.app/Contents/MacOS/"}Foxotron \
-      ../{config.json,Shaders,Skyboxes} $out/lib/foxotron/
-    wrapProgram $out/lib/foxotron/Foxotron \
-      --chdir "$out/lib/foxotron"
-    ln -s $out/{lib/foxotron,bin}/Foxotron
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    description = "General purpose model viewer";
-    longDescription = ''
-      ASSIMP based general purpose model viewer ("turntable") created for the
-      Revision 2021 3D Graphics Competition.
-    '';
-    homepage = "https://github.com/Gargaj/Foxotron";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = lib.platforms.all;
-    mainProgram = "Foxotron";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f307abfa871..c2bcc851f2d6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1003,6 +1003,7 @@ mapAliases {
   ); # Converted to warning 2025-10-28
   forge = throw "forge was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   forgejo-actions-runner = throw "'forgejo-actions-runner' has been renamed to/replaced by 'forgejo-runner'"; # Converted to throw 2025-10-27
+  foxotron = throw "'foxotron' has been removed. It is not actively maintained enough upstream to keep up with vulnerabilities found in its vendored version of ASSIMP."; # Added 2026-12-07
   foxtrotgps = throw "'foxtrotgps' has been removed as it depended on the deprecated GTK2 engine and the archive GNOME 2 libglade."; # Added 2026-07-23
   fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
