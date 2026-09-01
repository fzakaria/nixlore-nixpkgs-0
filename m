From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vice-clipper: init at 2.10.0
Date: Tue, 01 Sep 2026 17:20:54 +0000
Message-ID: <558857.patch.edc0a142d374@nixpkgs.nixlore.dev>
In-Reply-To: <558857@nixpkgs.nixlore.dev>
References: <558857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558857/commits/edc0a142d374dd184e6e46a7e9b71bd37d663c9e
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ind-systemd-service-in-xdg-data-dirs.patch |  19 ++
 pkgs/by-name/vi/vice-clipper/package.nix      | 166 ++++++++++++++++++
 .../support-evdev-key-aliases.patch           |  16 ++
 3 files changed, 201 insertions(+)
 create mode 100644 pkgs/by-name/vi/vice-clipper/find-systemd-service-in-xdg-data-dirs.patch
 create mode 100644 pkgs/by-name/vi/vice-clipper/package.nix
 create mode 100644 pkgs/by-name/vi/vice-clipper/support-evdev-key-aliases.patch

diff --git a/pkgs/by-name/vi/vice-clipper/find-systemd-service-in-xdg-data-dirs.patch b/pkgs/by-name/vi/vice-clipper/find-systemd-service-in-xdg-data-dirs.patch
new file mode 100644
index 000000000000..4a8b67b359f4
--- /dev/null
+++ b/pkgs/by-name/vi/vice-clipper/find-systemd-service-in-xdg-data-dirs.patch
@@ -0,0 +1,19 @@
+diff --git a/vice/main.py b/vice/main.py
+index e5c37cb..0067652 100644
+--- a/vice/main.py
++++ b/vice/main.py
+@@ -1549,8 +1549,14 @@ def _installed_service_file() -> Optional[Path]:
+     that put the unit in /usr/lib reported "(not installed)" while the service
+     was sitting there enabled (#139).
+     """
++    data_dirs = tuple(
++        Path(path) / "systemd" / "user" / "vice.service"
++        for path in os.environ.get("XDG_DATA_DIRS", "").split(":")
++        if path
++    )
+     candidates = (
+         actual_home_dir() / ".config" / "systemd" / "user" / "vice.service",
++        *data_dirs,
+         Path("/etc/systemd/user/vice.service"),
+         Path("/usr/lib/systemd/user/vice.service"),
+         Path("/usr/local/lib/systemd/user/vice.service"),
diff --git a/pkgs/by-name/vi/vice-clipper/package.nix b/pkgs/by-name/vi/vice-clipper/package.nix
new file mode 100644
index 000000000000..4000ae2c358a
--- /dev/null
+++ b/pkgs/by-name/vi/vice-clipper/package.nix
@@ -0,0 +1,166 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtk3,
+  glib,
+  webkitgtk_4_1,
+  gst_all_1,
+  ffmpeg,
+  gpu-screen-recorder,
+  wf-recorder,
+  pulseaudio,
+  alsa-utils,
+  wl-clipboard,
+  xclip,
+  xsel,
+  xdg-utils,
+  xdotool,
+  xprop,
+  xrandr,
+  xdpyinfo,
+  wmctrl,
+  cloudflared,
+  systemd,
+  desktop-file-utils,
+  udevCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "vice";
+  version = "2.10.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eklonofficial";
+    repo = "Vice";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7+ahNY4ckW0WBqE2Kg1uxmRpY+hCc/5E5+rbMq3fbwE=";
+  };
+
+  patches = [
+    # Look for vice.service on XDG_DATA_DIRS as upstream only looks in /usr/lib and would report it missing
+    ./find-systemd-service-in-xdg-data-dirs.patch
+    # Unpack each alias tuple and check each name separately because some evdev key names are a tuple of
+    # aliases instead of a string but vice can only process strings so it crashes
+    ./support-evdev-key-aliases.patch
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    # Restrict raw access to keyboards as Vice only needs hotkeys and upstream grants it to every input device
+    substituteInPlace packaging/vice.rules \
+      --replace-fail \
+        'KERNEL=="event*", SUBSYSTEM=="input", TAG+="uaccess"' \
+        'KERNEL=="event*", SUBSYSTEM=="input", ENV{ID_INPUT_KEYBOARD}=="1", TAG+="uaccess"'
+  '';
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    webkitgtk_4_1
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-libav
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    click
+    evdev
+    psutil
+    pygobject3
+    pywebview
+    tomli-w
+  ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          gpu-screen-recorder
+          wf-recorder
+          pulseaudio
+          alsa-utils
+          wl-clipboard
+          xclip
+          xsel
+          xdg-utils
+          xdotool
+          xprop
+          xrandr
+          xdpyinfo
+          wmctrl
+          cloudflared
+          systemd
+        ]
+      }
+    )
+  '';
+
+  postInstall = ''
+    install -Dm644 vice.desktop $out/share/applications/vice.desktop
+    install -Dm644 assets/vice.svg $out/share/icons/hicolor/scalable/apps/vice.svg
+    install -Dm644 packaging/vice.rules $out/lib/udev/rules.d/70-vice-input.rules
+    install -Dm644 packaging/vice.service $out/lib/systemd/user/vice.service
+    substituteInPlace $out/lib/systemd/user/vice.service \
+      --replace-fail /usr/bin/vice $out/bin/vice
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    udevCheckHook
+    desktop-file-utils
+    ffmpeg
+  ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  preCheck = ''
+    rm -rf build
+  '';
+
+  postInstallCheck = ''
+    desktop-file-validate $out/share/applications/vice.desktop
+  '';
+
+  pythonImportsCheck = [
+    "vice.main"
+    "vice.app"
+    "vice.editor"
+    "vice.hotkey"
+    "vice.playlists"
+    "vice.recorder"
+    "vice.runtime"
+    "vice.share"
+    "vice.updates"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linux game clip recorder, like Medal.tv, for Wayland and X11";
+    homepage = "https://github.com/eklonofficial/Vice";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ aaravrav ];
+    mainProgram = "vice";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/vi/vice-clipper/support-evdev-key-aliases.patch b/pkgs/by-name/vi/vice-clipper/support-evdev-key-aliases.patch
new file mode 100644
index 000000000000..f61e193e41a2
--- /dev/null
+++ b/pkgs/by-name/vi/vice-clipper/support-evdev-key-aliases.patch
@@ -0,0 +1,16 @@
+diff --git a/vice/hotkey.py b/vice/hotkey.py
+index 769a020..cf7b65b 100644
+--- a/vice/hotkey.py
++++ b/vice/hotkey.py
+@@ -304,4 +304,9 @@ def can_access_hotkeys() -> bool:
+-
++
+ def list_available_keys() -> list[str]:
+     """Return all KEY_* names evdev knows about (for documentation/config help)."""
+-    return sorted(k for k in ecodes.bytype[ecodes.EV_KEY].values() if k.startswith("KEY_"))
++    return sorted(
++        name
++        for value in ecodes.bytype[ecodes.EV_KEY].values()
++        for name in (value if isinstance(value, tuple) else (value,))
++        if isinstance(name, str) and name.startswith("KEY_")
++    )
