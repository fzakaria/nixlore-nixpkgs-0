From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wlx-overlay-s: drop in favor of wayvr
Date: Fri, 09 Jan 2026 22:38:59 +0000
Message-ID: <478553.patch.6a7f9c412c11@nixpkgs.nixlore.dev>
In-Reply-To: <478553@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553/commits/6a7f9c412c11b7bacdb2179618477fb765286b58
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wl/wlx-overlay-s/package.nix | 106 ----------------------
 pkgs/top-level/aliases.nix                |   1 +
 2 files changed, 1 insertion(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/wl/wlx-overlay-s/package.nix

diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
deleted file mode 100644
index 0b380a30e1ff..000000000000
--- a/pkgs/by-name/wl/wlx-overlay-s/package.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  alsa-lib,
-  dbus,
-  fetchFromGitHub,
-  fontconfig,
-  lib,
-  libGL,
-  libX11,
-  libxcb,
-  libXext,
-  libXrandr,
-  libxkbcommon,
-  makeWrapper,
-  nix-update-script,
-  openvr,
-  openxr-loader,
-  pipewire,
-  pkg-config,
-  pulseaudio,
-  rustPlatform,
-  shaderc,
-  stdenv,
-  testers,
-  wayland,
-  wlx-overlay-s,
-  # openvr support is broken on aarch64-linux
-  withOpenVr ? !stdenv.hostPlatform.isAarch64,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wlx-overlay-s";
-  version = "25.4.2";
-
-  src = fetchFromGitHub {
-    owner = "galister";
-    repo = "wlx-overlay-s";
-    rev = "v${version}";
-    hash = "sha256-lWUfhiHRxu72p9ZG2f2fZH6WZECm/fOKcK05MLZV+MI=";
-  };
-
-  cargoHash = "sha256-em5sWSty2/pZp2jTwBnLUIBgPOcoMpwELwj984XYf+k=";
-
-  # explicitly only add openvr if withOpenVr is set to true.
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "openxr"
-    "osc"
-    "x11"
-    "wayland"
-    "wayvr"
-  ]
-  ++ lib.optional withOpenVr "openvr";
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    dbus
-    fontconfig
-    libGL
-    libX11
-    libxcb
-    libXext
-    libXrandr
-    libxkbcommon
-    openxr-loader
-    pipewire
-    wayland
-  ]
-  ++ lib.optional withOpenVr openvr;
-
-  env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
-
-  postPatch = ''
-    substituteAllInPlace src/res/watch.yaml \
-      --replace '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
-    substituteInPlace wlx-overlay-s.desktop \
-      --replace 'Categories=Utility;' 'Categories=Utility;X-WiVRn-VR;'
-
-    # TODO: src/res/keyboard.yaml references 'whisper_stt'
-  '';
-  postInstall = ''
-    install -Dm644 wlx-overlay-s.desktop $out/share/applications/wlx-overlay-s.desktop
-    install -Dm644 wlx-overlay-s.svg $out/share/icons/hicolor/scalable/apps/wlx-overlay-s.svg
-  '';
-
-  passthru = {
-    tests.testVersion = testers.testVersion { package = wlx-overlay-s; };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Wayland/X11 desktop overlay for SteamVR and OpenXR, Vulkan edition";
-    homepage = "https://github.com/galister/wlx-overlay-s";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ Scrumplex ];
-    platforms = lib.platforms.linux;
-    broken = stdenv.hostPlatform.isAarch64 && withOpenVr;
-    mainProgram = "wlx-overlay-s";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 67754dcf108c..6a839026e248 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1752,6 +1752,7 @@ mapAliases {
   wineWayland = throw "'wineWayland' has been renamed to/replaced by 'wine-wayland'"; # Converted to throw 2025-10-27
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   wkhtmltopdf-bin = throw "'wkhtmltopdf-bin' has been renamed to/replaced by 'wkhtmltopdf'"; # Converted to throw 2025-10-27
+  wlx-overlay-s = throw "'wlx-overlay-s' and 'wayvr-dashboard' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
   wmii_hg = throw "'wmii_hg' has been renamed to/replaced by 'wmii'"; # Converted to throw 2025-10-27
   woof = throw "'woof' has been removed as it is broken and unmaintained upstream"; # Added 2025-09-04
   worldengine-cli = throw "'worldengine-cli' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
