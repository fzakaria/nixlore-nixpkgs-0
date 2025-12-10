From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlax: init v2.2.0
Date: Wed, 10 Dec 2025 03:13:55 +0000
Message-ID: <469488.patch.04ea1f55ed96@nixpkgs.nixlore.dev>
In-Reply-To: <469488@nixpkgs.nixlore.dev>
References: <469488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469488/commits/04ea1f55ed96e10410310c876856b1203605fc38
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlax/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprlax/package.nix

diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
new file mode 100644
index 000000000000..415c5627c561
--- /dev/null
+++ b/pkgs/by-name/hy/hyprlax/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libGL,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hyprlax";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "sandwichfarm";
+    repo = "hyprlax";
+    tag = "v${version}";
+    hash = "sha256-RIeMsQt6MxSTI7TunIxk7wd08sYmr3EvjAQifr+M4e8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libGL
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Dynamic parallax wallpaper engine with multi-compositor support for Linux";
+    longDescription = ''
+      hyprlax is a GPU-accelerated Wayland wallpaper daemon with parallax effects.
+
+      Features:
+      - Buttery smooth GPU-accelerated animations with configurable FPS
+      - Multi-layer parallax with depth-of-field blur effects
+      - Multi-compositor support (Hyprland, Sway, River, Niri, generic Wayland)
+      - Customizable per-layer easing functions, delays, and animation parameters
+      - Dynamic layer management via IPC (add, remove, modify layers at runtime)
+      - Lightweight native client using compositor-specific protocols
+      - Seamless animation interrupts and chaining
+    '';
+    homepage = "https://github.com/sandwichfarm/hyprlax";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers._6543 ];
+    mainProgram = "hyprlax";
+  };
+}
