From: "stone" <xijieyin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wallshader: init at 0.1.20-unstable-2026-10-26
Date: Mon, 26 Oct 2026 06:55:55 +0000
Message-ID: <579105.patch.c1932bf5d963@nixpkgs.nixlore.dev>
In-Reply-To: <579105@nixpkgs.nixlore.dev>
References: <579105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579105/commits/c1932bf5d9636fce11c35f6d376f55cde160356f
X-GitHub-Login: stonega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the native GJS/GTK app and its GNOME Shell extension with independent runtime wrappers. Fetch Paper Shaders from a fixed tarball, retain its licensing files and avoid equal-edge smoothstep for imported Liquid Metal logos.

Run the upstream logic suite in the build sandbox and expose an installed-runtime check.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/wa/wallshader/package.nix        | 162 ++++++++++++++++++
 .../wallshader/paper-liquid-metal-frame.patch |  12 ++
 2 files changed, 174 insertions(+)
 create mode 100644 pkgs/by-name/wa/wallshader/package.nix
 create mode 100644 pkgs/by-name/wa/wallshader/paper-liquid-metal-frame.patch

diff --git a/pkgs/by-name/wa/wallshader/package.nix b/pkgs/by-name/wa/wallshader/package.nix
new file mode 100644
index 000000000000..82e1ef2563fd
--- /dev/null
+++ b/pkgs/by-name/wa/wallshader/package.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchFromGitHub,
+  bun,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  desktop-file-utils,
+  dbus,
+  coreutils,
+  runtimeShell,
+  gobject-introspection,
+  wrapGAppsHook4,
+  gjs,
+  gtk4,
+  libadwaita,
+  webkitgtk_6_0,
+  gsettings-desktop-schemas,
+  runCommand,
+}:
+let
+  paperVersion = "0.0.81";
+  paper = fetchurl {
+    url = "https://registry.npmjs.org/@paper-design/shaders/-/shaders-${paperVersion}.tgz";
+    hash = "sha256-ZeMRBiOenC2ovlLENx1h7+Yl+pX7nylEl3vpYiwquog=";
+  };
+  extensionUuid = "wallshader@wallshader.github.io";
+  runtimeInputs = [
+    gjs
+    gtk4
+    libadwaita
+    webkitgtk_6_0
+    gsettings-desktop-schemas
+  ];
+  # Hash an independent launcher path into the extension, never its own $out:
+  # Nix temporarily rewrites $out during reproducibility checks.
+  rendererLauncher = stdenv.mkDerivation {
+    name = "wallshader-gjs";
+    __structuredAttrs = true;
+    dontUnpack = true;
+    nativeBuildInputs = [
+      gobject-introspection
+      wrapGAppsHook4
+    ];
+    buildInputs = runtimeInputs;
+    dontWrapGApps = true;
+    installPhase = ''
+      mkdir -p "$out/bin"
+    '';
+    preFixup = ''
+      makeWrapper ${lib.getExe gjs} "$out/bin/wallshader-gjs" "''${gappsWrapperArgs[@]}"
+    '';
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wallshader";
+  version = "0.1.20-unstable-2026-10-26";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "stonega";
+    repo = "wallshader";
+    rev = "382c4b216d8dd99005dbfded2300a95652bd3691";
+    hash = "sha256-36cf+6P0Si/R/iGxEMlMt6AT9mMmwa/NieVMKnqKXEE=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    bun
+    gettext
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    gjs
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+  buildInputs = runtimeInputs;
+
+  postPatch = ''
+    substituteInPlace tests/install.test.js \
+      --replace-fail '/usr/bin/mv' '${lib.getExe' coreutils "mv"}' \
+      --replace-fail '#!/bin/sh' '#!${runtimeShell}'
+    substituteInPlace tests/extension-install.test.js \
+      --replace-fail "dbus ? ['--', 'gjs'" \
+        "dbus ? ['--config-file=${dbus}/share/dbus-1/session.conf', '--', 'gjs'"
+  '';
+
+  preConfigure = ''
+    mkdir -p node_modules/@paper-design/shaders
+    tar -xzf ${paper} --strip-components=1 -C node_modules/@paper-design/shaders
+    # Paper 0.0.81 uses undefined equal-edge smoothstep for imported metal logos.
+    patch -d node_modules/@paper-design/shaders -p1 < ${./paper-liquid-metal-frame.patch}
+    cat >> node_modules/@paper-design/shaders/NOTICE <<'NOTICE'
+
+    Wallshader Nix packaging modifies Liquid Metal's zero-width image frame
+    to avoid undefined equal-edge smoothstep behavior in GLSL.
+    NOTICE
+    export WALLSHADER_RENDERER_LAUNCHER="${rendererLauncher}/bin/wallshader-gjs"
+    bun run build
+  '';
+
+  nativeCheckInputs = [ dbus ];
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    (cd ..; bun test)
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/libexec"
+    ln -s ${rendererLauncher}/bin/wallshader-gjs "$out/libexec/wallshader-gjs"
+    mkdir -p "$out/share/gnome-shell/extensions"
+    ln -s "$out/share/wallshader/extension" \
+      "$out/share/gnome-shell/extensions/${extensionUuid}"
+    substituteInPlace "$out/share/applications/io.github.wallshader.Wallshader.desktop" \
+      --replace-fail 'Exec=wallshader' "Exec=$out/bin/wallshader"
+    desktop-file-validate "$out/share/applications/io.github.wallshader.Wallshader.desktop"
+  '';
+
+  dontWrapGApps = true;
+  preFixup = ''
+    wrapGApp "$out/bin/wallshader" \
+      --set WALLSHADER_MANAGED_EXTENSION "$out/share/wallshader/extension"
+  '';
+
+  passthru = {
+    inherit extensionUuid;
+    tests.installed = runCommand "wallshader-installed" { } ''
+      test -x ${finalAttrs.finalPackage}/bin/wallshader
+      test -x ${finalAttrs.finalPackage}/libexec/wallshader-gjs
+      test -f ${finalAttrs.finalPackage}/share/gnome-shell/extensions/${extensionUuid}/app/build/renderer/renderer.js
+      ${finalAttrs.finalPackage}/libexec/wallshader-gjs -c '
+        imports.gi.versions.Gtk = "4.0";
+        imports.gi.versions.WebKit = "6.0";
+        const { Gtk, Adw, WebKit, GdkPixbuf, Gio } = imports.gi;
+        if (!Gtk || !Adw || !WebKit || !GdkPixbuf) throw new Error("Missing runtime typelibs");
+        const source = Gio.SettingsSchemaSource.get_default();
+        if (!source?.lookup("org.gnome.desktop.background", true))
+          throw new Error("Missing background schema");
+      '
+      touch "$out"
+    '';
+  };
+
+  meta = {
+    description = "Native GNOME wallpapers made with Paper Shaders";
+    homepage = "https://github.com/stonega/wallshader";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ stonega ];
+    mainProgram = "wallshader";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/wa/wallshader/paper-liquid-metal-frame.patch b/pkgs/by-name/wa/wallshader/paper-liquid-metal-frame.patch
new file mode 100644
index 000000000000..d7c8a6dfc250
--- /dev/null
+++ b/pkgs/by-name/wa/wallshader/paper-liquid-metal-frame.patch
@@ -0,0 +1,12 @@
+--- a/dist/shaders/liquid-metal.js
++++ b/dist/shaders/liquid-metal.js
+@@ -69,4 +69,9 @@
+ float getImgFrame(vec2 uv, float th) {
++  // Modified by Wallshader Nix packaging: define the zero-width image frame.
++  // Use step to avoid equal-edge smoothstep.
++  if (th == 0.) {
++    return step(0., uv.x) * step(0., uv.y) * step(uv.x, 1.) * step(uv.y, 1.);
++  }
+   float frame = 1.;
+   frame *= smoothstep(0., th, uv.y);
+   frame *= 1.0 - smoothstep(1. - th, 1., uv.y);
