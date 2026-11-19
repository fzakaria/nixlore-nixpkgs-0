From: "Rolando Cobis" <cobiscalleja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprlandPlugins.hyprcapture: init at 0.6.0-unstable-2026-11-15
Date: Thu, 19 Nov 2026 02:06:49 +0000
Message-ID: <590196.patch.aee40cfea2f6@nixpkgs.nixlore.dev>
In-Reply-To: <590196@nixpkgs.nixlore.dev>
References: <590196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590196/commits/aee40cfea2f6843771d19c6b74d31ab43d7a6ed6
X-GitHub-Login: cRolandoJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/default.nix       |  1 +
 .../hyprwm/hyprland-plugins/hyprcapture.nix   | 84 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
index 6f69720f6f3e..725949d5b964 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/default.nix
@@ -39,6 +39,7 @@ let
     { hy3 = import ./hy3.nix; }
     { hypr-darkwindow = import ./hypr-darkwindow.nix; }
     { hypr-dynamic-cursors = import ./hypr-dynamic-cursors.nix; }
+    { hyprcapture = import ./hyprcapture.nix; }
     { hyprgrass = import ./hyprgrass.nix; }
     { hyprspace = import ./hyprspace.nix; }
     { hyprsplit = import ./hyprsplit.nix; }
diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
new file mode 100644
index 000000000000..ffa8a4dedac1
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprcapture.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  mkHyprlandPlugin,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  ffmpeg,
+  fftw,
+  glib,
+  hyprland,
+  icu,
+  kdePackages,
+  libpulseaudio,
+  lua5_4,
+  nlohmann_json,
+  opencv,
+  openssl,
+  pipewire,
+  python3,
+  wayland,
+  wayland-protocols,
+}:
+
+mkHyprlandPlugin (finalAttrs: {
+  pluginName = "hyprcapture";
+  version = "0.6.0-unstable-2026-11-15";
+
+  src = fetchFromGitHub {
+    owner = "gfhdhytghd";
+    repo = "HyprCapture";
+    rev = "7ebc3f36f782d7b62ad7f20906f7c921aa27231f";
+    hash = "sha256-644DnXYqaGVX+PUT2dwOD8gROHZt7GGoFDANwCUGMcA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+    wayland
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    fftw
+    glib
+    icu
+    kdePackages.layer-shell-qt
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    libpulseaudio
+    lua5_4
+    nlohmann_json
+    opencv
+    openssl
+    pipewire
+    wayland
+    wayland-protocols
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "HYPRCAPTURE_GAINMAP_HEIC" false)
+    (lib.cmakeFeature "HYPRCAPTURE_DEFAULT_HELPER_PATH" "${placeholder "out"}/bin/hyprcapture-ui")
+    (lib.cmakeFeature "HYPRCAPTURE_TRUSTED_BIN_DIRS" "${lib.makeBinPath [
+      hyprland
+      ffmpeg
+      curl
+    ]}")
+  ];
+
+  postInstall = ''
+    test -x "$out/bin/hyprcapture-shot"
+    test -x "$out/bin/hyprcapture-ocr"
+  '';
+
+  meta = {
+    description = "Hyprland-only screenshot and recording tool";
+    homepage = "https://github.com/gfhdhytghd/HyprCapture";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ cRolandoJr ];
+    platforms = hyprland.meta.platforms;
+    mainProgram = "hyprcapture-ui";
+  };
+})
