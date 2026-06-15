From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pascube: remove
Date: Mon, 15 Jun 2026 23:40:45 +0000
Message-ID: <532126.patch.4717c96e6a51@nixpkgs.nixlore.dev>
In-Reply-To: <532126@nixpkgs.nixlore.dev>
References: <532126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532126/commits/4717c96e6a517ccd2df3c223af63855f646377ba
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pascube merged into goverlay
---
 pkgs/by-name/pa/pascube/package.nix | 83 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pascube/package.nix

diff --git a/pkgs/by-name/pa/pascube/package.nix b/pkgs/by-name/pa/pascube/package.nix
deleted file mode 100644
index 61582ef04c47..000000000000
--- a/pkgs/by-name/pa/pascube/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  clangStdenv,
-  fetchFromGitHub,
-  fpc,
-  lazarus-qt6,
-  lib,
-  libx11,
-  makeWrapper,
-  nix-update-script,
-  qt6Packages,
-  SDL2,
-  vulkan-loader,
-  zlib,
-}:
-
-clangStdenv.mkDerivation (finalAttrs: {
-  pname = "pascube";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "benjamimgois";
-    repo = "pascube";
-    tag = finalAttrs.version;
-    hash = "sha256-qKjOA5/l2trQC238WheeOzqbpltjkwksqzMtcfw7ci0=";
-  };
-
-  nativeBuildInputs = [
-    fpc
-    lazarus-qt6
-    makeWrapper
-    qt6Packages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6Packages.libqtpas
-    qt6Packages.qtbase
-    SDL2
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    clang -c -O3 -D linux -fverbose-asm -fno-builtin \
-      pasvulkan/src/lzma_c/LzmaDec.c -o pasvulkan/src/lzma_c/lzmadec_linux_x86_64.o
-    HOME=$(mktemp -d) lazbuild \
-      --lazarusdir=${lazarus-qt6}/share/lazarus \
-      --widgetset=qt6 \
-      pascube.lpi
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 pascube $out/bin/pascube
-    wrapProgram $out/bin/pascube --prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libx11
-        SDL2
-        vulkan-loader
-        zlib
-      ]
-    }
-    mkdir -p $out/share/pascube
-    cp -a assets $out/share/pascube
-    install -Dm644 data/pascube.desktop $out/share/applications/pascube.desktop
-    for sz in 128x128 256x256 512x512; do
-      install -Dm644 "data/icons/''${sz}/pascube.png" \
-        "$out/share/icons/hicolor/''${sz}/apps/pascube.png"
-    done
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Simple OpenGL spinning cube written in Pascal";
-    homepage = "https://github.com/benjamimgois/pascube";
-    changelog = "https://github.com/benjamimgois/pascube/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ RoGreat ];
-    mainProgram = "pascube";
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d55f467d73f..7ed97868e750 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1792,6 +1792,7 @@ mapAliases {
   paper-plane = throw "'paper-plane' has been removed as it is unmaintained upstream and depends on vulnerable tdlib version."; # Added 2026-02-26
   paperless-ng = throw "'paperless-ng' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2025-10-27
   parcellite = throw "'parcellite' was remove due to lack of maintenance and relying on gtk2"; # Added 2025-10-03
+  pascube = throw "pascube has been merged into goverlay"; # added 2026-06-29
   patchelfStable = throw "'patchelfStable' has been renamed to/replaced by 'patchelf'"; # Converted to throw 2025-10-27
   path-of-building = lib.warnOnInstantiate "'path-of-building' has been replaced by 'rusty-path-of-building'" rusty-path-of-building; # Added 2025-10-30
   paup = throw "'paup' has been renamed to/replaced by 'paup-cli'"; # Converted to throw 2025-10-27
