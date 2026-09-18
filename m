From: "Mamkin-Xakep" <mamkin@xakep.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budslink: init at 0.2.1
Date: Fri, 18 Sep 2026 18:32:32 +0000
Message-ID: <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
In-Reply-To: <564679@nixpkgs.nixlore.dev>
References: <564679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564679/commits/5bfd8ef6734539be8a7b75c9674bacf87c94e97c
X-GitHub-Login: Mamkin-Xakep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

budslink: init at 0.2.1

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/bu/budslink/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/bu/budslink/package.nix

diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
new file mode 100644
index 000000000000..2c38885ab4e6
--- /dev/null
+++ b/pkgs/by-name/bu/budslink/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  gjs,
+  libpulseaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "budslink";
+  version = "0.2.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "maniacx";
+    repo = "BudsLink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bOVymVN9WoGUKvYUZ93OcIu3Avw1ybmAK3W4uViXzQc=";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "get_option('libdir'),  APP_ID)" "get_option('libdir'))"
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+    gettext
+    gjs
+  ];
+
+  buildInputs = [
+    glib
+    libadwaita
+    libpulseaudio
+  ];
+
+  meta = {
+    description = "Feature control and battery monitoring for Bluetooth earbuds";
+    homepage = "https://github.com/maniacx/BudsLink";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "budslink";
+  };
+})
