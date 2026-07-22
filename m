From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprmag: init at 2.2.0
Date: Wed, 22 Jul 2026 10:05:48 +0000
Message-ID: <544497.patch.a7509061cb72@nixpkgs.nixlore.dev>
In-Reply-To: <544497@nixpkgs.nixlore.dev>
References: <544497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544497/commits/a7509061cb72d1a59eed2a3f848651099a7d2d5f
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmag/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprmag/package.nix

diff --git a/pkgs/by-name/hy/hyprmag/package.nix b/pkgs/by-name/hy/hyprmag/package.nix
new file mode 100644
index 000000000000..e3a459496f62
--- /dev/null
+++ b/pkgs/by-name/hy/hyprmag/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  wayland-scanner,
+  cairo,
+  libGL,
+  libjpeg,
+  libxkbcommon,
+  pango,
+  wayland,
+  wayland-protocols,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "hyprmag";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "SIMULATAN";
+    repo = "hyprmag";
+    tag = finalAttrs.version;
+    hash = "sha256-IHYxQeCcPH2XoRyTgFEi+HVlWGVAnaTdS0Jf96H9PNU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    libGL
+    libjpeg
+    libxkbcommon
+    pango
+    wayland
+    wayland-protocols
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "wlroots-compatible Wayland screen magnifier, based on hyprpicker";
+    homepage = "https://github.com/SIMULATAN/hyprmag";
+    changelog = "https://github.com/SIMULATAN/hyprmag/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ samiser ];
+    mainProgram = "hyprmag";
+    platforms = lib.platforms.linux;
+  };
+})
