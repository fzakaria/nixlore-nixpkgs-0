From: "olafkfreund" <olaf@freundcloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hypr-rdp: init at 0.1.5
Date: Sat, 05 Sep 2026 12:56:14 +0000
Message-ID: <560204.patch.7c3196cd3b5f@nixpkgs.nixlore.dev>
In-Reply-To: <560204@nixpkgs.nixlore.dev>
References: <560204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560204/commits/7c3196cd3b5fdb5c347afc98675fb2673eff2edc
X-GitHub-Login: olafkfreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native RDP server for Hyprland and other wlroots compositors.

Assisted-by: Claude Code (model: Claude Fable 5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_011NnGySKyHzV4ToGz5gFR4y
---
 pkgs/by-name/hy/hypr-rdp/package.nix | 74 ++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/hy/hypr-rdp/package.nix

diff --git a/pkgs/by-name/hy/hypr-rdp/package.nix b/pkgs/by-name/hy/hypr-rdp/package.nix
new file mode 100644
index 000000000000..fe13dea5804b
--- /dev/null
+++ b/pkgs/by-name/hy/hypr-rdp/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  clang,
+  makeWrapper,
+  ffmpeg,
+  libdrm,
+  libgbm,
+  libva,
+  libxkbcommon,
+  mesa,
+  pipewire,
+  pulseaudio,
+  wayland,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hypr-rdp";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "MuNeNICK";
+    repo = "hypr-rdp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yrC8fITJofWJ2wpZMiaX06UVCMFI4GRg9pGyaTdosHg=";
+  };
+
+  cargoHash = "sha256-fx2SA0xXlxDIBI/2EtvzW9LGK1pbAZevK0y/dJAw2vg=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    clang
+    makeWrapper
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libdrm
+    libgbm
+    libva
+    libxkbcommon
+    mesa
+    pipewire
+    wayland
+  ];
+
+  # pulseaudio is a runtime lookup, not a link-time dependency: audio is
+  # forwarded by shelling out to PulseAudio tools, so it belongs in the
+  # wrapper rather than in buildInputs.
+  postInstall = ''
+    wrapProgram $out/bin/hypr-rdp \
+      --prefix PATH : ${lib.makeBinPath [ pulseaudio ]}
+  '';
+
+  # Upstream's own package.nix sets doCheck = false: the tests want a live
+  # Wayland compositor and a VAAPI device, neither of which exists in the
+  # build sandbox.
+  doCheck = false;
+
+  meta = {
+    description = "RDP server for Hyprland and other wlroots compositors";
+    homepage = "https://github.com/MuNeNICK/hypr-rdp";
+    changelog = "https://github.com/MuNeNICK/hypr-rdp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "hypr-rdp";
+    maintainers = with lib.maintainers; [ olafkfreund ];
+    platforms = lib.platforms.linux;
+  };
+})
