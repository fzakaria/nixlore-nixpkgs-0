From: "Ali Alali alhammor" <alinader5525@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spotlight: init at 0.4.0
Date: Tue, 20 Oct 2026 12:56:27 +0000
Message-ID: <576391.patch.36629d3dc97f@nixpkgs.nixlore.dev>
In-Reply-To: <576391@nixpkgs.nixlore.dev>
References: <576391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576391/commits/36629d3dc97f43374e1b8649b7e9c0dae992c408
X-GitHub-Login: mmknisali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotlight is a keyboard-first native Linux productivity launcher that
searches applications, files, clipboard history, snippets, notes, and
runs commands and developer workflows.

The package builds the GTK 4 application from the upstream release tarball
with the vendored cargo hash, wraps it with the GSettings schemas, the
pixbuf loaders needed for the WebP image tools, and the helper programs it
calls at runtime, and installs the icon, the desktop entry, the extension
catalog, and the licenses.
---
 pkgs/by-name/sp/spotlight/package.nix | 148 ++++++++++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotlight/package.nix

diff --git a/pkgs/by-name/sp/spotlight/package.nix b/pkgs/by-name/sp/spotlight/package.nix
new file mode 100644
index 000000000000..823ebf44f665
--- /dev/null
+++ b/pkgs/by-name/sp/spotlight/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+  gnome,
+  gdk-pixbuf,
+  webp-pixbuf-loader,
+  gtk4,
+  sqlite,
+  gsettings-desktop-schemas,
+  python3,
+  curl,
+  ripgrep,
+  xdg-utils,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktop-file-utils,
+  runCommand,
+  # Optional tools the upstream test suite exercises. They are not part of the
+  # runtime closure, so the features that call them stay optional.
+  ffmpeg,
+  git,
+  gzip,
+  poppler-utils,
+  vips,
+  zbar,
+}:
+
+let
+  # gdk-pixbuf keeps PNG and JPEG in the library, but WebP needs the separate
+  # loader package and a loaders cache that covers it.
+  gdkPixbufLoaders = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+    extraLoaders = [ webp-pixbuf-loader ];
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spotlight";
+  version = "0.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "danny19862025";
+    repo = "spotlight";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hhBwixcjVp4ZP406M/yNh/rybk/fJY2kCF2oONnzvcc=";
+  };
+
+  cargoHash = "sha256-3FB+Wh0VLt3A/9oERH9WHDiv5/TJD/pJsf9uEc6kaXw=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    gsettings-desktop-schemas
+    gtk4
+    sqlite
+    webp-pixbuf-loader
+  ];
+
+  nativeCheckInputs = [
+    curl
+    ffmpeg
+    git
+    gzip
+    poppler-utils
+    python3
+    ripgrep
+    vips
+    zbar
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "spotlight";
+      desktopName = "Spotlight";
+      comment = "Search apps, files, clipboard, snippets, and commands";
+      exec = "spotlight";
+      icon = "spotlight";
+      categories = [ "Utility" ];
+      startupWMClass = "local.spotlight.Spotlight";
+    })
+  ];
+
+  preCheck = ''
+    export GDK_PIXBUF_MODULE_FILE=${gdkPixbufLoaders}
+  '';
+
+  postInstall = ''
+    # Read by the gapps wrapper hook below, so it has to be set here.
+    export GDK_PIXBUF_MODULE_FILE=${gdkPixbufLoaders}
+    install -Dm644 assets/spotlight.svg \
+      $out/share/icons/hicolor/scalable/apps/spotlight.svg
+    install -Dm644 docs/community-plugins.toml \
+      $out/lib/spotlight/community-plugins.toml
+    for license in LICENSE assets/UNICODE-LICENSE.txt assets/QRCODEGEN-LICENSE.txt; do
+      install -Dm644 "$license" "$out/share/licenses/spotlight/$(basename "$license")"
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set GSK_RENDERER cairo
+      # The autostart entry has to start the wrapped process.
+      --set SPOTLIGHT_EXECUTABLE $out/bin/spotlight
+      --prefix PATH : ${
+        lib.makeBinPath [
+          curl
+          python3
+          ripgrep
+          xdg-utils
+        ]
+      }
+    )
+  '';
+
+  passthru.tests.smoke =
+    runCommand "spotlight-smoke"
+      {
+        nativeBuildInputs = [ desktop-file-utils ];
+      }
+      ''
+        test -x ${finalAttrs.finalPackage}/bin/spotlight
+        desktop-file-validate ${finalAttrs.finalPackage}/share/applications/spotlight.desktop
+        touch $out
+      '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-first native Linux productivity launcher";
+    homepage = "https://github.com/danny19862025/spotlight";
+    changelog = "https://github.com/danny19862025/spotlight/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "spotlight";
+    maintainers = [
+      lib.maintainers.danny19862025
+    ];
+  };
+})
