From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] hyprmod: init at 0.4.0
Date: Tue, 31 Mar 2026 18:44:28 +0000
Message-ID: <505419.patch.1fe50d888d45@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419/commits/1fe50d888d45489369072aeef066bb1dfc455e32
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Claude Code (claude-fable-5)
---
 pkgs/by-name/hy/hyprmod/package.nix | 97 +++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprmod/package.nix

diff --git a/pkgs/by-name/hy/hyprmod/package.nix b/pkgs/by-name/hy/hyprmod/package.nix
new file mode 100644
index 000000000000..8c5d67350faf
--- /dev/null
+++ b/pkgs/by-name/hy/hyprmod/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  fetchFromGitHub,
+  glib,
+  gnome-desktop,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  python3Packages,
+  wrapGAppsHook4,
+  xvfb-run,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "hyprmod";
+  version = "0.4.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "BlueManCZ";
+    repo = "hyprmod";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MYxYraLMc9QecjKsoVxYO3wkeXDTgLJnBH131VVs0hI=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  nativeBuildInputs = [
+    glib # glib-compile-schemas for hatch build hook
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gnome-desktop
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = with python3Packages; [
+    hyprland-config
+    hyprland-monitors
+    hyprland-schema
+    hyprland-socket
+    hyprland-state
+    pygobject3
+  ];
+
+  pythonRelaxDeps = [ "pygobject" ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    install -Dm0644 data/applications/io.github.bluemancz.hyprmod.desktop \
+      -t $out/share/applications
+    install -Dm0644 data/icons/hicolor/scalable/apps/io.github.bluemancz.hyprmod.svg \
+      -t $out/share/icons/hicolor/scalable/apps
+    install -Dm0644 data/metainfo/io.github.bluemancz.hyprmod.metainfo.xml \
+      -t $out/share/metainfo
+  '';
+
+  pythonImportsCheck = [ "hyprmod" ];
+
+  nativeCheckInputs = [
+    python3Packages.pytest
+    xvfb-run
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    # GnomeDesktop.XkbInfo aborts without the org.gnome.desktop.* schemas, which
+    # are otherwise only wired up by the wrapper this phase runs before
+    export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH''${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run -s '-screen 0 1024x768x24' pytest
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Native GTK4/libadwaita settings application for Hyprland";
+    homepage = "https://github.com/BlueManCZ/hyprmod";
+    changelog = "https://github.com/BlueManCZ/hyprmod/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "hyprmod";
+  };
+})
