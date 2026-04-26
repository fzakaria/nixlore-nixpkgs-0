From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/44] e-search: drop
Date: Sun, 26 Apr 2026 12:56:40 +0000
Message-ID: <513691.patch.db0a71717be4@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/db0a71717be408244fdf36864333e8e1768e39eb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-search/package.nix | 187 ---------------------------
 pkgs/top-level/aliases.nix           |   1 +
 2 files changed, 1 insertion(+), 187 deletions(-)
 delete mode 100644 pkgs/by-name/e-/e-search/package.nix

diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
deleted file mode 100644
index 83653b900e40..000000000000
--- a/pkgs/by-name/e-/e-search/package.nix
+++ /dev/null
@@ -1,187 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  fetchzip,
-  autoPatchelfHook,
-  gitMinimal,
-  gobject-introspection,
-  makeWrapper,
-  nodejs_20,
-  pnpm_10_29_2,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  electron,
-  atk,
-  atkmm,
-  cairo,
-  cairomm,
-  gdk-pixbuf,
-  glib,
-  glibmm,
-  gtk3,
-  gtkmm3,
-  harfbuzz,
-  libsForQt5,
-  pango,
-  pangomm,
-  libxt,
-  libxtst,
-  libxrandr,
-  libx11,
-  libxcb,
-  zlib,
-  nix-update-script,
-  commandLineArgs ? "",
-}:
-
-let
-  pnpm' = pnpm_10_29_2.override { nodejs = nodejs_20; };
-  eSearch-OCR-ch = fetchzip {
-    url = "https://github.com/xushengfeng/eSearch-OCR/releases/download/4.0.0/ch.zip";
-    hash = "sha256-0NCXuy8k9/AdpK4ie49S8032u37gNhX6Jc6bOGufrV4=";
-    stripRoot = false;
-  };
-  eSearch-OCR-doc_cls = fetchurl {
-    url = "https://github.com/xushengfeng/eSearch-OCR/releases/download/8.1.0/doc_cls.onnx";
-    hash = "sha256-9VFoIq+SYnEeGX/yJKip2IT4BGpjIbdi40+MvwgsRe8=";
-  };
-  eSearch-seg = fetchurl {
-    url = "https://github.com/xushengfeng/eSearch-seg/releases/download/1.0.0/seg.onnx";
-    hash = "sha256-IJSPX4Kg7wIPjdXVmpGbeSk2y98OS+tJrIth9W+J/Q8=";
-  };
-  eSearch-migan_pipeline_v2 = fetchurl {
-    url = "https://github.com/xushengfeng/eSearch/releases/download/13.1.6/migan_pipeline_v2.onnx";
-    hash = "sha256-bx81MKGiMksZdSAYznVgiLB5c82o19iQA0rOXIpIxAs=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "e-search";
-  version = "15.2.3";
-
-  src = fetchFromGitHub {
-    owner = "xushengfeng";
-    repo = "eSearch";
-    tag = finalAttrs.version;
-    hash = "sha256-wzSspt1qJpBgw4MyiK+vhRjoybNcaaa9nWBPV0bctiM=";
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    nativeBuildInputs = [ gitMinimal ];
-    pnpm = pnpm';
-    fetcherVersion = 3;
-    hash = "sha256-gP/0WeVp+Y8QgPmAmbFt+cInX6+4oxPIYlwFpSh2hPQ=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    gobject-introspection
-    pnpmConfigHook
-    pnpm'
-    makeWrapper
-    nodejs_20
-  ];
-
-  buildInputs = [
-    atk
-    atkmm
-    cairo
-    cairomm
-    gdk-pixbuf
-    glib
-    glibmm
-    gtk3
-    gtkmm3
-    harfbuzz
-    (lib.getLib stdenv.cc.cc)
-    libsForQt5.kauth
-    libsForQt5.kcodecs
-    libsForQt5.kcompletion
-    libsForQt5.kconfigwidgets
-    libsForQt5.kcoreaddons
-    libsForQt5.kitemviews
-    libsForQt5.kjobwidgets
-    libsForQt5.kservice
-    libsForQt5.kwidgetsaddons
-    libsForQt5.kio
-    libsForQt5.qt5.qtbase
-    libsForQt5.qt5.qtnetworkauth
-    libsForQt5.qt5.qttools
-    libsForQt5.qt5.qtxmlpatterns
-    pango
-    pangomm
-    libx11
-    libxrandr
-    libxt
-    libxtst
-    libxcb
-    zlib
-  ];
-
-  env = {
-    ELECTRON_OVERRIDE_DIST_PATH = "${electron}/libexec/electron";
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-  };
-
-  preBuild = ''
-    mkdir -p assets/onnx/ppocr assets/onnx/seg assets/onnx/inpaint
-    cp --recursive --no-preserve=mode ${eSearch-OCR-ch}/* assets/onnx/ppocr
-    cp --no-preserve=mode ${eSearch-OCR-doc_cls} assets/onnx/ppocr/doc_cls.onnx
-    cp --no-preserve=mode ${eSearch-seg} assets/onnx/seg/seg.onnx
-    cp --no-preserve=mode ${eSearch-migan_pipeline_v2} assets/onnx/inpaint/migan_pipeline_v2.onnx
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    npm run build
-    npm exec electron-builder -- \
-      --linux \
-      --dir \
-      -p never \
-      --config electron-builder.config.js \
-      --config.electronDist=${electron.dist} \
-      --config.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/eSearch
-    ${
-      if stdenv.hostPlatform.isAarch64 then
-        "cp -r build/linux-arm64-unpacked/{resources,LICENSE*} $out/share/eSearch"
-      else
-        "cp -r build/linux-unpacked/{resources,LICENSE*} $out/share/eSearch"
-    }
-    makeWrapper ${lib.getExe electron} $out/bin/e-search \
-      --inherit-argv0 \
-      --add-flags $out/share/eSearch/resources/app \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-      --add-flags ${lib.escapeShellArg commandLineArgs}
-    for icon_size in 16x16 32x32 48x48 64x64 128x128 256x256 512x512 1024x1024; do
-      install -Dm0644 assets/logo/$icon_size.png $out/share/icons/hicolor/$icon_size/apps/e-search.png
-    done
-    install -Dm0644 assets/e-search.desktop $out/share/applications/e-search.desktop
-
-    runHook postInstall
-  '';
-
-  dontWrapQtApps = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Screenshot OCR search translate search for picture paste the picture on the screen screen recorder";
-    homepage = "https://github.com/xushengfeng/eSearch";
-    changelog = "https://github.com/xushengfeng/eSearch/releases/tag/${finalAttrs.version}";
-    mainProgram = "e-search";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ qzylinra ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc839ef65963..ed5fd3103afb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -638,6 +638,7 @@ mapAliases {
   dump1090 = throw "'dump1090' has been renamed to/replaced by 'dump1090-fa'"; # Converted to throw 2025-10-27
   dune_1 = throw "'dune_1' has been removed"; # Added 2025-11-13
   e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
+  e-search = throw "'e-search' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   eagle = throw "'eagle' has been removed because official support ends 2026-06-07. It depended on qt5 webengine, which was removed for its numerous security issues. For more details, see the autodesk announcement at https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html"; # Added 2026-04-26
   eask = throw "'eask' has been renamed to/replaced by 'eask-cli'"; # Converted to throw 2025-10-27
   easyloggingpp = throw "easyloggingpp has been removed, as it is deprecated upstream and does not build with CMake 4"; # Added 2025-09-17
