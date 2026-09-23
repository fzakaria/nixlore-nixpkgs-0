From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangobar: init at 0.2.2
Date: Wed, 23 Sep 2026 08:32:52 +0000
Message-ID: <566112.patch.96ae99095286@nixpkgs.nixlore.dev>
In-Reply-To: <566112@nixpkgs.nixlore.dev>
References: <566112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566112/commits/96ae99095286437266c3b0402895785a589a7d4a
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangobar/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ma/mangobar/package.nix

diff --git a/pkgs/by-name/ma/mangobar/package.nix b/pkgs/by-name/ma/mangobar/package.nix
new file mode 100644
index 000000000000..d0236ad1c2d2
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
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "mangowm";
+    repo = "mangobar";
+    tag = finalAttrs.version;
+    hash = "sha256-ot38vZg59h24Cv1OYRzF9ktEr115wm+5umCAycsNShA=";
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
