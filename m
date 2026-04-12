From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nocturne: init at 0.9.5
Date: Sun, 12 Apr 2026 21:30:44 +0000
Message-ID: <509384.patch.9d076f6ce641@nixpkgs.nixlore.dev>
In-Reply-To: <509384@nixpkgs.nixlore.dev>
References: <509384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509384/commits/9d076f6ce64174695786974e327c853815d0358c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nocturne/package.nix | 98 ++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/no/nocturne/package.nix

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
new file mode 100644
index 000000000000..9a8d466934ff
--- /dev/null
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  wrapGAppsHook4,
+  gobject-introspection,
+  yt-dlp,
+  gst_all_1,
+  libadwaita,
+  glib-networking,
+  nix-update-script,
+
+    meson,
+    ninja,
+    pkg-config,
+    desktop-file-utils,
+    blueprint-compiler,
+    libsecret,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "nocturne";
+  version = "0.9.5";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Jeffser";
+    repo = "Nocturne";
+    tag = finalAttrs.version;
+    hash = "sha256-xUFg5k58cw0FxUm0bYWvgUncIqvtHQTn+XD/CULWUbo=";
+  };
+
+  #sourceRoot = "${finalAttrs.src.name}/src";
+
+  dependencies = with python3Packages; [
+    mprisify
+    requests
+    ytmusicapi
+    logboth
+
+    tinytag
+    favicon
+    pillow
+    colorthief
+    mpris-server
+  ];
+
+  #build-system = with python3Packages; [
+  #  setuptools
+  #  pip
+  #];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook4
+
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    libadwaita
+    libsecret
+    # needed for gstreamer https
+    glib-networking
+  ]
+  ++ (with gst_all_1; [
+    gst-plugins-base
+    gst-plugins-good
+    gstreamer
+  ]);
+
+  #postInstall = ''
+  #  make install prefix=$out
+  #'';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      --prefix PATH : "${lib.makeBinPath [ yt-dlp ]}"
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Adwaita Music Player / Library Manager for Jellyfin and Navidrome";
+    homepage = "https://jeffser.com/nocturne";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.onny ];
+    mainProgram = "nocturne";
+  };
+})
