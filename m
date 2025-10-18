From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hyprtoolkit: init at 0.1.0
Date: Sat, 18 Oct 2025 16:18:45 +0000
Message-ID: <453264.patch.80323062f8e9@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264/commits/80323062f8e966ed6401a1e4deaeca85ab9a116d
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprtoolkit/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprtoolkit/package.nix

diff --git a/pkgs/by-name/hy/hyprtoolkit/package.nix b/pkgs/by-name/hy/hyprtoolkit/package.nix
new file mode 100644
index 000000000000..68a082710cd8
--- /dev/null
+++ b/pkgs/by-name/hy/hyprtoolkit/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  gcc15Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  hyprwayland-scanner,
+  wayland-scanner,
+  aquamarine,
+  cairo,
+  hyprgraphics,
+  hyprlang,
+  hyprutils,
+  iniparser,
+  libdrm,
+  libgbm,
+  libGL,
+  libxkbcommon,
+  pango,
+  pixman,
+  wayland,
+  wayland-protocols,
+}:
+
+gcc15Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprtoolkit";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprtoolkit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AQCTRH8VsrHzOHL0ueXt/6OQtSSfZbT3XUBI4sq8rx4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    hyprwayland-scanner
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    aquamarine
+    cairo
+    hyprgraphics
+    hyprlang
+    hyprutils
+    iniparser
+    libdrm
+    libgbm
+    libGL
+    libxkbcommon
+    pango
+    pixman
+    wayland
+    wayland-protocols
+  ];
+
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "A modern C++ Wayland-native GUI toolkit";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = with lib.platforms; linux ++ freebsd;
+  };
+})
