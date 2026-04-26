From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memorize: init at 0.2.5
Date: Sun, 26 Apr 2026 10:06:11 +0000
Message-ID: <513651.patch.50a3cf1ab8ef@nixpkgs.nixlore.dev>
In-Reply-To: <513651@nixpkgs.nixlore.dev>
References: <513651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513651/commits/50a3cf1ab8ef56a64e95b96b4a856568cc9a7611
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memorize/package.nix | 102 +++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/me/memorize/package.nix

diff --git a/pkgs/by-name/me/memorize/package.nix b/pkgs/by-name/me/memorize/package.nix
new file mode 100644
index 000000000000..bbe121429eaf
--- /dev/null
+++ b/pkgs/by-name/me/memorize/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  swift,
+  swiftpm,
+  swiftpm2nix,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  libadwaita,
+  gdk-pixbuf,
+  graphene,
+  pango,
+  cairo,
+  desktop-file-utils,
+  libxml2,
+  gobject-introspection,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "memorize";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "david-swift";
+    repo = "Memorize";
+    rev = finalAttrs.version;
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+    pkg-config
+    wrapGAppsHook4
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    gdk-pixbuf
+    graphene
+    pango
+    cairo
+    libxml2
+    swift
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    binPath="$(swiftpmBinPath)"
+    install -Dm755 "$binPath/Memorize" "$out/bin/memorize"
+
+    install -Dm644 \
+      data/icons/io.github.david_swift.Flashcards.svg \
+      "$out/share/icons/hicolor/scalable/apps/io.github.david_swift.Flashcards.svg"
+
+    local metainfo="data/io.github.david_swift.Flashcards.metainfo.xml"
+    if [ -f "$metainfo" ]; then
+      install -Dm644 "$metainfo" \
+        "$out/share/metainfo/io.github.david_swift.Flashcards.metainfo.xml"
+    fi
+
+    local desktop="data/io.github.david_swift.Flashcards.desktop"
+    if [ -f "$desktop" ]; then
+      install -Dm644 "$desktop" \
+        "$out/share/applications/io.github.david_swift.Flashcards.desktop"
+    fi
+
+    local schema
+    for schema in data/io.github.david_swift.Flashcards.gschema.xml \
+                  data/*.gschema.xml; do
+      [ -f "$schema" ] || continue
+      install -Dm644 "$schema" \
+        "$out/share/glib-2.0/schemas/$(basename "$schema")"
+    done
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    if ls "$out/share/glib-2.0/schemas/"*.gschema.xml &>/dev/null; then
+      ${glib.dev}/bin/glib-compile-schemas "$out/share/glib-2.0/schemas/"
+    fi
+  '';
+
+  meta = {
+    description = "Study flashcards in a native GNOME app";
+    homepage = "https://github.com/david-swift/Memorize";
+    changelog = "https://github.com/david-swift/Memorize/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.onny ];
+    platforms = lib.platforms.linux;
+    mainProgram = "memorize";
+  };
+})
