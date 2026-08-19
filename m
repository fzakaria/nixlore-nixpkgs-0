From: "Teamofeyy" <timarnd06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lookapp: init at 0.6.13
Date: Wed, 19 Aug 2026 12:34:24 +0000
Message-ID: <554287.patch.31dba176c82d@nixpkgs.nixlore.dev>
In-Reply-To: <554287@nixpkgs.nixlore.dev>
References: <554287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554287/commits/31dba176c82dade04dccd1ae42ec9a045079c053
X-GitHub-Login: Teamofeyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 119 ++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/lo/lookapp/package.nix

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
new file mode 100644
index 000000000000..bf5680abf0bc
--- /dev/null
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  gtk3,
+  libsoup_3,
+  glib,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  harfbuzz,
+  alsa-lib,
+  dbus,
+  openssl,
+  libappindicator,
+  xdg-utils,
+  fontconfig,
+  curl,
+  procps,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lookapp";
+  version = "0.6.13";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kunkka19xx";
+    repo = "look";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rfSuwSRD1mHpvi8wP+xZNaE4bsc6btMRxAM4q/314FU=";
+  };
+
+  cargoRoot = "apps/linows/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-U58By3qm5hr35oZjOChOHgf7LcrJy5VEAAjKz+vWdmw=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+    libsoup_3
+    glib
+    cairo
+    pango
+    gdk-pixbuf
+    harfbuzz
+    alsa-lib
+    dbus
+    openssl
+    libappindicator
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "lookapp";
+      desktopName = "Look";
+      comment = "Keyboard-first desktop launcher";
+      exec = "lookapp";
+      icon = "look";
+      categories = [ "Utility" ];
+      startupWMClass = "Look";
+    })
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          xdg-utils
+          fontconfig
+          curl
+          procps
+          glib
+        ]
+      }
+    )
+  '';
+
+  postInstall = ''
+    for size in 32 128 256; do
+      icon="$src/apps/linows/src-tauri/icons/''${size}x''${size}.png"
+      if [ -f "$icon" ]; then
+        mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+        cp "$icon" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/look.png"
+      fi
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-first, local-first desktop launcher";
+    homepage = "https://github.com/kunkka19xx/look";
+    changelog = "https://github.com/kunkka19xx/look/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "lookapp";
+
+    maintainers = [
+      lib.maintainers.Teamofeyy
+      lib.maintainers.kunkka19xx
+    ];
+  };
+})
