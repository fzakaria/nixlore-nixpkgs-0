From: "K1-mikaze" <K1mikaze@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dynamic-music-pill: packaging of the gnome extensions dynamic-music-pill
Date: Mon, 13 Apr 2026 16:25:30 +0000
Message-ID: <509619.patch.36b0d80b8704@nixpkgs.nixlore.dev>
In-Reply-To: <509619@nixpkgs.nixlore.dev>
References: <509619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509619/commits/36b0d80b8704b21c82bcf5504fd7994f6220194f
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/dynamic-music-pill/default.nix | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix

diff --git a/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix b/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix
new file mode 100644
index 000000000000..9e49da1d1adc
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/dynamic-music-pill/default.nix
@@ -0,0 +1,61 @@
+{
+  pkgs ? import <nixpkgs> { },
+  lib ? pkgs.lib,
+  stdenv ? pkgs.stdenv,
+  fetchFromGitHub ? pkgs.fetchFromGitHub,
+  glib ? pkgs.glib,
+  nixosTests ? pkgs.nixosTests,
+  ...
+}:
+stdenv.mkDerivation {
+  pname = "gnome-shell-extension-dynamic-music-pill";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Andbal23";
+    repo = "dynamic-music-pill";
+    rev = "refs/tags/1.0.0";
+    hash = "sha256-DIO6qVAfcKY5IAyeKrzhGE6qEXHcr4hb7Viu6MlqpJA=";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  buildPhase = ''
+    runHook preBuild
+    if [ -d schemas ]; then
+      glib-compile-schemas --strict schemas
+    fi
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/glib-2.0/schemas/
+    if [ -d schemas ] && [ -f schemas/*.gschema.xml ]; then
+      glib-compile-schemas --strict schemas
+      if [ -f schemas/gschemas.compiled ]; then
+        cp schemas/gschemas.compiled $out/share/glib-2.0/schemas/
+      fi
+      cp schemas/*.gschema.xml $out/share/glib-2.0/schemas/
+    fi
+    mkdir -p $out/share/gnome-shell/extensions/
+    cp -r -T . $out/share/gnome-shell/extensions/dynamic-music-pill@andbal
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
+    longDescription = "An elegant, pill-shaped music player for your desktop. Features a smooth audio visualizer, scrolling text, and seamless integration with Dash-to-Dock and the Top Panel.";
+    homepage = "https://github.com/Andbal23/dynamic-music-pill";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+
+  passthru = {
+    extensionPortalSlug = "dynamic-music-pill";
+    extensionUuid = "dynamic-music-pill@andbal";
+    tests = {
+      gnome-extensions = nixosTests.gnome-extensions;
+    };
+  };
+}
