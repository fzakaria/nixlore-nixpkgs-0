From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangobar: init at 0.2.0
Date: Wed, 12 Aug 2026 15:22:35 +0000
Message-ID: <551921.patch.af14c9e4ec51@nixpkgs.nixlore.dev>
In-Reply-To: <551921@nixpkgs.nixlore.dev>
References: <551921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551921/commits/af14c9e4ec51a3e341e2c3365a7718359587f182
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mangobar: init at 0.1.1

mangobar: init at 0.2.0
---
 pkgs/by-name/ma/mangobar/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ma/mangobar/package.nix

diff --git a/pkgs/by-name/ma/mangobar/package.nix b/pkgs/by-name/ma/mangobar/package.nix
new file mode 100644
index 000000000000..8cf2f3f630e4
--- /dev/null
+++ b/pkgs/by-name/ma/mangobar/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  cjson,
+  fcft,
+  tllist,
+  pixman,
+  cairo,
+  pango,
+  libpulseaudio,
+  systemd,
+  gdk-pixbuf,
+  alsa-lib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mangobar";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "mangowm";
+    repo = "mangobar";
+    tag = finalAttrs.version;
+    hash = "sha256-73MvfJpAF4q66ekZg73UFTzgkduG9k5yUgzaCTIaip4=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    cjson
+    fcft
+    tllist
+    pixman
+    cairo
+    pango
+    libpulseaudio
+    systemd
+    gdk-pixbuf
+    alsa-lib
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland status bar for mangowm, built on wlr-layer-shell";
+    homepage = "https://github.com/mangowm/mangobar";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ yvnth ];
+    mainProgram = "mangobar";
+  };
+})
