From: "tk" <49250442+tkr-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tkbar: init at 0.2.0
Date: Wed, 21 Oct 2026 20:50:59 +0000
Message-ID: <577008.patch.c704b5130871@nixpkgs.nixlore.dev>
In-Reply-To: <577008@nixpkgs.nixlore.dev>
References: <577008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577008/commits/c704b5130871769858a5570cd31eabb16568b789
X-GitHub-Login: tkr-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkbar/package.nix | 119 ++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/tk/tkbar/package.nix

diff --git a/pkgs/by-name/tk/tkbar/package.nix b/pkgs/by-name/tk/tkbar/package.nix
new file mode 100644
index 000000000000..f3ba48ac581f
--- /dev/null
+++ b/pkgs/by-name/tk/tkbar/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  gtk4-layer-shell,
+  glib,
+  gsettings-desktop-schemas,
+  pipewire,
+
+  # Build-time variants: pkgs.tkbar.override { ... }
+  color ? "black",
+  wm ? "niri",
+  components ? [
+    "battery"
+    "brightness"
+    "clock"
+    "volume"
+    "wifi"
+  ],
+  withConfig ? true,
+  withCli ? false,
+}:
+
+assert lib.assertMsg (builtins.elem color [
+  "black"
+  "blue"
+  "cyan"
+  "green"
+  "orange"
+  "pink"
+  "purple"
+  "red"
+  "white"
+  "yellow"
+]) "tkbar: unknown color '${color}'";
+assert lib.assertMsg (
+  wm == null
+  || builtins.elem wm [
+    "niri"
+    "hyprland"
+    "sway"
+  ]
+) "tkbar: unknown WM backend '${wm}'";
+assert lib.assertMsg (lib.all (
+  c:
+  builtins.elem c [
+    "battery"
+    "brightness"
+    "clock"
+    "volume"
+    "wifi"
+  ]
+) components) "tkbar: unknown component in '${lib.concatStringsSep ", " components}'";
+
+let
+  withVolume = builtins.elem "volume" components;
+  features = [
+    color
+  ]
+  ++ lib.optional (wm != null) wm
+  ++ lib.optional withConfig "config"
+  ++ lib.optional withCli "cli"
+  ++ components;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tkbar";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tkr-sh";
+    repo = "tkbar";
+    tag = finalAttrs.version;
+    hash = "sha256-VEca+B4bBWkh9DPPLShoVsnoPhboTUobmmtoGcWdgxU=";
+  };
+
+  cargoHash = "sha256-Odtdur5I8jSkd1YRJP01zwjubhQqqQNgmjUNd6se680=";
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = features;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ]
+  ++ lib.optionals withVolume [ rustPlatform.bindgenHook ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+    glib
+    gsettings-desktop-schemas
+  ]
+  ++ lib.optionals withVolume [ pipewire ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      "--set" "GDK_PIXBUF_MODULE_FILE" "/dev/null"
+      "--set" "GTK_A11Y" "none"
+      "--set" "GSK_RENDERER" "cairo"
+      "--set" "GDK_DISABLE" "gl,vulkan,dmabuf"
+      "--set" "GDK_BACKEND" "wayland"
+      "--set" "GDK_DEBUG" "no-portals"
+    )
+  '';
+
+  meta = {
+    description = "Minimalist, hardened status bar for Wayland";
+    homepage = "https://github.com/tkr-sh/tkbar";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "tkbar";
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
