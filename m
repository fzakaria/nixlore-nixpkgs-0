From: "enderbsd" <enderbsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autokey-wayland: init at 0.97.4
Date: Mon, 23 Mar 2026 18:44:58 +0000
Message-ID: <502762.patch.529ae2bbbd17@nixpkgs.nixlore.dev>
In-Reply-To: <502762@nixpkgs.nixlore.dev>
References: <502762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502762/commits/529ae2bbbd17abc1c0bfbbd28391eff7e9f84dd4
X-GitHub-Login: enderbsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autokey-wayland/package.nix | 97 +++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/au/autokey-wayland/package.nix

diff --git a/pkgs/by-name/au/autokey-wayland/package.nix b/pkgs/by-name/au/autokey-wayland/package.nix
new file mode 100644
index 000000000000..d388ce6875bb
--- /dev/null
+++ b/pkgs/by-name/au/autokey-wayland/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  zip,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtksourceview3,
+  libappindicator,
+  libnotify,
+  libsForQt5,
+  versionCheckHook,
+  zenity,
+  wmctrl,
+  kdePackages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "autokey-wayland";
+  version = "0.97.4";
+  format = "setuptools";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dlk3";
+    repo = "autokey-wayland";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aS1X+YKV5VtuMUjkkQIwARPWxoagXHKUFaPuy3qq/fI=";
+  };
+
+  nativeBuildInputs = [
+    zip
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtksourceview3
+    libappindicator
+    libnotify
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    # shared with upstream autokey
+    dbus-python
+    pyinotify
+    python-xlib
+    pygobject3
+    packaging
+    # wayland fork additions
+    python-magic
+    pyasyncore
+    pyqt5
+    qscintilla
+    pydbus
+    pyudev
+    evdev
+    tkinter
+  ];
+
+  # build the GNOME Shell extension zip before the Python build
+  preBuild = ''
+    cd autokey-gnome-extension
+    zip --junk-paths autokey-gnome-extension@autokey.shell-extension.zip 46/extension.js 46/metadata.json
+    cd ..
+  '';
+
+  runtimeDeps = [
+    zenity
+    wmctrl
+    kdePackages.kdialog
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
+      --prefix QT_PLUGIN_PATH : "${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
+      --prefix QT_PLUGIN_PATH : "${libsForQt5.qtwayland.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
+    )
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Desktop automation utility for Linux with Wayland support";
+    homepage = "https://github.com/dlk3/autokey-wayland";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ enderbsd ];
+    platforms = lib.platforms.linux;
+    mainProgram = "autokey-headless";
+  };
+})
