From: "Louca Guermeur" <louca.guermeur@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] budslink: init at 1.4
Date: Sat, 23 May 2026 11:25:37 +0000
Message-ID: <523317.patch.98ca7275b517@nixpkgs.nixlore.dev>
In-Reply-To: <523317@nixpkgs.nixlore.dev>
References: <523317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523317/commits/98ca7275b51734bf6b655300028df819dd595b70
X-GitHub-Login: Loukakou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budslink/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/bu/budslink/package.nix

diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
new file mode 100644
index 000000000000..f5afd29c75fa
--- /dev/null
+++ b/pkgs/by-name/bu/budslink/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gjs,
+  glib,
+  gtk4,
+  libadwaita,
+  librsvg,
+  pango,
+  cairo,
+  gobject-introspection,
+  libpulseaudio,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  appstream,
+  appstream-glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budslink";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "maniacx";
+    repo = "BudsLink";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-s87pFrSY8esCYsqZ4M3mPRxoo29qrgFbEYBdk9E/P/A=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gjs
+    glib
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+    appstream
+    appstream-glib
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    librsvg
+    pango
+    cairo
+    gjs
+    gobject-introspection
+    libpulseaudio
+  ];
+
+  postPatch = ''
+    substituteInPlace src/app.js \
+      --replace-fail "import GLibUnix from 'gi://GLibUnix';" "" \
+      --replace-fail "GLibUnix.signal_add(" "GLib.unix_signal_add("
+  '';
+
+  meta = {
+    description = "Battery tracking and ANC control for various Bluetooth earbuds (AirPods, Beats, Sony, Galaxy Buds, Nothing/CMF)";
+    homepage = "https://github.com/maniacx/BudsLink";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "budslink";
+  };
+})
