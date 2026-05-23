From: "Louca Guermeur" <louca.guermeur@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budslink: init at 0.1.5
Date: Sat, 23 May 2026 15:31:33 +0000
Message-ID: <523393.patch.014b8de912cb@nixpkgs.nixlore.dev>
In-Reply-To: <523393@nixpkgs.nixlore.dev>
References: <523393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523393/commits/014b8de912cb2dbb63971ade3808352bfda6a2af
X-GitHub-Login: Loukakou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budslink/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/bu/budslink/package.nix

diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
new file mode 100644
index 000000000000..b6dc2de218aa
--- /dev/null
+++ b/pkgs/by-name/bu/budslink/package.nix
@@ -0,0 +1,75 @@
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
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "maniacx";
+    repo = "BudsLink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d24FumbPgiJLlW6LiAwLFpg9xU8fi/j9Pjlc17lMnBQ=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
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
