From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wayvr: init at 26.1.2
Date: Fri, 09 Jan 2026 22:38:57 +0000
Message-ID: <478553.patch.0465aeb80666@nixpkgs.nixlore.dev>
In-Reply-To: <478553@nixpkgs.nixlore.dev>
References: <478553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478553/commits/0465aeb80666254f33906d9016492fdaab2197e7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wa/wayvr/package.nix | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayvr/package.nix

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
new file mode 100644
index 000000000000..60cac3211124
--- /dev/null
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -0,0 +1,96 @@
+{
+  alsa-lib,
+  dbus,
+  fetchFromGitHub,
+  lib,
+  libX11,
+  libXext,
+  libXrandr,
+  libxcb,
+  libxkbcommon,
+  nix-update-script,
+  openssl,
+  openvr,
+  openxr-loader,
+  pipewire,
+  pkg-config,
+  procps,
+  pulseaudio,
+  rustPlatform,
+  shaderc,
+  stdenv,
+  testers,
+  wayvr,
+  withOpenVR ? !stdenv.hostPlatform.isAarch64,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "wayvr";
+  version = "26.1.2";
+
+  src = fetchFromGitHub {
+    owner = "wlx-team";
+    repo = "wayvr";
+    tag = "v${version}";
+    hash = "sha256-UZ5zcalez6B+212OqCaEXSoRfhaExuy0W8HX8b4flSU=";
+  };
+
+  cargoHash = "sha256-zqB2ybdpQEGdlkNin6mlUfaVRkpOtFl2CVCLAdKDMoQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    libX11
+    libXext
+    libXrandr
+    libxcb
+    libxkbcommon
+    openssl
+    openxr-loader
+    pipewire
+  ]
+  ++ lib.optionals withOpenVR [ openvr ];
+
+  env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
+
+  postPatch = ''
+    substituteAllInPlace dash-frontend/src/util/pactl_wrapper.rs \
+      --replace-fail '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
+
+    # steam_utils also calls xdg-open as well as steam. Those should probably be pulled from the environment
+    substituteInPlace dash-frontend/src/util/steam_utils.rs \
+      --replace-fail '"pkill"' '"${lib.getExe' procps "pkill"}"'
+  '';
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "openxr"
+    "osc"
+    "x11"
+    "wayland"
+  ]
+  ++ lib.optionals withOpenVR [ "openvr" ];
+
+  passthru = {
+    tests.testVersion = testers.testVersion { package = wayvr; };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Your way to enjoy VR on Linux! Access your Wayland/X11 desktop from SteamVR/Monado (OpenVR+OpenXR support)";
+    homepage = "https://github.com/wlx-team/wayvr";
+    license = with lib.licenses; [
+      gpl3Only
+      mit # wayvr-ipc
+    ];
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    platforms = lib.platforms.linux;
+    broken = stdenv.hostPlatform.isAarch64 && withOpenVR;
+    mainProgram = "wayvr";
+  };
+}
